/* Freestanding subset of the Mercury high-level C runtime used by the allocation-free GameCube module. */
#include <stdint.h>
#include "gc_host.h"
typedef int64_t MR_Integer;
typedef uint64_t MR_Unsigned;
typedef uint64_t MR_Word;
typedef double MR_Float;
typedef int MR_bool;
#define MR_CALL
#define MR_TRUE 1
#define MR_FALSE 0
static const char MR_GRADE_VAR = 0;
#define MR_assert(test) do { if (!(test)) __builtin_trap(); } while (0)
#define MR_fatal_error(text) __builtin_trap()
static inline MR_Integer mercury__int__min_2_f_0(MR_Integer a,MR_Integer b){return a<b?a:b;}
static inline MR_Integer mercury__int__max_2_f_0(MR_Integer a,MR_Integer b){return a>b?a:b;}
static inline MR_Integer mercury__int__f_47_47_2_f_0(MR_Integer a,MR_Integer b){return a/b;}
static inline MR_Integer mercury__int__rem_2_f_0(MR_Integer a,MR_Integer b){return a%b;}
static inline MR_Integer mercury__int__f_60_60_2_f_0(MR_Integer a,MR_Integer n){
    if((MR_Unsigned)n >= 64) __builtin_trap();
    return (MR_Integer)((MR_Unsigned)a << n);
}
static inline MR_Integer mercury__int__f_62_62_2_f_0(MR_Integer a,MR_Integer n){
    if((MR_Unsigned)n >= 64) __builtin_trap();
    return a >> n;
}
static inline MR_Float mercury__float__f_47_2_f_0(MR_Float a,MR_Float b){return a/b;}
static inline MR_Float mercury__float__min_2_f_0(MR_Float a,MR_Float b){return a<b?a:b;}
static inline MR_Float mercury__float__max_2_f_0(MR_Float a,MR_Float b){return a>b?a:b;}
static inline MR_Float mercury__float__abs_1_f_0(MR_Float a){return a<0.0?-a:a;}
