"""Native host for Mercury Drive. Supports raw ROM/ISO/32X, .smd, .cue/.bin, and .zip archives."""
import ctypes as C
import io
import re
import zipfile, zlib
from pathlib import Path
import numpy as np

ROOT = Path(__file__).resolve().parents[1]
SECTOR_CB = C.CFUNCTYPE(C.c_int, C.c_uint32, C.POINTER(C.c_uint8))
_ROM_EXTS = ('.bin', '.md', '.gen', '.smd', '.68k', '.sgd', '.32x', '.iso', '.rom', '.gg', '.sfc', '.smc', '.gba')


def deinterleave_smd(data: bytes) -> bytes:
    """Decode Super Magic Drive interleaved 16 KB blocks into linear big-endian MD ROM bytes."""
    if len(data) >= 16896 and (len(data) - 512) % 16384 == 0 and data[8] == 0xAA and data[9] == 0xBB:
        blocks = (len(data) - 512) // 16384
        out = bytearray(blocks * 16384)
        for b in range(blocks):
            src = memoryview(data)[512 + b * 16384:512 + (b + 1) * 16384]
            out[b * 16384:(b + 1) * 16384:2] = src[8192:]
            out[b * 16384 + 1:(b + 1) * 16384:2] = src[:8192]
        return bytes(out)
    return data


def _detect_raw_sectors(head: bytes):
    """Detect Mode 1/Mode 2 2352-byte raw CD sectors and return (sector_size, user_data_offset)."""
    if len(head) >= 2352 and head[:12] == b'\x00\xff\xff\xff\xff\xff\xff\xff\xff\xff\xff\x00':
        return 2352, (16 if head[15] == 1 else 24)
    return 2048, 0


def strip_raw_sectors(data: bytes) -> bytes:
    """Convert raw 2352-byte CD track images to 2048-byte user-data sectors when applicable."""
    sec_size, hdr_off = _detect_raw_sectors(data)
    if sec_size == 2048 or len(data) % 2352 != 0:
        return data
    n = len(data) // 2352
    out = bytearray(n * 2048)
    for i in range(n):
        off = i * 2352 + hdr_off
        out[i * 2048:(i + 1) * 2048] = data[off:off + 2048]
    return bytes(out)


def _msf_to_frames(msf: str) -> int:
    m, s, f = (int(x) for x in msf.split(':'))
    return (m * 60 + s) * 75 + f


def parse_cue_sheet(cue_text: str, size_lookup):
    """Parse a CUE sheet into Saturn TOC (102 words), track list, and total sectors."""
    tracks = []
    cur_file = None
    cur_track = None
    for raw in cue_text.splitlines():
        line = raw.strip()
        if not line:
            continue
        m_file = re.match(r'^FILE\s+(?:"([^"]+)"|(\S+))', line, re.I)
        if m_file:
            cur_file = m_file.group(1) or m_file.group(2)
            continue
        m_trk = re.match(r'^TRACK\s+(\d+)\s+(\S+)', line, re.I)
        if m_trk and cur_file is not None:
            tno = int(m_trk.group(1))
            mode = m_trk.group(2).upper()
            cur_track = {'num': tno, 'file': cur_file, 'mode': mode, 'index01': 0, 'pregap': 0}
            tracks.append(cur_track)
            continue
        if cur_track is None:
            continue
        m_pre = re.match(r'^PREGAP\s+(\d+:\d+:\d+)', line, re.I)
        if m_pre:
            cur_track['pregap'] = _msf_to_frames(m_pre.group(1))
            continue
        m_idx = re.match(r'^INDEX\s+(\d+)\s+(\d+:\d+:\d+)', line, re.I)
        if m_idx and int(m_idx.group(1)) == 1:
            cur_track['index01'] = _msf_to_frames(m_idx.group(2))
    if not tracks:
        return None
    file_spans = {}
    cur_lba = 0
    seen_files = []
    for trk in tracks:
        fname = trk['file']
        if fname not in file_spans:
            fsize, sec_size, hdr_off = size_lookup(fname)
            # The CUE sheet is authoritative for raw tracks: audio has no sync header to detect.
            if trk['mode'] == 'AUDIO' or trk['mode'].endswith('/2352'):
                sec_size = 2352
                hdr_off = 0 if trk['mode'] == 'AUDIO' else (hdr_off or 16)
            fsecs = fsize // sec_size
            file_spans[fname] = (cur_lba, cur_lba + fsecs, sec_size, hdr_off)
            seen_files.append((fname, cur_lba, cur_lba + fsecs, sec_size, hdr_off))
            cur_lba += fsecs
        fstart, _, sec_size, _ = file_spans[fname]
        trk['start_lba'] = fstart + trk['index01']
        trk['ctrl_adr'] = 0x01 if trk['mode'] == 'AUDIO' else 0x41
    toc = [0xFFFFFFFF] * 102
    for idx, trk in enumerate(tracks[:99]):
        toc[idx] = (trk['ctrl_adr'] << 24) | ((trk['start_lba'] + 150) & 0xFFFFFF)
    toc[99] = (tracks[0]['ctrl_adr'] << 24) | (tracks[0]['num'] << 16)
    toc[100] = (tracks[-1]['ctrl_adr'] << 24) | (tracks[-1]['num'] << 16)
    toc[101] = (0x01 << 24) | ((cur_lba + 150) & 0xFFFFFF)
    return {'tracks': tracks, 'files': seen_files, 'toc': toc, 'total_sectors': cur_lba}


