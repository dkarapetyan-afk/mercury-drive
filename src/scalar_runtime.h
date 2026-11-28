/* Freestanding subset of the Mercury high-level C runtime used by this
   allocation-free module. Use a 64-bit Mercury int on both native and wasm32. */
#include <stdint.h>
#include "md_host.h"
typedef int64_t MR_Integer;
typedef uint64_t MR_Unsigned;
typedef uint64_t MR_Word;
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
