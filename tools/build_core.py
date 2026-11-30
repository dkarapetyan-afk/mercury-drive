"""Compile Mercury to high-level C, then compile that same output for each host."""
import argparse, math, os, re, shutil, subprocess
from pathlib import Path
root=Path(__file__).resolve().parents[1]
src=root/'src'
build=root/'build'
# The PlayStation sound chip's interpolation table (512 weights, as listed in the psx-spx specification).
SPU_GAUSS=[
    -1,-1,-1,-1,-1,-1,-1,-1,-1,-1,-1,-1,-1,-1,-1,-1,0,0,0,0,0,0,0,1,1,1,1,2,2,2,3,3,
    3,4,4,5,5,6,7,7,8,9,9,10,11,12,13,14,15,16,17,18,19,21,22,24,25,27,28,30,32,33,35,37,
    39,41,44,46,48,51,53,56,58,61,64,67,70,73,77,80,84,87,91,95,99,103,107,111,116,120,125,130,135,140,145,150,
    156,161,167,173,179,186,192,199,205,212,219,227,234,242,250,257,266,274,283,291,300,309,319,328,338,348,358,369,379,390,401,412,
    424,436,448,460,473,485,498,512,525,539,553,567,582,597,612,627,643,659,675,692,708,726,743,761,779,797,816,835,854,874,894,914,
    935,956,977,999,1020,1043,1066,1089,1112,1136,1160,1184,1209,1234,1260,1286,1312,1339,1366,1394,1422,1450,1479,1508,1537,1567,1598,1628,1660,1691,1723,1756,
    1789,1822,1856,1890,1924,1959,1995,2031,2067,2104,2141,2179,2217,2256,2295,2334,2374,2415,2456,2497,2539,2582,2624,2668,2712,2756,2801,2846,2892,2938,2985,3032,
    3079,3128,3176,3225,3275,3325,3376,3427,3479,3531,3584,3637,3691,3745,3799,3855,3910,3967,4023,4081,4138,4197,4255,4315,4374,4435,4495,4557,4619,4681,4744,4807,
    4871,4935,5000,5065,5131,5197,5264,5332,5399,5468,5536,5606,5676,5746,5817,5888,5959,6032,6104,6177,6251,6325,6400,6475,6550,6626,6702,6779,6856,6934,7012,7091,
    7170,7249,7329,7409,7490,7571,7653,7735,7817,7900,7983,8066,8150,8234,8319,8404,8489,8575,8661,8748,8834,8922,9009,9097,9185,9273,9362,9451,9541,9630,9720,9811,
    9901,9992,10083,10174,10266,10358,10450,10542,10635,10727,10820,10913,11007,11100,11194,11288,11382,11476,11571,11665,11760,11855,11950,12045,12140,12236,12331,12427,12522,12618,12714,12809,
    12905,13001,13097,13193,13289,13385,13481,13577,13673,13769,13865,13961,14056,14152,14248,14343,14439,14534,14630,14725,14820,14915,15010,15104,15199,15293,15387,15481,15575,15669,15762,15855,
    15948,16041,16133,16226,16317,16409,16500,16592,16682,16773,16863,16953,17042,17131,17220,17308,17396,17484,17571,17658,17744,17830,17916,18001,18086,18170,18254,18337,18420,18502,18584,18665,
    18746,18826,18905,18985,19063,19141,19219,19295,19372,19447,19522,19597,19671,19744,19816,19888,19959,20030,20100,20169,20238,20306,20373,20439,20505,20570,20634,20698,20760,20822,20884,20944,
    21004,21063,21121,21178,21235,21290,21345,21399,21452,21505,21556,21607,21657,21706,21754,21801,21848,21893,21938,21982,22025,22066,22107,22148,22187,22225,22262,22299,22334,22369,22402,22435,
    22467,22498,22527,22556,22584,22611,22637,22662,22686,22709,22731,22752,22772,22791,22809,22826,22842,22857,22872,22885,22897,22908,22918,22927,22935,22942,22948,22953,22957,22960,22962,22963,
]
# The Super NES sound chip's interpolation table (512 weights; the chip's own, which is not the PlayStation's),
# and the values its 128 registers are commonly found to hold at power-on.
SNES_GAUSS=[
 0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,1,1,1,1,1,1,1,1,
 1,1,1,2,2,2,2,2,2,2,3,3,3,3,3,4,4,4,4,4,5,5,5,5,
 6,6,6,6,7,7,7,8,8,8,9,9,9,10,10,10,11,11,11,12,12,13,13,14,
 14,15,15,15,16,16,17,17,18,19,19,20,20,21,21,22,23,23,24,24,25,26,27,27,
 28,29,29,30,31,32,32,33,34,35,36,36,37,38,39,40,41,42,43,44,45,46,47,48,
 49,50,51,52,53,54,55,56,58,59,60,61,62,64,65,66,67,69,70,71,73,74,76,77,
 78,80,81,83,84,86,87,89,90,92,94,95,97,99,100,102,104,106,107,109,111,113,115,117,
 118,120,122,124,126,128,130,132,134,137,139,141,143,145,147,150,152,154,156,159,161,163,166,168,
 171,173,175,178,180,183,186,188,191,193,196,199,201,204,207,210,212,215,218,221,224,227,230,233,
 236,239,242,245,248,251,254,257,260,263,267,270,273,276,280,283,286,290,293,297,300,304,307,311,
 314,318,321,325,328,332,336,339,343,347,351,354,358,362,366,370,374,378,381,385,389,393,397,401,
 405,410,414,418,422,426,430,434,439,443,447,451,456,460,464,469,473,477,482,486,491,495,499,504,
 508,513,517,522,527,531,536,540,545,550,554,559,563,568,573,577,582,587,592,596,601,606,611,615,
 620,625,630,635,640,644,649,654,659,664,669,674,678,683,688,693,698,703,708,713,718,723,728,732,
 737,742,747,752,757,762,767,772,777,782,787,792,797,802,806,811,816,821,826,831,836,841,846,851,
 855,860,865,870,875,880,884,889,894,899,904,908,913,918,923,927,932,937,941,946,951,955,960,965,
 969,974,978,983,988,992,997,1001,1005,1010,1014,1019,1023,1027,1032,1036,1040,1045,1049,1053,1057,1061,1066,1070,
 1074,1078,1082,1086,1090,1094,1098,1102,1106,1109,1113,1117,1121,1125,1128,1132,1136,1139,1143,1146,1150,1153,1157,1160,
 1164,1167,1170,1174,1177,1180,1183,1186,1190,1193,1196,1199,1202,1205,1207,1210,1213,1216,1219,1221,1224,1227,1229,1232,
 1234,1237,1239,1241,1244,1246,1248,1251,1253,1255,1257,1259,1261,1263,1265,1267,1269,1270,1272,1274,1275,1277,1279,1280,
 1282,1283,1284,1286,1287,1288,1290,1291,1292,1293,1294,1295,1296,1297,1297,1298,1299,1300,1300,1301,1302,1302,1303,1303,
 1303,1304,1304,1304,1304,1304,1305,1305,
]
SNES_DSP_POWER=[
 0x45,0x8B,0x5A,0x9A,0xE4,0x82,0x1B,0x78,0x00,0x00,0xAA,0x96,0x89,0x0E,0xE0,0x80,
 0x2A,0x49,0x3D,0xBA,0x14,0xA0,0xAC,0xC5,0x00,0x00,0x51,0xBB,0x9C,0x4E,0x7B,0xFF,
 0xF4,0xFD,0x57,0x32,0x37,0xD9,0x42,0x22,0x00,0x00,0x5B,0x3C,0x9F,0x1B,0x87,0x9A,
 0x6F,0x27,0xAF,0x7B,0xE5,0x68,0x0A,0xD9,0x00,0x00,0x9A,0xC5,0x9C,0x4E,0x7B,0xFF,
 0xEA,0x21,0x78,0x4F,0xDD,0xED,0x24,0x14,0x00,0x00,0x77,0xB1,0xD1,0x36,0xC1,0x67,
 0x52,0x57,0x46,0x3D,0x59,0xF4,0x87,0xA4,0x00,0x00,0x7E,0x44,0x00,0x4E,0x7B,0xFF,
 0x75,0xF5,0x06,0x97,0x10,0xC3,0x24,0xBB,0x00,0x00,0x7B,0x7A,0xE0,0x60,0x12,0x0F,
 0xF7,0x74,0x1C,0xE5,0x39,0x3D,0x73,0xC1,0x00,0x00,0x7A,0xB3,0xFF,0x4E,0x7B,0xFF,
]
def run(args): subprocess.run(list(map(str,args)),cwd=build,check=True)
def fm_tables():
    """Constant tables of the YM2612, in the order the core indexes them (see fm_tl and friends in the core)."""
    half=lambda n:(n>>1)+1 if n&1 else n>>1
    # Sine in a logarithmic scale (256 steps per halving) with the sign in bit 0.
    sine=[]
    for i in range(1024):
        m=math.sin((i*2+1)*math.pi/1024);sine.append(half(int(2.0*(8*math.log(1.0/abs(m))/math.log(2.0)/(0.125/4))))*2+(0 if m>=0 else 1))
    # Logarithmic level back to a linear 13-bit amplitude, positive and negative, for 13 octaves.
    level=[0]*(13*2*256)
    for x in range(256):
        n=half(int(math.floor(65536/math.pow(2,(x+1)*(0.125/4.0)/8.0)))>>4)<<2
        for i in range(13):level[x*2+i*512]=n>>i;level[x*2+1+i*512]=-(n>>i)
    # Envelope steps over an eight-phase cycle for each rate, then which row and which counter shift a rate uses.
    eg_inc=[0,1,0,1,0,1,0,1, 0,1,0,1,1,1,0,1, 0,1,1,1,0,1,1,1, 0,1,1,1,1,1,1,1,
            1,1,1,1,1,1,1,1, 1,1,1,2,1,1,1,2, 1,2,1,2,1,2,1,2, 1,2,2,2,1,2,2,2,
            2,2,2,2,2,2,2,2, 2,2,2,4,2,2,2,4, 2,4,2,4,2,4,2,4, 2,4,4,4,2,4,4,4,
            4,4,4,4,4,4,4,4, 4,4,4,8,4,4,4,8, 4,8,4,8,4,8,4,8, 4,8,8,8,4,8,8,8,
            8,8,8,8,8,8,8,8, 16,16,16,16,16,16,16,16, 0,0,0,0,0,0,0,0]
    eg_row=[18]*32+[18,18,2,3,0,1,2,2]+[0,1,2,3]*10+[4,5,6,7,8,9,10,11,12,13,14,15,16,16,16,16]+[16]*32
    eg_shift=[11]*32+[s for s in (11,10,9,8,7,6,5,4,3,2,1,0) for _ in range(4)]+[0]*16+[0]*32
    detune=[0]*32+[0,0,0,0,1,1,1,1,1,1,1,1,2,2,2,2,2,3,3,3,4,4,4,5,5,6,6,7,8,8,8,8,
                   1,1,1,1,2,2,2,2,2,3,3,3,4,4,4,5,5,6,6,7,8,8,9,10,11,12,13,14,16,16,16,16,
                   2,2,2,2,2,3,3,3,4,4,4,5,5,6,6,7,8,8,9,10,11,12,13,14,16,17,19,20,22,22,22,22]
    detune+= [-v for v in detune]
    # Vibrato: f-number offset for the top f-number bit over a quarter wave, one row per depth.
    vibrato=[0,0,0,0,0,0,0,0, 0,0,0,0,4,4,4,4, 0,0,0,4,4,4,8,8, 0,0,4,4,8,8,12,12,
             0,0,4,8,8,8,12,16, 0,0,8,12,16,16,20,24, 0,0,16,24,32,32,40,48, 0,0,32,48,64,64,80,96]
    key_code=[0,0,0,0,0,0,0,1,2,3,3,3,3,3,3,3]
    lfo_period=[108,77,71,67,62,44,8,5]
    tremolo_shift=[8,3,1,0]
    sustain=[i*32 for i in range(15)]+[31*32]
    assert [len(t) for t in (sine,level,eg_inc,eg_row,eg_shift,detune,vibrato,key_code,lfo_period,tremolo_shift,sustain)]==[1024,6656,152,128,128,256,64,16,8,4,16]
    return sine+level+eg_inc+[r*8 for r in eg_row]+eg_shift+detune+vibrato+key_code+lfo_period+tremolo_shift+sustain