def neogeo_cart_image(chips):
    """One image for the core out of a Neo Geo cartridge's ROM chips.

    `chips` maps file names to contents; a chip is recognised by the end of its name: p1, p2 (program),
    s1 (fix tiles), m1 (Z80 program), v1.. (samples), c1.. (sprite tiles, in pairs). Returns None if
    the set is not one. Layout: "NEOGEOCT", five region sizes, and from byte 64 the program (byte
    pairs swapped to the 68000's order if they are stored the other way), fix tiles, Z80 program,
    samples, and the sprite tiles as 128 bytes each: four 8x8 blocks, each row as planes 1, 0, 3, 2.
    """
    import re
    found = {}
    for name, data in chips.items():
        k = re.search(r'(?:^|[^a-z0-9])([pmsvc])(\d+)\.rom$', name.lower())
        if k: found.setdefault(k.group(1), {})[int(k.group(2))] = data
    if not all(x in found for x in 'pscm'): return None
    join = lambda kind: b''.join(found[kind][n] for n in sorted(found.get(kind, {})))
    prog = np.frombuffer(join('p'), dtype=np.uint8)
    if prog[0x100:0x107].tobytes() != b'NEO-GEO': prog = prog.reshape(-1, 2)[:, ::-1].reshape(-1)
    if prog[0x100:0x107].tobytes() != b'NEO-GEO': return None
    tiles = []
    for n in sorted(found['c'])[::2]:
        odd = np.frombuffer(found['c'][n], dtype=np.uint8).reshape(-1, 4, 8, 2); even = np.frombuffer(found['c'].get(n + 1, bytes(len(found['c'][n]))), dtype=np.uint8).reshape(-1, 4, 8, 2)
        out = np.empty((odd.shape[0], 4, 8, 4), np.uint8); out[..., 0] = odd[..., 1]; out[..., 1] = odd[..., 0]; out[..., 2] = even[..., 1]; out[..., 3] = even[..., 0]
        tiles.append(out.reshape(-1))
    parts = [prog.tobytes(), join('s'), join('m'), join('v'), np.concatenate(tiles).tobytes()]
    head = b'NEOGEOCT' + b''.join(len(x).to_bytes(4, 'little') for x in parts)
    return head.ljust(64, b'\0') + b''.join(parts)

class ZipDiscStream:
    """Lazy sector and CDDA reader over a ZIP archive (or loose CUE directory) without extracting to disk."""

    def __init__(self, zf: zipfile.ZipFile, member_map: dict, layout: dict):
        self.zf = zf
        self.member_map = member_map
        self.layout = layout
        self.cache = {}
        self.data_name = layout['tracks'][0]['file']
        self.data_member = member_map[self.data_name.lower()]
        _, _, _, self.data_sec_size, self.data_hdr_off = layout['files'][0]
        self._fp = None
        self._cur_lba = 0
        self._audio_fp = None
        self._audio_member = None
        self._audio_cur_sec = 0

    def _open_data(self):
        if self._fp is not None:
            self._fp.close()
        self._fp = self.zf.open(self.data_member)
        self._cur_lba = 0

    def read_data_sector(self, lba: int) -> bytes:
        cached = self.cache.get(lba)
        if cached is not None:
            return cached
        if lba < self._cur_lba or self._fp is None:
            self._open_data()
        skip = (lba - self._cur_lba) * self.data_sec_size
        while skip > 0:
            chunk = self._fp.read(min(262144, skip))
            if not chunk:
                break
            skip -= len(chunk)
        self._cur_lba = lba
        raw = self._fp.read(self.data_sec_size)
        self._cur_lba += 1
        sec = raw[self.data_hdr_off:self.data_hdr_off + 2048] if len(raw) >= self.data_hdr_off + 2048 else b'\xff' * 2048
        if len(self.cache) < 65536 or lba < 256:
            self.cache[lba] = sec
        return sec

    def read_cdda_sector(self, lba: int) -> bytes | None:
        for fname, start, end, sec_size, _ in self.layout['files']:
            if start <= lba < end and sec_size == 2352:
                member = self.member_map[fname.lower()]
                rel = lba - start
                if self._audio_member != member or rel < self._audio_cur_sec:
                    if self._audio_fp is not None:
                        self._audio_fp.close()
                    self._audio_fp = self.zf.open(member)
                    self._audio_member = member
                    self._audio_cur_sec = 0
                skip = (rel - self._audio_cur_sec) * 2352
                while skip > 0:
                    chunk = self._audio_fp.read(min(262144, skip))
                    if not chunk:
                        break
                    skip -= len(chunk)
                self._audio_cur_sec = rel + 1
                raw = self._audio_fp.read(2352)
                return raw if len(raw) == 2352 else None
        return None

    def close(self):
        for fp in (self._fp, self._audio_fp):
            if fp is not None:
                try:
                    fp.close()
                except OSError:
                    pass
        try:
            self.zf.close()
        except OSError:
            pass


