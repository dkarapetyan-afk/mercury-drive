#include "md_host.h"
#include <stdio.h>
extern int md_load(unsigned);extern void md_step(int);
int main(int argc,char **argv){
 if(argc!=2)return 1;
 FILE *f=fopen(argv[1],"rb"); if(!f)return 2;
 size_t n=fread(md_rom,1,sizeof(md_rom),f);fclose(f);
 if(!md_load(n))return 3;
 int pad;while((pad=getchar())!=EOF){md_step(pad);fwrite(md_cells+0x24000,4,71680,stdout);fwrite(md_cells+0x48000,4,1600,stdout);}return ferror(stdout);
}