def main():
    p=argparse.ArgumentParser();p.add_argument('--wasm',action='store_true');p.add_argument('--native',action='store_true');p.add_argument('--refresh',action='store_true'); a=p.parse_args()
    build.mkdir(exist_ok=True); (root/'native').mkdir(exist_ok=True); (root/'web').mkdir(exist_ok=True)
    (build/'sine.inc').write_text(','.join(str(round(4095*math.sin(i*2*math.pi/1024))) for i in range(1024)))
    (build/'fm.inc').write_text(','.join(map(str,fm_tables())))
    assert len(SPU_GAUSS)==512 and all(a<=b for a,b in zip(SPU_GAUSS,SPU_GAUSS[1:]))
    (build/'gauss.inc').write_text(','.join(map(str,SPU_GAUSS)))
    assert len(SNES_GAUSS)==512 and all(a<=b for a,b in zip(SNES_GAUSS,SNES_GAUSS[1:])) and len(SNES_DSP_POWER)==128
    (build/'sn_gauss.inc').write_text(','.join(map(str,SNES_GAUSS))); (build/'sn_power.inc').write_text(','.join(map(str,SNES_DSP_POWER)))
    if a.refresh:
        shutil.copy(src/'mercury_drive.m',build/'mercury_drive.m')
        flags=['--mercury-standard-library-directory',os.environ['MERCURY_STDLIB_DIR']] if 'MERCURY_STDLIB_DIR' in os.environ else []
        run(['mmc','--grade','hlc.gc',*flags,'-O','3','--compile-to-c','mercury_drive.m'])
        code=(build/'mercury_drive.c').read_text()
        interface=(build/'mercury_drive.mih').read_text()
        # The compiler includes the transitive interfaces of io and int. This
        # closed module uses only six integer routines and the scalar ABI.
        # Retain every generated procedure body verbatim.
        code=re.sub(r'^#include "[^"]+\.mi?h"\s*$','',code,flags=re.M)
        proto=interface[interface.index('void MR_CALL'):interface.index('#ifdef __cplusplus',interface.index('void MR_CALL'))]
        out=src/'generated';out.mkdir(exist_ok=True)
        (out/'mercury_drive.c').write_text('#include "scalar_runtime.h"\n'+proto+'\n'+code)
    unit=src/'generated'/'mercury_drive.c'
    shared=['-O3','-fno-strict-aliasing','-I'+str(src),'-I'+str(build),unit,src/'appliance.c']
    # The native library runs the video processor's task on a helper thread (same output either way);
    # MD_NO_THREADS=1 builds it single-threaded.
    threads=[] if os.environ.get('MD_NO_THREADS') else ['-DMD_THREADS','-pthread']
    if a.native: run([os.environ.get('CC','cc'),'-fPIC','-shared',*threads,*shared,'-o',root/'native'/'libmercurydrive.so'])
    if a.wasm:
        z=os.environ.get('ZIG','zig')
        exports=['md_cart_ptr','md_video_ptr','md_picture_ptr','md_audio_ptr','md_debug_ptr','md_toc_ptr','md_alloc_disc','md_load_large','md_load','md_step','md_hint']
        run([z,'cc','-target','wasm32-freestanding','-nostdlib','-g0','-Wl,--strip-all','-Wl,--no-entry','-Wl,--export-memory','-Wl,-z,stack-size=524288',*[f'-Wl,--export={name}' for name in exports],*shared,'-o',root/'web'/'drive.wasm'])
        # Second build for pages that may use threads (cross-origin isolated): the same core on a shared memory,
        # with the task helper exported for a worker. 640 pages to start with, at most 1 GiB.
        mt=['md_par_worker','md_par_stack_top','__stack_pointer']
        run([z,'cc','-target','wasm32-freestanding','-mcpu=generic+atomics+bulk_memory+mutable_globals','-DMD_THREADS','-nostdlib','-g0','-Wl,--strip-all','-Wl,--no-entry',
             '-Wl,--import-memory','-Wl,--export-memory','-Wl,--shared-memory','-Wl,--initial-memory=41943040','-Wl,--max-memory=1073741824','-Wl,-z,stack-size=524288',
             *[f'-Wl,--export={name}' for name in exports+mt],*shared,'-o',root/'web'/'drive-mt.wasm'])
if __name__=='__main__':main()