class DirectoryDiscStream:
    """Random-access sector and CDDA reader over loose BIN/CUE files on disk."""

    def __init__(self, base_dir: Path, member_map: dict, layout: dict):
        self.base_dir = base_dir
        self.layout = layout
        self.files = [(base_dir / member_map[fname.lower()], s, e, sz, hdr)
                      for fname, s, e, sz, hdr in layout['files']]
        self._fps = {}

    def _fp_for(self, path: Path):
        if path not in self._fps:
            self._fps[path] = path.open('rb')
        return self._fps[path]

    def read_data_sector(self, lba: int) -> bytes:
        path, start, end, sec_size, hdr_off = self.files[0]
        if lba < start or lba >= end:
            return b'\xff' * 2048
        fp = self._fp_for(path)
        fp.seek((lba - start) * sec_size + hdr_off)
        sec = fp.read(2048)
        return sec if len(sec) == 2048 else b'\xff' * 2048

    def read_cdda_sector(self, lba: int) -> bytes | None:
        for path, start, end, sec_size, _ in self.files:
            if start <= lba < end and sec_size == 2352:
                fp = self._fp_for(path)
                fp.seek((lba - start) * 2352)
                raw = fp.read(2352)
                return raw if len(raw) == 2352 else None
        return None

    def close(self):
        for fp in self._fps.values():
            try:
                fp.close()
            except OSError:
                pass


class Machine:
    def __init__(self, path, library=None):
        self.lib = C.CDLL(str(library or ROOT / 'native' / 'libmercurydrive.so'))
        lib = self.lib
        for fname, type_ in [('md_cart_ptr', C.c_uint8), ('md_debug_ptr', C.c_uint32),
                             ('md_video_ptr', C.c_uint32), ('md_audio_ptr', C.c_int32),
                             ('md_toc_ptr', C.c_uint32)]:
            getattr(lib, fname).restype = C.POINTER(type_)
        lib.md_step.argtypes = [C.c_int]
        lib.md_load.argtypes = [C.c_uint]
        lib.md_load.restype = C.c_int
        lib.md_load_disc.argtypes = [SECTOR_CB, SECTOR_CB, C.c_uint32, C.c_int]
        lib.md_load_disc.restype = C.c_int
        self.warnings = []
        self._stream = None
        self._sec_cb = None
        self._cdda_cb = None
        head = Path(path).open('rb').read(0x60)
        if head[:4] in (b'RVZ\x01', b'CISO') or head[0x1c:0x20] == b'\xc2\x33\x9f\x3d':
            raise ValueError('this is a GameCube disc: there is no core for that machine (some games play in a page tools/build_gamecube.py makes from the disc)')
        self._load_media(Path(path))
        self.debug = np.ctypeslib.as_array(lib.md_debug_ptr(), shape=(0x600000,))
        self.video = np.ctypeslib.as_array(lib.md_video_ptr(), shape=(224, 320)).view(np.uint8).reshape(224, 320, 4)
        self.audio = np.ctypeslib.as_array(lib.md_audio_ptr(), shape=(800, 2))

    @property
    def picture(self):
        """The current picture at the machine's own size: an (H, W, 4) RGBA view. `video` is the 320x224 frame
        every machine also fills (the PlayStation's picture fitted into it, the Game Gear's at its top left)."""
        d = self.debug; w = int(d[23]) or 320; h = int(d[63]) or 224; stride = int(d[61]) or 320
        if not hasattr(self.lib, 'md_picture_ptr'): return self.video[:h, :w]
        self.lib.md_picture_ptr.restype = C.POINTER(C.c_uint32)
        return np.ctypeslib.as_array(self.lib.md_picture_ptr(), shape=(h, stride)).view(np.uint8).reshape(h, stride, 4)[:, :w]

    def _load_disc_stream(self, stream, layout):
        self._stream = stream
        toc_ptr = self.lib.md_toc_ptr()
        for idx, val in enumerate(layout['toc']):
            toc_ptr[idx] = val

        def _sec(lba, dst):
            sec = stream.read_data_sector(int(lba))
            C.memmove(dst, sec, 2048)
            return 1

        def _cdda(lba, dst):
            raw = stream.read_cdda_sector(int(lba))
            if raw is None:
                return 0
            C.memmove(dst, raw, 2352)
            return 1

        self._sec_cb = SECTOR_CB(_sec)
        self._cdda_cb = SECTOR_CB(_cdda)
        if not self.lib.md_load_disc(self._sec_cb, self._cdda_cb, layout['total_sectors'], 1):
            raise ValueError('invalid disc image')

    def _load_raw_bytes(self, data: bytes, name_hint: str):
        if name_hint.lower().endswith('.gba'):
            # a Game Boy Advance cartridge of any size is read in place by the core
            self._blob = C.create_string_buffer(data, len(data))
            self.lib.md_load_blob.argtypes = [C.c_char_p, C.c_uint32]; self.lib.md_load_blob.restype = C.c_int
            if not self.lib.md_load_blob(self._blob, len(data)): raise ValueError('invalid cartridge image')
            return
        if name_hint.lower().endswith('.smd'):
            data = deinterleave_smd(data)
        elif name_hint.lower().endswith(('.sfc', '.smc')):
            if len(data) % 1024 == 512: data = data[512:]          # a copier's header in front of the cartridge
            if hasattr(self.lib, 'md_hint'): self.lib.md_hint(7)   # by its name a Super NES cartridge, whatever its header says
        else:
            data = deinterleave_smd(data)
            data = strip_raw_sectors(data)
        if len(data) <= 4 * 1024 * 1024:
            if len(data) < 512:
                raise ValueError('ROM length is outside cartridge bounds')
            C.memmove(self.lib.md_cart_ptr(), data, len(data))
            if not self.lib.md_load(len(data)):
                raise ValueError('invalid ROM')
            return
        total_secs = (len(data) + 2047) // 2048

        class _MemStream:
            def read_data_sector(self, lba):
                off = lba * 2048
                sec = data[off:off + 2048]
                return sec if len(sec) == 2048 else sec.ljust(2048, b'\xff')

            def read_cdda_sector(self, _lba):
                return None

            def close(self):
                pass

        layout = {'toc': [0xFFFFFFFF] * 102, 'total_sectors': total_secs}
        layout['toc'][0] = 0x41000096
        layout['toc'][99] = 0x41010000
        layout['toc'][100] = 0x41010000
        layout['toc'][101] = 0x01000000 | ((total_secs + 150) & 0xFFFFFF)
        self._load_disc_stream(_MemStream(), layout)

    def _load_media(self, path: Path):
        low = path.name.lower()
        if low.endswith('.cue'):
            files = {p.name.lower(): p.name for p in path.parent.iterdir() if p.is_file()}

            def size_lookup(fname):
                p = path.parent / files[Path(fname).name.lower()]
                with p.open('rb') as fp:
                    sec_size, hdr_off = _detect_raw_sectors(fp.read(2352))
                return p.stat().st_size, sec_size, hdr_off

            layout = parse_cue_sheet(path.read_text(encoding='latin1', errors='replace'),
                                     lambda fn: size_lookup(Path(fn).name))
            if not layout:
                raise ValueError('invalid CUE sheet')
            self._load_disc_stream(DirectoryDiscStream(path.parent, files, layout), layout)
            return

        if zipfile.is_zipfile(path):
            zf = zipfile.ZipFile(path)
            infos = [info for info in zf.infolist() if not info.is_dir()]
            by_base = {Path(info.filename).name.lower(): info for info in infos}
            cues = [info for info in infos if info.filename.lower().endswith('.cue')]
            if cues:
                cue_text = zf.read(cues[0].filename).decode('latin1', errors='replace')

                def size_lookup(fname):
                    info = by_base[Path(fname).name.lower()]
                    with zf.open(info.filename) as fp:
                        sec_size, hdr_off = _detect_raw_sectors(fp.read(2352))
                    return info.file_size, sec_size, hdr_off

                layout = parse_cue_sheet(cue_text, lambda fn: size_lookup(Path(fn).name))
                if layout:
                    member_map = {k: v.filename for k, v in by_base.items()}
                    self._load_disc_stream(ZipDiscStream(zf, member_map, layout), layout)
                    return
            # machines there is no core for are named, so that their files are not taken for something else
            if sum(1 for k in by_base if re.search(r'\.u\d+$', k)) >= 3:
                zf.close(); raise ValueError("these are an arcade board's ROM chips: there is no core for that board")
            for ext, what in (('.nds', 'a Nintendo DS game'), ('.gbc', 'a Game Boy Color cartridge'), ('.gb', 'a Game Boy cartridge'), ('.adf', 'an Amiga disk')):
                if any(k.endswith(ext) for k in by_base) and not any(k.endswith(_ROM_EXTS) for k in by_base):
                    zf.close(); raise ValueError('this is %s: there is no core for that machine' % what)
            # A Neo Geo cartridge: one file per ROM chip
            if sum(1 for k in by_base if k.endswith('.rom')) >= 5:
                def chip(info):
                    # a chip whose data fails the archive's own checksum is still used, and said so
                    with zf.open(info.filename) as fp:
                        expected = fp._expected_crc; fp._expected_crc = None; data = fp.read()
                    if expected is not None and (zlib.crc32(data) & 0xffffffff) != expected:
                        self.warnings.append('%s is damaged in the archive (its data does not match its checksum)' % info.filename)
                    return data
                blob = neogeo_cart_image({k: chip(v) for k, v in by_base.items() if k.endswith('.rom')})
                if blob:
                    zf.close(); self._blob = C.create_string_buffer(blob, len(blob))
                    self.lib.md_load_blob.argtypes = [C.c_char_p, C.c_uint32]; self.lib.md_load_blob.restype = C.c_int
                    if not self.lib.md_load_blob(self._blob, len(blob)): raise ValueError('invalid cartridge image')
                    return
            # Single-file or headered multi-bin ZIP without CUE
            candidates = sorted(
                (info for info in infos if Path(info.filename).suffix.lower() in _ROM_EXTS),
                key=lambda i: (0 if 'track 01' in i.filename.lower() or 'track 1' in i.filename.lower() else 1, i.filename.lower())
            )
            if not candidates:
                zf.close()
                raise ValueError('No ROM or disc image found in ZIP archive')
            pick = candidates[0]
            if pick.file_size > 4 * 1024 * 1024 and not pick.filename.lower().endswith('.gba'):
                with zf.open(pick.filename) as fp:
                    sec_size, hdr_off = _detect_raw_sectors(fp.read(2352))
                fsecs = pick.file_size // sec_size
                layout = {
                    'tracks': [{'num': 1, 'file': Path(pick.filename).name, 'ctrl_adr': 0x41, 'start_lba': 0}],
                    'files': [(Path(pick.filename).name, 0, fsecs, sec_size, hdr_off)],
                    'toc': [0xFFFFFFFF] * 102,
                    'total_sectors': fsecs,
                }
                layout['toc'][0] = 0x41000096
                layout['toc'][99] = 0x41010000
                layout['toc'][100] = 0x41010000
                layout['toc'][101] = 0x01000000 | ((fsecs + 150) & 0xFFFFFF)
                self._load_disc_stream(ZipDiscStream(zf, {Path(pick.filename).name.lower(): pick.filename}, layout), layout)
                return
            data = zf.read(pick.filename)
            zf.close()
            self._load_raw_bytes(data, pick.filename)
            return

        self._load_raw_bytes(path.read_bytes(), path.name)

    def step(self, pad=0):
        self.lib.md_step(int(pad))
        if self.debug[19]:
            op = int(self.debug[19]) - 1
            tag = op >> 16
            cpus = ('68000', 'Z80', 'Sub/Sound-68000', 'SH-2 Master', 'SH-2 Slave', 'R3000A', 'SPC700', 'Game Boy Advance BIOS call', 'ARM7TDMI', '65816')
            cpu = cpus[tag] if tag < len(cpus) else f'CPU{tag}'
            addr = int(self.debug[20])
            fmt = f'{addr:08x}' if tag >= 3 else f'{addr:06x}'
            raise RuntimeError(f'Unsupported {cpu} instruction {op & 65535:04x} at {fmt}')

    def word(self, offset):
        return (int(self.debug[0x100 + offset]) << 8) | int(self.debug[0x101 + offset])

    def close(self):
        if self._stream is not None:
            self._stream.close()
            self._stream = None
