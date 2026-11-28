#include "scalar_runtime.h"
void MR_CALL 
mercury_drive__frame_3_p_0(
  MR_Integer param_1);

void MR_CALL 
mercury_drive__reset_2_p_0(void);

void mercury__mercury_drive__init(void);
void mercury__mercury_drive__init_type_tables(void);
void mercury__mercury_drive__init_debugger(void);
const char *mercury__mercury_drive__grade_check(void);


/*
** Automatically generated from `mercury_drive.m'
** by the Mercury compiler,
** version 22.01.8-1~noble
** configured for x86_64-pc-linux-gnu.
** Do not edit.
**
** The autoconfigured grade settings governing
** the generation of this C file were
**
** TAG_BITS=3
** UNBOXED_FLOAT=yes
** UNBOXED_INT64S=yes
** PREGENERATED_DIST=no
** HIGHLEVEL_CODE=yes
**
** END_OF_C_GRADE_INFO
*/


// :- module mercury_drive.
// :- implementation.

/*
INIT mercury__mercury_drive__init
ENDINIT
*/




























static void MR_CALL 
mercury_drive__scanlines_3_p_0(
  MR_Integer K_4);

static void MR_CALL 
mercury_drive__sh2_budget_4_p_0(
  MR_Integer C_5,
  MR_Integer N_6);

static void MR_CALL 
mercury_drive__sh2_run_4_p_0(
  MR_Integer C_5,
  MR_Integer N_6);

static void MR_CALL 
mercury_drive__sh2_slot_3_p_0(
  MR_Integer C_4);

static void MR_CALL 
mercury_drive__sh2_exec_5_p_0(
  MR_Integer C_6,
  MR_Integer O_7,
  MR_Integer PC0_8);

static void MR_CALL 
mercury_drive__sh2_exec_8_6_p_0(
  MR_Integer C_7,
  MR_Integer O_8,
  MR_Integer PC0_9,
  MR_Integer N_10);

static void MR_CALL 
mercury_drive__sh2_exec_4_7_p_0(
  MR_Integer C_8,
  MR_Integer O_9,
  MR_Integer PC0_10,
  MR_Integer N_11,
  MR_Integer M_12);

static void MR_CALL 
mercury_drive__sh2_exec_0_8_p_0(
  MR_Integer C_9,
  MR_Integer O_10,
  MR_Integer PC0_11,
  MR_Integer N_12,
  MR_Integer M_13,
  MR_Integer K_14);

static void MR_CALL 
mercury_drive__sh2_exec_c_6_p_0(
  MR_Integer C_7,
  MR_Integer O_8,
  MR_Integer PC0_9,
  MR_Integer N_10);

static void MR_CALL 
mercury_drive__sh2_exec_6_6_p_0(
  MR_Integer C_7,
  MR_Integer N_8,
  MR_Integer M_9,
  MR_Integer K_10);

static void MR_CALL 
mercury_drive__sh2_exec_3_7_p_0(
  MR_Integer C_8,
  MR_Integer O_9,
  MR_Integer N_10,
  MR_Integer M_11,
  MR_Integer K_12);

static void MR_CALL 
mercury_drive__sh2_div1_5_p_0(
  MR_Integer C_6,
  MR_Integer N_7,
  MR_Integer M_8);

static void MR_CALL 
mercury_drive__sh2_exec_2_7_p_0(
  MR_Integer C_8,
  MR_Integer O_9,
  MR_Integer N_10,
  MR_Integer M_11,
  MR_Integer K_12);

static void MR_CALL 
mercury_drive__sh2_dmul_6_p_0(
  MR_Integer C_7,
  MR_Integer Sgn_8,
  MR_Integer A0_9,
  MR_Integer B0_10);

static void MR_CALL 
mercury_drive__sh2_fault_4_p_0(
  MR_Integer C_5,
  MR_Integer O_6);

static void MR_CALL 
mercury_drive__sh2_write_6_p_0(
  MR_Integer C_7,
  MR_Integer A0_8,
  MR_Integer S_9,
  MR_Integer V0_10);

static void MR_CALL 
mercury_drive__sh2_div_write_5_p_0(
  MR_Integer C_6,
  MR_Integer A_7,
  MR_Integer V_8);

static MR_Integer MR_CALL 
mercury_drive__signed12_1_f_0(
  MR_Integer V_3);

static void MR_CALL 
mercury_drive__sh2_fetch16_4_p_0(
  MR_Integer C_5,
  MR_Integer * V_6);

static void MR_CALL 
mercury_drive__sh2_read_6_p_0(
  MR_Integer C_7,
  MR_Integer A0_8,
  MR_Integer S_9,
  MR_Integer * V_10);

static void MR_CALL 
mercury_drive__sh2_div_read_5_p_0(
  MR_Integer C_6,
  MR_Integer A_7,
  MR_Integer * V_8);

static void MR_CALL 
mercury_drive__x32_sh_reg_read16_5_p_0(
  MR_Integer C_6,
  MR_Integer Off_7,
  MR_Integer * V_8);

static MR_Integer MR_CALL 
mercury_drive__x32_sh_reg_off_1_f_0(
  MR_Integer Off_3);

static void MR_CALL 
mercury_drive__x32_fb_read_6_p_0(
  MR_Integer FB_7,
  MR_Integer Off_8,
  MR_Integer S_9,
  MR_Integer * V_10);

static MR_Integer MR_CALL 
mercury_drive__x32_sdram_0_f_0(void);

static void MR_CALL 
mercury_drive__x32_draw_line_3_p_0(
  MR_Integer Y_4);

static void MR_CALL 
mercury_drive__x32_line_rle_8_p_0(
  MR_Integer X_9,
  MR_Integer W_10,
  MR_Integer Row_11,
  MR_Integer FB_12,
  MR_Integer WPtr_13,
  MR_Integer PRI_14);

static void MR_CALL 
mercury_drive__x32_rle_span_9_p_0(
  MR_Integer X_10,
  MR_Integer XEnd_11,
  MR_Integer Row_12,
  MR_Integer RGBA_13,
  MR_Integer Prio_14,
  MR_Integer PRI_15,
  MR_Integer Trans_16);

static void MR_CALL 
mercury_drive__x32_line_direct_8_p_0(
  MR_Integer X_9,
  MR_Integer W_10,
  MR_Integer Row_11,
  MR_Integer FB_12,
  MR_Integer LOff_13,
  MR_Integer PRI_14);

static void MR_CALL 
mercury_drive__x32_line_packed_9_p_0(
  MR_Integer X_10,
  MR_Integer W_11,
  MR_Integer Row_12,
  MR_Integer FB_13,
  MR_Integer LOff_14,
  MR_Integer Shift_15,
  MR_Integer PRI_16);

static void MR_CALL 
mercury_drive__x32_mix_pixel_7_p_0(
  MR_Integer P_8,
  MR_Integer RGBA_9,
  MR_Integer Prio_10,
  MR_Integer PRI_11,
  MR_Integer Trans_12);

static void MR_CALL 
mercury_drive__cd_step_line_3_p_0(
  MR_Integer Y_4);

static void MR_CALL 
mercury_drive__cd_dispatch_irqs_2_p_0(void);

static void MR_CALL 
mercury_drive__zbudget_3_p_0(
  MR_Integer N_4);

static void MR_CALL 
mercury_drive__zstep_3_p_0(
  MR_Integer O_4);

static void MR_CALL 
mercury_drive__zindex_4_p_0(
  MR_Integer P_5,
  MR_Integer O_6);

static void MR_CALL 
mercury_drive__zed_3_p_0(
  MR_Integer O_4);

static void MR_CALL 
mercury_drive__zfail_3_p_0(
  MR_Integer O_4);

static void MR_CALL 
mercury_drive__zcb_3_p_0(
  MR_Integer O_4);

static void MR_CALL 
mercury_drive__zacc_3_p_0(
  MR_Integer Y_4);

static void MR_CALL 
mercury_drive__rot_5_p_0(
  MR_Integer Y_6,
  MR_Integer A_7,
  MR_Integer F_8,
  MR_Integer * V_9,
  MR_Integer * C_10);

static void MR_CALL 
mercury_drive__zswap_4_p_0(
  MR_Integer R_5,
  MR_Integer N_6);

static void MR_CALL 
mercury_drive__zalu_4_p_0(
  MR_Integer Y_5,
  MR_Integer B_6);

static MR_Integer MR_CALL 
mercury_drive__parbit_1_f_0(
  MR_Integer V_3);

static void MR_CALL 
mercury_drive__zcond_4_p_0(
  MR_Integer C_5,
  MR_Integer * T_6);

static MR_Integer MR_CALL 
mercury_drive__zs_1_f_0(
  MR_Integer V_3);

static void MR_CALL 
mercury_drive__zpop_3_p_0(
  MR_Integer * V_4);

static void MR_CALL 
mercury_drive__zrw_4_p_0(
  MR_Integer R_5,
  MR_Integer V_6);

static void MR_CALL 
mercury_drive__zr_4_p_0(
  MR_Integer R_5,
  MR_Integer * V_6);

static void MR_CALL 
mercury_drive__zpw_4_p_0(
  MR_Integer P_5,
  MR_Integer V_6);

static void MR_CALL 
mercury_drive__zp_4_p_0(
  MR_Integer P_5,
  MR_Integer * V_6);

static void MR_CALL 
mercury_drive__zwread_4_p_0(
  MR_Integer A_5,
  MR_Integer * V_6);

static void MR_CALL 
mercury_drive__zwfetch_3_p_0(
  MR_Integer * V_4);

static void MR_CALL 
mercury_drive__zfetch_3_p_0(
  MR_Integer * V_4);

static void MR_CALL 
mercury_drive__zread_4_p_0(
  MR_Integer Addr_5,
  MR_Integer * V_6);

static void MR_CALL 
mercury_drive__zpush_3_p_0(
  MR_Integer V_4);

static void MR_CALL 
mercury_drive__zwwrite_4_p_0(
  MR_Integer A_5,
  MR_Integer V_6);

static void MR_CALL 
mercury_drive__zwrite_4_p_0(
  MR_Integer Addr_5,
  MR_Integer V0_6);

static void MR_CALL 
mercury_drive__interrupt_4_p_0(
  MR_Integer Cpu_5,
  MR_Integer Level_6);

static void MR_CALL 
mercury_drive__cpu_budget_4_p_0(
  MR_Integer Cpu_5,
  MR_Integer N_6);

static void MR_CALL 
mercury_drive__cpu_4_p_0(
  MR_Integer Cpu_5,
  MR_Integer O_6);

static void MR_CALL 
mercury_drive__exchange_4_p_0(
  MR_Integer A_5,
  MR_Integer B_6);

static void MR_CALL 
mercury_drive__shifts_7_p_0(
  MR_Integer Cpu_8,
  MR_Integer O_9,
  MR_Integer R_10,
  MR_Integer N_11,
  MR_Integer Q_12);

static void MR_CALL 
mercury_drive__shift_n_12_p_0(
  MR_Integer N_13,
  MR_Integer Dir_14,
  MR_Integer K_15,
  MR_Integer S_16,
  MR_Integer A_17,
  MR_Integer X_18,
  MR_Integer C0_19,
  MR_Integer O0_20,
  MR_Integer * V_21,
  MR_Integer * C_22,
  MR_Integer * XF_23,
  MR_Integer * OV_24);

static void MR_CALL 
mercury_drive__misc_8_p_0(
  MR_Integer Cpu_9,
  MR_Integer O_10,
  MR_Integer M_11,
  MR_Integer N_12,
  MR_Integer R_13,
  MR_Integer Q_14);

static void MR_CALL 
mercury_drive__movem_6_p_0(
  MR_Integer Cpu_7,
  MR_Integer O_8,
  MR_Integer M_9,
  MR_Integer N_10);

static void MR_CALL 
mercury_drive__movem_regs_10_p_0(
  MR_Integer Cpu_11,
  MR_Integer I_12,
  MR_Integer B_13,
  MR_Integer S_14,
  MR_Integer M_15,
  MR_Integer L_16,
  MR_Integer A_17,
  MR_Integer * End_18);

static void MR_CALL 
mercury_drive__pop_5_p_0(
  MR_Integer Cpu_6,
  MR_Integer S_7,
  MR_Integer * V_8);

static void MR_CALL 
mercury_drive__cpu_read_6_p_0(
  MR_Integer Cpu_7,
  MR_Integer A_8,
  MR_Integer S_9,
  MR_Integer * V_10);

static void MR_CALL 
mercury_drive__fault_4_p_0(
  MR_Integer Cpu_5,
  MR_Integer O_6);

static void MR_CALL 
mercury_drive__push_5_p_0(
  MR_Integer Cpu_6,
  MR_Integer S_7,
  MR_Integer V_8);

static void MR_CALL 
mercury_drive__cond_5_p_0(
  MR_Integer Cpu_6,
  MR_Integer K_7,
  MR_Integer * T_8);

static void MR_CALL 
mercury_drive__mathflags_9_p_0(
  MR_Integer Cpu_10,
  MR_Integer Sub_11,
  MR_Integer S_12,
  MR_Integer A0_13,
  MR_Integer B0_14,
  MR_Integer V_15,
  MR_Integer X_16);

static void MR_CALL 
mercury_drive__flags_5_p_0(
  MR_Integer Cpu_6,
  MR_Integer S_7,
  MR_Integer V_8);

static MR_Integer MR_CALL 
mercury_drive__nz_2_f_0(
  MR_Integer S_4,
  MR_Integer V_5);

static void MR_CALL 
mercury_drive__operand_7_p_0(
  MR_Integer Cpu_8,
  MR_Integer O_9,
  MR_Integer S_10,
  MR_Integer * E_11,
  MR_Integer * V_12);

static void MR_CALL 
mercury_drive__dst_6_p_0(
  MR_Integer Cpu_7,
  MR_Integer E_8,
  MR_Integer S_9,
  MR_Integer V_10);

static void MR_CALL 
mercury_drive__sub_write_5_p_0(
  MR_Integer A0_6,
  MR_Integer S_7,
  MR_Integer V0_8);

static void MR_CALL 
mercury_drive__rf_write_5_p_0(
  MR_Integer A_6,
  MR_Integer S_7,
  MR_Integer V0_8);

static void MR_CALL 
mercury_drive__rf_keyon_5_p_0(
  MR_Integer Ch_6,
  MR_Integer OldMask_7,
  MR_Integer NewMask_8);

static void MR_CALL 
mercury_drive__cd_ga_sub_write_5_p_0(
  MR_Integer A_6,
  MR_Integer S_7,
  MR_Integer V_8);

static void MR_CALL 
mercury_drive__cd_asic_render_2_p_0(void);

static void MR_CALL 
mercury_drive__cd_asic_rows_14_p_0(
  MR_Integer Row_15,
  MR_Integer Height_16,
  MR_Integer Width_17,
  MR_Integer RPT_18,
  MR_Integer STS_19,
  MR_Integer SMS_20,
  MR_Integer MapBase_21,
  MR_Integer VCells_22,
  MR_Integer ImgBase_23,
  MR_Integer XOff_24,
  MR_Integer YOff_25,
  MR_Integer TraceBase_26);

static void MR_CALL 
mercury_drive__cd_asic_cols_16_p_0(
  MR_Integer Col_17,
  MR_Integer Width_18,
  MR_Integer PY_19,
  MR_Integer XOff_20,
  MR_Integer X_21,
  MR_Integer Y_22,
  MR_Integer DX_23,
  MR_Integer DY_24,
  MR_Integer RPT_25,
  MR_Integer STS_26,
  MR_Integer SMS_27,
  MR_Integer MapBase_28,
  MR_Integer VCells_29,
  MR_Integer ImgBase_30);

static void MR_CALL 
mercury_drive__wrword_wordram_4_p_0(
  MR_Integer Off_5,
  MR_Integer * V_6);

static void MR_CALL 
mercury_drive__cd_cdc_dma_2_p_0(void);

static void MR_CALL 
mercury_drive__cd_copy_pcm_5_p_0(
  MR_Integer Src_6,
  MR_Integer Dst_7,
  MR_Integer N_8);

static void MR_CALL 
mercury_drive__bus_write_5_p_0(
  MR_Integer A0_6,
  MR_Integer S_7,
  MR_Integer V0_8);

static void MR_CALL 
mercury_drive__x32_68k_reg_write_5_p_0(
  MR_Integer A_6,
  MR_Integer S_7,
  MR_Integer V_8);

static void MR_CALL 
mercury_drive__x32_reg_write16_5_p_0(
  MR_Integer Who_6,
  MR_Integer Off_7,
  MR_Integer V0_8);

static void MR_CALL 
mercury_drive__x32_fire_irq_4_p_0(
  MR_Integer C_5,
  MR_Integer Bit_6);

static void MR_CALL 
mercury_drive__x32_pwm_commit_2_p_0(void);

static void MR_CALL 
mercury_drive__x32_autofill_3_p_0(
  MR_Integer Data_4);

static void MR_CALL 
mercury_drive__x32_autofill_loop_6_p_0(
  MR_Integer N_7,
  MR_Integer FB_8,
  MR_Integer Addr_9,
  MR_Integer Data_10);

static void MR_CALL 
mercury_drive__x32_update_cram_4_p_0(
  MR_Integer Idx_5,
  MR_Integer W_6);

static void MR_CALL 
mercury_drive__x32_68k_write_fb_5_p_0(
  MR_Integer A_6,
  MR_Integer S_7,
  MR_Integer V_8);

static void MR_CALL 
mercury_drive__x32_fb_write_7_p_0(
  MR_Integer FB_8,
  MR_Integer Over_9,
  MR_Integer Off_10,
  MR_Integer S_11,
  MR_Integer V_12);

static void MR_CALL 
mercury_drive__cd_ga_main_write_5_p_0(
  MR_Integer A_6,
  MR_Integer S_7,
  MR_Integer V_8);

static void MR_CALL 
mercury_drive__cd_raise_irq_3_p_0(
  MR_Integer Level_4);

static void MR_CALL 
mercury_drive__cd_reset_subcpu_2_p_0(void);

static void MR_CALL 
mercury_drive__cd_main_write_5_p_0(
  MR_Integer A_6,
  MR_Integer S_7,
  MR_Integer V_8);

static MR_Integer MR_CALL 
mercury_drive__z_0_f_0(void);

static void MR_CALL 
mercury_drive__ym_write_4_p_0(
  MR_Integer P_5,
  MR_Integer B_6);

static void MR_CALL 
mercury_drive__keys_5_p_0(
  MR_Integer I_6,
  MR_Integer Ch_7,
  MR_Integer B_8);

static void MR_CALL 
mercury_drive__psg_write_3_p_0(
  MR_Integer B_4);

static void MR_CALL 
mercury_drive__vdp_control_3_p_0(
  MR_Integer W_4);

static void MR_CALL 
mercury_drive__vdp_dma_2_p_0(void);

static void MR_CALL 
mercury_drive__dma_words_4_p_0(
  MR_Integer N_5,
  MR_Integer A_6);

static void MR_CALL 
mercury_drive__vdp_data_3_p_0(
  MR_Integer V_4);

static void MR_CALL 
mercury_drive__src_6_p_0(
  MR_Integer Cpu_7,
  MR_Integer E_8,
  MR_Integer S_9,
  MR_Integer * V_10);

static void MR_CALL 
mercury_drive__ea_7_p_0(
  MR_Integer Cpu_8,
  MR_Integer M_9,
  MR_Integer R_10,
  MR_Integer S_11,
  MR_Integer * E_12);

static void MR_CALL 
mercury_drive__index_addr_5_p_0(
  MR_Integer Cpu_6,
  MR_Integer BaseAddr_7,
  MR_Integer * A_8);

static void MR_CALL 
mercury_drive__fetchlong_4_p_0(
  MR_Integer Cpu_5,
  MR_Integer * V_6);

static MR_Integer MR_CALL 
mercury_drive__siz_1_f_0(
  MR_Integer N_3);

static MR_Integer MR_CALL 
mercury_drive__signed_2_f_0(
  MR_Integer V_4,
  MR_Integer S_5);

static MR_Integer MR_CALL 
mercury_drive__signbit_1_f_0(
  MR_Integer S_3);

static MR_Integer MR_CALL 
mercury_drive__mask_1_f_0(
  MR_Integer S_3);

static MR_Integer MR_CALL 
mercury_drive__cpu_base_1_f_0(
  MR_Integer Cpu_3);

static void MR_CALL 
mercury_drive__fetch_4_p_0(
  MR_Integer Cpu_5,
  MR_Integer * V_6);

static void MR_CALL 
mercury_drive__sub_read_5_p_0(
  MR_Integer A0_6,
  MR_Integer S_7,
  MR_Integer * V_8);

static void MR_CALL 
mercury_drive__rf_read_5_p_0(
  MR_Integer A_6,
  MR_Integer S_7,
  MR_Integer * V_8);

static void MR_CALL 
mercury_drive__cd_ga_sub_read_5_p_0(
  MR_Integer A_6,
  MR_Integer S_7,
  MR_Integer * V_8);

static void MR_CALL 
mercury_drive__samples_4_p_0(
  MR_Integer I_5,
  MR_Integer End_6);

static void MR_CALL 
mercury_drive__x32_pwm_sample_5_p_0(
  MR_Integer SampleIdx_6,
  MR_Integer * L_7,
  MR_Integer * R_8);

static void MR_CALL 
mercury_drive__rf_mix_8_p_0(
  MR_Integer Ch_9,
  MR_Integer Mask_10,
  MR_Integer LA_11,
  MR_Integer RA_12,
  MR_Integer * L_13,
  MR_Integer * R_14);

static MR_Integer MR_CALL 
mercury_drive__cd_pcm_0_f_0(void);

static MR_Integer MR_CALL 
mercury_drive__rf_0_f_0(void);

static void MR_CALL 
mercury_drive__fm_channels_7_p_0(
  MR_Integer Ch_8,
  MR_Integer LA_9,
  MR_Integer RA_10,
  MR_Integer * L_11,
  MR_Integer * R_12);

static void MR_CALL 
mercury_drive__op_8_p_0(
  MR_Integer I_9,
  MR_Integer Ch_10,
  MR_Integer Base_11,
  MR_Integer Inc_12,
  MR_Integer Mod_13,
  MR_Integer * Sample_14);

static MR_Integer MR_CALL 
mercury_drive__sine_1_f_0(
  MR_Integer I_1);

static MR_Integer MR_CALL 
mercury_drive__ops_0_f_0(void);

static MR_Integer MR_CALL 
mercury_drive__ym_0_f_0(void);

static void MR_CALL 
mercury_drive__psg_sample_5_p_0(
  MR_Integer C_6,
  MR_Integer Sum_7,
  MR_Integer * V_8);

static MR_Integer MR_CALL 
mercury_drive__volume_1_f_0(
  MR_Integer A_3);

static void MR_CALL 
mercury_drive__draw_line_3_p_0(
  MR_Integer Y_4);

static void MR_CALL 
mercury_drive__sprite_line_8_p_0(
  MR_Integer I_9,
  MR_Integer Seen_10,
  MR_Integer Y_11,
  MR_Integer W_12,
  MR_Integer Count_13,
  MR_Integer Dots_14);

static void MR_CALL 
mercury_drive__sprite_cols_10_p_0(
  MR_Integer I_11,
  MR_Integer WT_12,
  MR_Integer HT_13,
  MR_Integer X_14,
  MR_Integer Y_15,
  MR_Integer W_16,
  MR_Integer TY_17,
  MR_Integer T_18);

static void MR_CALL 
mercury_drive__tile_line_4_p_0(
  MR_Integer Y_5,
  MR_Integer W_6);

static void MR_CALL 
mercury_drive__window_line_6_p_0(
  MR_Integer X_7,
  MR_Integer End_8,
  MR_Integer Y_9,
  MR_Integer W_10);

static void MR_CALL 
mercury_drive__plane_line_11_p_0(
  MR_Integer X_12,
  MR_Integer End_13,
  MR_Integer Y_14,
  MR_Integer Scroll_15,
  MR_Integer SY_16,
  MR_Integer NW_17,
  MR_Integer NH_18,
  MR_Integer Base_19,
  MR_Integer Order_20);

static void MR_CALL 
mercury_drive__pal_pixels_11_p_0(
  MR_Integer I_12,
  MR_Integer Width_13,
  MR_Integer Start_14,
  MR_Integer Pix_15,
  MR_Integer Adr_16,
  MR_Integer Pal_17,
  MR_Integer Flip_18,
  MR_Integer Pr_19,
  MR_Integer Sp_20);

static MR_Integer MR_CALL 
mercury_drive__table_dim_1_f_0(
  MR_Integer V_3);

static MR_Integer MR_CALL 
mercury_drive__vsram_0_f_0(void);

static void MR_CALL 
mercury_drive__fill_line_5_p_0(
  MR_Integer I_6,
  MR_Integer End_7,
  MR_Integer C_8);

static MR_Integer MR_CALL 
mercury_drive__vr_0_f_0(void);

static void MR_CALL 
mercury_drive__bus_read_5_p_0(
  MR_Integer A0_6,
  MR_Integer S_7,
  MR_Integer * V_8);

static void MR_CALL 
mercury_drive__x32_reg_read16_4_p_0(
  MR_Integer Off_5,
  MR_Integer * V_6);

static void MR_CALL 
mercury_drive__x32_68k_read_mid_5_p_0(
  MR_Integer A_6,
  MR_Integer S_7,
  MR_Integer * V_8);

static void MR_CALL 
mercury_drive__cd_ga_main_read_5_p_0(
  MR_Integer A_6,
  MR_Integer S_7,
  MR_Integer * V_8);

static void MR_CALL 
mercury_drive__cd_main_read_5_p_0(
  MR_Integer A_6,
  MR_Integer S_7,
  MR_Integer * V_8);

static MR_Integer MR_CALL 
mercury_drive__cd_word_0_f_0(void);

static MR_Integer MR_CALL 
mercury_drive__cd_prg_0_f_0(void);

static MR_Integer MR_CALL 
mercury_drive__cd_0_f_0(void);

static void MR_CALL 
mercury_drive__vdp_read_3_p_0(
  MR_Integer * V_4);

static void MR_CALL 
mercury_drive__vdp_advance_3_p_0(
  MR_Integer A_4);

static void MR_CALL 
mercury_drive__vrword_4_p_0(
  MR_Integer A_5,
  MR_Integer * V_6);

static MR_Integer MR_CALL 
mercury_drive__cart_mars_1_f_0(
  MR_Integer I_3);

static MR_Integer MR_CALL 
mercury_drive__x32_0_f_0(void);

static MR_Integer MR_CALL 
mercury_drive__zram_0_f_0(void);

static MR_Integer MR_CALL 
mercury_drive__ram_0_f_0(void);

static MR_Integer MR_CALL 
mercury_drive__cart_1_f_0(
  MR_Integer I_1);

static void MR_CALL 
mercury_drive__wr_4_p_0(
  MR_Integer I_1,
  MR_Integer V_2);

static void MR_CALL 
mercury_drive__rd_4_p_0(
  MR_Integer I_1,
  MR_Integer * V_2);

static void MR_CALL 
mercury_drive__x32_reset_2_p_0(void);

static MR_Integer MR_CALL 
mercury_drive__sh_1_f_0(
  MR_Integer C_3);

static void MR_CALL 
mercury_drive__cd_reset_2_p_0(void);

static void MR_CALL 
mercury_drive__rf_init_pan_3_p_0(
  MR_Integer C_4);

static void MR_CALL 
mercury_drive__copy_cart_to_cells_5_p_0(
  MR_Integer Src_6,
  MR_Integer Dst_7,
  MR_Integer N_8);

static MR_Integer MR_CALL 
mercury_drive__cart32_1_f_0(
  MR_Integer A_3);

static MR_Integer MR_CALL 
mercury_drive__cart16_1_f_0(
  MR_Integer A_3);

static MR_Integer MR_CALL 
mercury_drive__detect_hw_0_f_0(void);

static void MR_CALL 
mercury_drive__clear_4_p_0(
  MR_Integer I_5,
  MR_Integer E_6);













#line 12 "mercury_drive.m"
void 
md_reset(void)
#line 12 "mercury_drive.m"
{
#line 12 "mercury_drive.m"
	mercury_drive__reset_2_p_0();
}

#line 13 "mercury_drive.m"
void 
md_frame(
  MR_Integer Pad_4)
#line 13 "mercury_drive.m"
{
#line 13 "mercury_drive.m"
	mercury_drive__frame_3_p_0((MR_Integer) Pad_4);
}


void MR_CALL 
mercury_drive__frame_3_p_0(
  MR_Integer Pad_4)
{
  {
    MR_bool succeeded;
    MR_Integer Hw_6;
    MR_Integer F_7;
    MR_Integer W_8;
    MR_Integer Var_11 = (MR_Integer) 30;
    MR_Integer Var_13;
    MR_Integer Var_25;
    MR_Integer Var_27;
    MR_Integer Var_29;
    MR_Integer Var_30;
    MR_Integer Var_32;
    MR_Integer Var_33;
    MR_Integer Var_35;
    MR_Integer Var_36;
    MR_Integer Var_37;
    MR_Integer Var_38;
    MR_Integer Var_40;
    MR_Integer Var_41;

{
#define MR_PROC_LABEL mercury_drive__frame_3_p_0

	MR_Integer I;
	MR_Integer V;
	MR_Word IO0;
	MR_Word IO;

	I = Var_11 ;
	V = Pad_4 ;
	IO0 = (MR_Word)(MR_Integer) 0 ;
		{
md_cells[(unsigned) I] = (unsigned) V; IO = IO0;

		;}
#undef MR_PROC_LABEL
}
    Var_13 = (MR_Integer) 55;
{
#define MR_PROC_LABEL mercury_drive__frame_3_p_0

	MR_Integer I;
	MR_Integer V;
	MR_Word IO0;
	MR_Word IO;

	I = Var_13 ;
	IO0 = (MR_Word)(MR_Integer) 0 ;
		{
V = md_cells[(unsigned) I]; IO = IO0;

		;}
#undef MR_PROC_LABEL
	 Hw_6  = V;
}
    succeeded = (Hw_6 == (MR_Integer) 2);
    if (succeeded)
    {
      MR_Integer Var_15;
      MR_Integer Var_16;
      MR_Integer Var_18 = (MR_Integer) 299392;
      MR_Integer Var_19 = (MR_Integer) 36;
      MR_Integer Var_20;
      MR_Integer Var_21;
      MR_Integer Var_23;
      MR_Integer Var_24;

      Var_15 = (MR_Integer) ((MR_Unsigned) Var_18 + (MR_Unsigned) Var_19);
      Var_16 = (MR_Integer) 0;
{
#define MR_PROC_LABEL mercury_drive__frame_3_p_0

	MR_Integer I;
	MR_Integer V;
	MR_Word IO0;
	MR_Word IO;

	I = Var_15 ;
	V = Var_16 ;
	IO0 = (MR_Word)(MR_Integer) 0 ;
		{
md_cells[(unsigned) I] = (unsigned) V; IO = IO0;

		;}
#undef MR_PROC_LABEL
}
      Var_23 = (MR_Integer) 299392;
      Var_24 = (MR_Integer) 37;
      Var_20 = (MR_Integer) ((MR_Unsigned) Var_23 + (MR_Unsigned) Var_24);
      Var_21 = (MR_Integer) 0;
{
#define MR_PROC_LABEL mercury_drive__frame_3_p_0

	MR_Integer I;
	MR_Integer V;
	MR_Word IO0;
	MR_Word IO;

	I = Var_20 ;
	V = Var_21 ;
	IO0 = (MR_Word)(MR_Integer) 0 ;
		{
md_cells[(unsigned) I] = (unsigned) V; IO = IO0;

		;}
#undef MR_PROC_LABEL
}
    }
    Var_25 = (MR_Integer) 0;
    mercury_drive__scanlines_3_p_0(Var_25);
    Var_27 = (MR_Integer) 22;
{
#define MR_PROC_LABEL mercury_drive__frame_3_p_0

	MR_Integer I;
	MR_Integer V;
	MR_Word IO0;
	MR_Word IO;

	I = Var_27 ;
	IO0 = (MR_Word)(MR_Integer) 0 ;
		{
V = md_cells[(unsigned) I]; IO = IO0;

		;}
#undef MR_PROC_LABEL
	 F_7  = V;
}
    Var_29 = (MR_Integer) 22;
    Var_32 = (MR_Integer) 1;
    Var_30 = (MR_Integer) ((MR_Unsigned) F_7 + (MR_Unsigned) Var_32);
{
#define MR_PROC_LABEL mercury_drive__frame_3_p_0

	MR_Integer I;
	MR_Integer V;
	MR_Word IO0;
	MR_Word IO;

	I = Var_29 ;
	V = Var_30 ;
	IO0 = (MR_Word)(MR_Integer) 0 ;
		{
md_cells[(unsigned) I] = (unsigned) V; IO = IO0;

		;}
#undef MR_PROC_LABEL
}
    Var_35 = (MR_Integer) 131712;
    Var_36 = (MR_Integer) 12;
    Var_33 = (MR_Integer) ((MR_Unsigned) Var_35 + (MR_Unsigned) Var_36);
{
#define MR_PROC_LABEL mercury_drive__frame_3_p_0

	MR_Integer I;
	MR_Integer V;
	MR_Word IO0;
	MR_Word IO;

	I = Var_33 ;
	IO0 = (MR_Word)(MR_Integer) 0 ;
		{
V = md_cells[(unsigned) I]; IO = IO0;

		;}
#undef MR_PROC_LABEL
	 W_8  = V;
}
    Var_37 = (MR_Integer) 23;
    Var_41 = (MR_Integer) 1;
    Var_40 = (W_8 & Var_41);
    succeeded = (Var_40 == (MR_Integer) 1);
    if (succeeded)
      Var_38 = (MR_Integer) 320;
    else
      Var_38 = (MR_Integer) 256;
{
#define MR_PROC_LABEL mercury_drive__frame_3_p_0

	MR_Integer I;
	MR_Integer V;
	MR_Word IO0;
	MR_Word IO;

	I = Var_37 ;
	V = Var_38 ;
	IO0 = (MR_Word)(MR_Integer) 0 ;
		{
md_cells[(unsigned) I] = (unsigned) V; IO = IO0;

		;}
#undef MR_PROC_LABEL
}
  }
}

static void MR_CALL 
mercury_drive__scanlines_3_p_0(
  MR_Integer K_4)
{
  while (MR_TRUE)
  {
    MR_bool succeeded;
    MR_Integer Var_26 = (MR_Integer) 262;

    // setup for model_det tailcalls optimized into a loop
    ;
    succeeded = (K_4 < Var_26);
    if (succeeded)
    {
      MR_Integer Y_6;
      MR_Integer Hw_7;
      MR_Integer Active_17;
      MR_Integer Blank_19;
      MR_Integer Bus_20;
      MR_Integer Run_21;
      MR_Integer Var_27;
      MR_Integer Var_28 = (MR_Integer) 224;
      MR_Integer Var_29;
      MR_Integer Var_30;
      MR_Integer Var_32;
      MR_Integer Var_143;
      MR_Integer Var_145;
      MR_Integer Var_146;
      MR_Integer Var_148;
      MR_Integer Var_171;
      MR_Integer Var_173;
      MR_Integer Var_174;
      MR_Integer Var_176;
      MR_Integer Var_177;
      MR_Integer Var_179;
      MR_Integer Var_208;
      MR_Integer Var_209;
      MR_Integer Var_211;
      MR_Integer Var_212;
      MR_Integer Var_213;
      MR_Integer Var_214;
      MR_Integer Var_215;
      MR_Integer Var_216;
      MR_Integer Var_217;
      MR_Integer Var_218;
      MR_Integer Var_219;
      MR_Integer Var_221;
      MR_Integer Var_109;
      MR_Integer next_value_of_K_4;

      Var_27 = (MR_Integer) ((MR_Unsigned) K_4 + (MR_Unsigned) Var_28);
      Var_29 = (MR_Integer) 262;
      Y_6 = (Var_27 % Var_29);
      Var_30 = (MR_Integer) 33;
      mercury_drive__wr_4_p_0(Var_30, Y_6);
      Var_32 = (MR_Integer) 55;
      mercury_drive__rd_4_p_0(Var_32, &Hw_7);
      succeeded = (Y_6 == (MR_Integer) 224);
      if (succeeded)
      {
        MR_Integer St_8;
        MR_Integer IE_9;
        MR_Integer Var_34 = (MR_Integer) 28;
        MR_Integer Var_36;
        MR_Integer Var_37;
        MR_Integer Var_39;
        MR_Integer Var_40;
        MR_Integer Var_42;
        MR_Integer Var_43;
        MR_Integer Var_44;
        MR_Integer Var_45;

        mercury_drive__rd_4_p_0(Var_34, &St_8);
        Var_36 = (MR_Integer) 28;
        Var_39 = (MR_Integer) 136;
        Var_37 = (St_8 | Var_39);
        mercury_drive__wr_4_p_0(Var_36, Var_37);
        Var_42 = mercury_drive__vr_0_f_0();
        Var_43 = (MR_Integer) 1;
        Var_40 = (MR_Integer) ((MR_Unsigned) Var_42 + (MR_Unsigned) Var_43);
        mercury_drive__rd_4_p_0(Var_40, &IE_9);
        Var_45 = (MR_Integer) 32;
        Var_44 = (IE_9 & Var_45);
        succeeded = (Var_44 != (MR_Integer) 0);
        if (succeeded)
        {
          MR_Integer Var_46 = (MR_Integer) 0;
          MR_Integer Var_47 = (MR_Integer) 6;

          mercury_drive__interrupt_4_p_0(Var_46, Var_47);
        }
        succeeded = (Hw_7 == (MR_Integer) 2);
        if (succeeded)
        {
          MR_Integer FC0_10;
          MR_Integer FSP_11;
          MR_Integer Var_49;
          MR_Integer Var_51;
          MR_Integer Var_52;
          MR_Integer Var_53;
          MR_Integer Var_55;
          MR_Integer Var_56;
          MR_Integer Var_57;
          MR_Integer Var_58;
          MR_Integer Var_60;
          MR_Integer Var_61;
          MR_Integer Var_62;
          MR_Integer Var_63;
          MR_Integer Var_64;
          MR_Integer Var_65;
          MR_Integer Var_66;
          MR_Integer Var_67;
          MR_Integer Var_68;
          MR_Integer Var_69;
          MR_Integer Var_71;
          MR_Integer Var_72;

          Var_51 = mercury_drive__x32_0_f_0();
          Var_52 = (MR_Integer) 21;
          Var_49 = (MR_Integer) ((MR_Unsigned) Var_51 + (MR_Unsigned) Var_52);
          mercury_drive__rd_4_p_0(Var_49, &FC0_10);
          Var_55 = mercury_drive__x32_0_f_0();
          Var_56 = (MR_Integer) 22;
          Var_53 = (MR_Integer) ((MR_Unsigned) Var_55 + (MR_Unsigned) Var_56);
          mercury_drive__rd_4_p_0(Var_53, &FSP_11);
          Var_60 = mercury_drive__x32_0_f_0();
          Var_61 = (MR_Integer) 21;
          Var_57 = (MR_Integer) ((MR_Unsigned) Var_60 + (MR_Unsigned) Var_61);
          Var_64 = (MR_Integer) 65534;
          Var_63 = (FC0_10 & Var_64);
          Var_66 = (MR_Integer) 1;
          Var_65 = (FSP_11 & Var_66);
          Var_62 = (Var_63 | Var_65);
          Var_67 = (MR_Integer) 32768;
          Var_58 = (Var_62 | Var_67);
          mercury_drive__wr_4_p_0(Var_57, Var_58);
          Var_68 = (MR_Integer) 0;
          Var_69 = (MR_Integer) 3;
          mercury_drive__x32_fire_irq_4_p_0(Var_68, Var_69);
          Var_71 = (MR_Integer) 1;
          Var_72 = (MR_Integer) 3;
          mercury_drive__x32_fire_irq_4_p_0(Var_71, Var_72);
        }
      }
      else
      {
        succeeded = (Y_6 == (MR_Integer) 0);
        if (succeeded)
        {
          MR_Integer Var_74 = (MR_Integer) 28;
          MR_Integer Var_75 = (MR_Integer) 0;

          mercury_drive__wr_4_p_0(Var_74, Var_75);
          succeeded = (Hw_7 == (MR_Integer) 2);
          if (succeeded)
          {
            MR_Integer FC1_12;
            MR_Integer Var_77;
            MR_Integer Var_79;
            MR_Integer Var_80;
            MR_Integer Var_81;
            MR_Integer Var_82;
            MR_Integer Var_84;
            MR_Integer Var_85;
            MR_Integer Var_86;

            Var_79 = mercury_drive__x32_0_f_0();
            Var_80 = (MR_Integer) 21;
            Var_77 = (MR_Integer) ((MR_Unsigned) Var_79 + (MR_Unsigned) Var_80);
            mercury_drive__rd_4_p_0(Var_77, &FC1_12);
            Var_84 = mercury_drive__x32_0_f_0();
            Var_85 = (MR_Integer) 21;
            Var_81 = (MR_Integer) ((MR_Unsigned) Var_84 + (MR_Unsigned) Var_85);
            Var_86 = (MR_Integer) 32767;
            Var_82 = (FC1_12 & Var_86);
            mercury_drive__wr_4_p_0(Var_81, Var_82);
          }
        }
      }
      succeeded = (Hw_7 == (MR_Integer) 2);
      if (succeeded)
      {
        MR_Integer FBH_13;
        MR_Integer Var_87;
        MR_Integer Var_89;
        MR_Integer Var_90;
        MR_Integer Var_91;
        MR_Integer Var_92;
        MR_Integer Var_94;
        MR_Integer Var_95;
        MR_Integer Var_96;
        MR_Integer Var_97;
        MR_Integer Var_98;
        MR_Integer Var_100;
        MR_Integer Var_101;
        MR_Integer Var_103;
        MR_Integer Var_104;

        Var_89 = mercury_drive__x32_0_f_0();
        Var_90 = (MR_Integer) 21;
        Var_87 = (MR_Integer) ((MR_Unsigned) Var_89 + (MR_Unsigned) Var_90);
        mercury_drive__rd_4_p_0(Var_87, &FBH_13);
        Var_94 = mercury_drive__x32_0_f_0();
        Var_95 = (MR_Integer) 21;
        Var_91 = (MR_Integer) ((MR_Unsigned) Var_94 + (MR_Unsigned) Var_95);
        Var_96 = (MR_Integer) 49151;
        Var_92 = (FBH_13 & Var_96);
        mercury_drive__wr_4_p_0(Var_91, Var_92);
        Var_97 = (MR_Integer) 0;
        Var_98 = (MR_Integer) 44;
        mercury_drive__cpu_budget_4_p_0(Var_97, Var_98);
        Var_100 = (MR_Integer) 0;
        Var_101 = (MR_Integer) 145;
        mercury_drive__sh2_budget_4_p_0(Var_100, Var_101);
        Var_103 = (MR_Integer) 1;
        Var_104 = (MR_Integer) 145;
        mercury_drive__sh2_budget_4_p_0(Var_103, Var_104);
      }
      else
      {
        MR_Integer Var_106 = (MR_Integer) 0;
        MR_Integer Var_107 = (MR_Integer) 44;

        mercury_drive__cpu_budget_4_p_0(Var_106, Var_107);
      }
      Var_109 = (MR_Integer) 224;
      succeeded = (Y_6 < Var_109);
      if (succeeded)
      {
        MR_Integer HC_14;
        MR_Integer Var_112;

        mercury_drive__draw_line_3_p_0(Y_6);
        succeeded = (Hw_7 == (MR_Integer) 2);
        if (succeeded)
          mercury_drive__x32_draw_line_3_p_0(Y_6);
        Var_112 = (MR_Integer) 53;
        mercury_drive__rd_4_p_0(Var_112, &HC_14);
        succeeded = (HC_14 == (MR_Integer) 0);
        if (succeeded)
        {
          MR_Integer Reload_15;
          MR_Integer HE_16;
          MR_Integer Var_114;
          MR_Integer Var_116;
          MR_Integer Var_117;
          MR_Integer Var_118;
          MR_Integer Var_120;
          MR_Integer Var_122;
          MR_Integer Var_123;

          Var_116 = mercury_drive__vr_0_f_0();
          Var_117 = (MR_Integer) 10;
          Var_114 = (MR_Integer) ((MR_Unsigned) Var_116 + (MR_Unsigned) Var_117);
          mercury_drive__rd_4_p_0(Var_114, &Reload_15);
          Var_118 = (MR_Integer) 53;
          mercury_drive__wr_4_p_0(Var_118, Reload_15);
          Var_120 = mercury_drive__vr_0_f_0();
          mercury_drive__rd_4_p_0(Var_120, &HE_16);
          Var_123 = (MR_Integer) 16;
          Var_122 = (HE_16 & Var_123);
          succeeded = (Var_122 != (MR_Integer) 0);
          if (succeeded)
          {
            MR_Integer Var_124 = (MR_Integer) 0;
            MR_Integer Var_125 = (MR_Integer) 4;

            mercury_drive__interrupt_4_p_0(Var_124, Var_125);
          }
          succeeded = (Hw_7 == (MR_Integer) 2);
          if (succeeded)
          {
            MR_Integer Var_127 = (MR_Integer) 0;
            MR_Integer Var_128 = (MR_Integer) 2;
            MR_Integer Var_130;
            MR_Integer Var_131;

            mercury_drive__x32_fire_irq_4_p_0(Var_127, Var_128);
            Var_130 = (MR_Integer) 1;
            Var_131 = (MR_Integer) 2;
            mercury_drive__x32_fire_irq_4_p_0(Var_130, Var_131);
          }
        }
        else
        {
          MR_Integer Var_133 = (MR_Integer) 53;
          MR_Integer Var_134;
          MR_Integer Var_136 = (MR_Integer) 1;

          Var_134 = (MR_Integer) ((MR_Unsigned) HC_14 - (MR_Unsigned) Var_136);
          mercury_drive__wr_4_p_0(Var_133, Var_134);
        }
      }
      else
      {
        MR_Integer Var_137;
        MR_Integer Var_139;
        MR_Integer Var_140;
        MR_Integer Var_141;
        MR_Integer Reload_222;

        Var_139 = mercury_drive__vr_0_f_0();
        Var_140 = (MR_Integer) 10;
        Var_137 = (MR_Integer) ((MR_Unsigned) Var_139 + (MR_Unsigned) Var_140);
        mercury_drive__rd_4_p_0(Var_137, &Reload_222);
        Var_141 = (MR_Integer) 53;
        mercury_drive__wr_4_p_0(Var_141, Reload_222);
      }
      Var_143 = (MR_Integer) 28;
      mercury_drive__rd_4_p_0(Var_143, &Active_17);
      Var_145 = (MR_Integer) 28;
      Var_148 = (MR_Integer) 4;
      Var_146 = (Active_17 | Var_148);
      mercury_drive__wr_4_p_0(Var_145, Var_146);
      succeeded = (Hw_7 == (MR_Integer) 2);
      if (succeeded)
      {
        MR_Integer FBH2_18;
        MR_Integer Var_149;
        MR_Integer Var_151;
        MR_Integer Var_152;
        MR_Integer Var_153;
        MR_Integer Var_154;
        MR_Integer Var_156;
        MR_Integer Var_157;
        MR_Integer Var_158;
        MR_Integer Var_159;
        MR_Integer Var_160;
        MR_Integer Var_162;
        MR_Integer Var_163;
        MR_Integer Var_165;
        MR_Integer Var_166;

        Var_151 = mercury_drive__x32_0_f_0();
        Var_152 = (MR_Integer) 21;
        Var_149 = (MR_Integer) ((MR_Unsigned) Var_151 + (MR_Unsigned) Var_152);
        mercury_drive__rd_4_p_0(Var_149, &FBH2_18);
        Var_156 = mercury_drive__x32_0_f_0();
        Var_157 = (MR_Integer) 21;
        Var_153 = (MR_Integer) ((MR_Unsigned) Var_156 + (MR_Unsigned) Var_157);
        Var_158 = (MR_Integer) 16384;
        Var_154 = (FBH2_18 | Var_158);
        mercury_drive__wr_4_p_0(Var_153, Var_154);
        Var_159 = (MR_Integer) 0;
        Var_160 = (MR_Integer) 11;
        mercury_drive__cpu_budget_4_p_0(Var_159, Var_160);
        Var_162 = (MR_Integer) 0;
        Var_163 = (MR_Integer) 35;
        mercury_drive__sh2_budget_4_p_0(Var_162, Var_163);
        Var_165 = (MR_Integer) 1;
        Var_166 = (MR_Integer) 35;
        mercury_drive__sh2_budget_4_p_0(Var_165, Var_166);
      }
      else
      {
        MR_Integer Var_168 = (MR_Integer) 0;
        MR_Integer Var_169 = (MR_Integer) 11;

        mercury_drive__cpu_budget_4_p_0(Var_168, Var_169);
      }
      Var_171 = (MR_Integer) 28;
      mercury_drive__rd_4_p_0(Var_171, &Blank_19);
      Var_173 = (MR_Integer) 28;
      Var_176 = (MR_Integer) 65531;
      Var_174 = (Blank_19 & Var_176);
      mercury_drive__wr_4_p_0(Var_173, Var_174);
      Var_177 = (MR_Integer) 41;
      mercury_drive__rd_4_p_0(Var_177, &Bus_20);
      Var_179 = (MR_Integer) 42;
      mercury_drive__rd_4_p_0(Var_179, &Run_21);
      succeeded = (Bus_20 == (MR_Integer) 0);
      if (succeeded)
        succeeded = (Run_21 == (MR_Integer) 1);
      if (succeeded)
      {
        MR_Integer Var_205;

        succeeded = (Y_6 == (MR_Integer) 224);
        if (succeeded)
        {
          MR_Integer IFF_22;
          MR_Integer Var_181;
          MR_Integer Var_183;
          MR_Integer Var_184;

          Var_183 = mercury_drive__z_0_f_0();
          Var_184 = (MR_Integer) 12;
          Var_181 = (MR_Integer) ((MR_Unsigned) Var_183 + (MR_Unsigned) Var_184);
          mercury_drive__rd_4_p_0(Var_181, &IFF_22);
          succeeded = (IFF_22 == (MR_Integer) 1);
          if (succeeded)
          {
            MR_Integer ZPC_23;
            MR_Integer Var_185;
            MR_Integer Var_187;
            MR_Integer Var_188;
            MR_Integer Var_190;
            MR_Integer Var_191;
            MR_Integer Var_193;
            MR_Integer Var_194;
            MR_Integer Var_195;
            MR_Integer Var_196;
            MR_Integer Var_198;
            MR_Integer Var_199;
            MR_Integer Var_200;
            MR_Integer Var_201;
            MR_Integer Var_203;
            MR_Integer Var_204;

            Var_187 = mercury_drive__z_0_f_0();
            Var_188 = (MR_Integer) 9;
            Var_185 = (MR_Integer) ((MR_Unsigned) Var_187 + (MR_Unsigned) Var_188);
            mercury_drive__rd_4_p_0(Var_185, &ZPC_23);
            mercury_drive__zpush_3_p_0(ZPC_23);
            Var_193 = mercury_drive__z_0_f_0();
            Var_194 = (MR_Integer) 9;
            Var_190 = (MR_Integer) ((MR_Unsigned) Var_193 + (MR_Unsigned) Var_194);
            Var_191 = (MR_Integer) 56;
            mercury_drive__wr_4_p_0(Var_190, Var_191);
            Var_198 = mercury_drive__z_0_f_0();
            Var_199 = (MR_Integer) 12;
            Var_195 = (MR_Integer) ((MR_Unsigned) Var_198 + (MR_Unsigned) Var_199);
            Var_196 = (MR_Integer) 0;
            mercury_drive__wr_4_p_0(Var_195, Var_196);
            Var_203 = mercury_drive__z_0_f_0();
            Var_204 = (MR_Integer) 11;
            Var_200 = (MR_Integer) ((MR_Unsigned) Var_203 + (MR_Unsigned) Var_204);
            Var_201 = (MR_Integer) 0;
            mercury_drive__wr_4_p_0(Var_200, Var_201);
          }
        }
        Var_205 = (MR_Integer) 30;
        mercury_drive__zbudget_3_p_0(Var_205);
      }
      succeeded = (Hw_7 == (MR_Integer) 1);
      if (succeeded)
        mercury_drive__cd_step_line_3_p_0(Y_6);
      Var_212 = (MR_Integer) 800;
      Var_211 = (MR_Integer) ((MR_Unsigned) K_4 * (MR_Unsigned) Var_212);
      Var_213 = (MR_Integer) 262;
      Var_208 = (Var_211 / Var_213);
      Var_216 = (MR_Integer) 1;
      Var_215 = (MR_Integer) ((MR_Unsigned) K_4 + (MR_Unsigned) Var_216);
      Var_217 = (MR_Integer) 800;
      Var_214 = (MR_Integer) ((MR_Unsigned) Var_215 * (MR_Unsigned) Var_217);
      Var_218 = (MR_Integer) 262;
      Var_209 = (Var_214 / Var_218);
      mercury_drive__samples_4_p_0(Var_208, Var_209);
      Var_221 = (MR_Integer) 1;
      Var_219 = (MR_Integer) ((MR_Unsigned) K_4 + (MR_Unsigned) Var_221);
      // direct tailcall eliminated
      ;
      next_value_of_K_4 = Var_219;
      K_4 = next_value_of_K_4;
      continue;
    }
    break;
  }
}

static void MR_CALL 
mercury_drive__sh2_budget_4_p_0(
  MR_Integer C_5,
  MR_Integer N_6)
{
  {
    MR_bool succeeded;
    MR_Integer P_16;
    MR_Integer Var_27;
    MR_Integer Var_29;
    MR_Integer Var_30 = (MR_Integer) 299392;
    MR_Integer Var_31 = (MR_Integer) 5;

    Var_29 = (MR_Integer) ((MR_Unsigned) Var_30 + (MR_Unsigned) Var_31);
    Var_27 = (MR_Integer) ((MR_Unsigned) Var_29 + (MR_Unsigned) C_5);
{
#define MR_PROC_LABEL mercury_drive__sh2_budget_4_p_0

	MR_Integer I;
	MR_Integer V;
	MR_Word IO0;
	MR_Word IO;

	I = Var_27 ;
	IO0 = (MR_Word)(MR_Integer) 0 ;
		{
V = md_cells[(unsigned) I]; IO = IO0;

		;}
#undef MR_PROC_LABEL
	 P_16  = V;
}
    succeeded = (P_16 == (MR_Integer) 0);
    if (!(succeeded))
    {
      MR_Integer IRL_17;
      MR_Integer Vec_18;
      MR_Integer Base_19;
      MR_Integer SR_20;
      MR_Integer Var_38;
      MR_Integer Var_40;
      MR_Integer Var_90;
      MR_Integer Var_91;
      MR_Integer Var_92;
      MR_Integer Var_32;
      MR_Integer Var_33 = (MR_Integer) 8;
      MR_Integer Var_41;
      MR_Integer Var_42;
      MR_Integer Var_43;
      MR_Integer Var_44;

      Var_32 = (P_16 & Var_33);
      succeeded = (Var_32 != (MR_Integer) 0);
      if (succeeded)
      {
        IRL_17 = (MR_Integer) 12;
        Vec_18 = (MR_Integer) 70;
      }
      else
      {
        MR_Integer Var_34;
        MR_Integer Var_35 = (MR_Integer) 4;

        Var_34 = (P_16 & Var_35);
        succeeded = (Var_34 != (MR_Integer) 0);
        if (succeeded)
        {
          IRL_17 = (MR_Integer) 10;
          Vec_18 = (MR_Integer) 69;
        }
        else
        {
          MR_Integer Var_36;
          MR_Integer Var_37 = (MR_Integer) 2;

          Var_36 = (P_16 & Var_37);
          succeeded = (Var_36 != (MR_Integer) 0);
          if (succeeded)
          {
            IRL_17 = (MR_Integer) 8;
            Vec_18 = (MR_Integer) 68;
          }
          else
          {
            IRL_17 = (MR_Integer) 6;
            Vec_18 = (MR_Integer) 67;
          }
        }
      }
      Var_90 = (MR_Integer) 299264;
      Var_92 = (MR_Integer) 64;
      Var_91 = (MR_Integer) ((MR_Unsigned) C_5 * (MR_Unsigned) Var_92);
      Base_19 = (MR_Integer) ((MR_Unsigned) Var_90 + (MR_Unsigned) Var_91);
      Var_40 = (MR_Integer) 22;
      Var_38 = (MR_Integer) ((MR_Unsigned) Base_19 + (MR_Unsigned) Var_40);
{
#define MR_PROC_LABEL mercury_drive__sh2_budget_4_p_0

	MR_Integer I;
	MR_Integer V;
	MR_Word IO0;
	MR_Word IO;

	I = Var_38 ;
	IO0 = (MR_Word)(MR_Integer) 0 ;
		{
V = md_cells[(unsigned) I]; IO = IO0;

		;}
#undef MR_PROC_LABEL
	 SR_20  = V;
}
      Var_43 = (MR_Integer) 4;
      Var_42 = (SR_20 >> Var_43);
      Var_44 = (MR_Integer) 15;
      Var_41 = (Var_42 & Var_44);
      succeeded = (Var_41 < IRL_17);
      if (succeeded)
      {
        MR_Integer SP0_21;
        MR_Integer PC_22;
        MR_Integer VBR_23;
        MR_Integer SP1_24;
        MR_Integer SP2_25;
        MR_Integer Handler_26;
        MR_Integer Var_45;
        MR_Integer Var_46;
        MR_Integer Var_48 = (MR_Integer) 23;
        MR_Integer Var_49;
        MR_Integer Var_51;
        MR_Integer Var_52;
        MR_Integer Var_54;
        MR_Integer Var_55;
        MR_Integer Var_57;
        MR_Integer Var_58;
        MR_Integer Var_59;
        MR_Integer Var_60;
        MR_Integer Var_61;
        MR_Integer Var_63;
        MR_Integer Var_64;
        MR_Integer Var_65;
        MR_Integer Var_66;
        MR_Integer Var_68;
        MR_Integer Var_70;
        MR_Integer Var_71;
        MR_Integer Var_72;
        MR_Integer Var_74;
        MR_Integer Var_75;
        MR_Integer Var_76;
        MR_Integer Var_77;
        MR_Integer Var_78;
        MR_Integer Var_79;
        MR_Integer Var_80;
        MR_Integer Var_82;
        MR_Integer Var_83;
        MR_Integer Var_84;
        MR_Integer Var_85;
        MR_Integer Var_86;
        MR_Integer Var_88;

        Var_45 = (MR_Integer) ((MR_Unsigned) Base_19 + (MR_Unsigned) Var_48);
        Var_46 = (MR_Integer) 0;
{
#define MR_PROC_LABEL mercury_drive__sh2_budget_4_p_0

	MR_Integer I;
	MR_Integer V;
	MR_Word IO0;
	MR_Word IO;

	I = Var_45 ;
	V = Var_46 ;
	IO0 = (MR_Word)(MR_Integer) 0 ;
		{
md_cells[(unsigned) I] = (unsigned) V; IO = IO0;

		;}
#undef MR_PROC_LABEL
}
        Var_51 = (MR_Integer) 15;
        Var_49 = (MR_Integer) ((MR_Unsigned) Base_19 + (MR_Unsigned) Var_51);
{
#define MR_PROC_LABEL mercury_drive__sh2_budget_4_p_0

	MR_Integer I;
	MR_Integer V;
	MR_Word IO0;
	MR_Word IO;

	I = Var_49 ;
	IO0 = (MR_Word)(MR_Integer) 0 ;
		{
V = md_cells[(unsigned) I]; IO = IO0;

		;}
#undef MR_PROC_LABEL
	 SP0_21  = V;
}
        Var_54 = (MR_Integer) 16;
        Var_52 = (MR_Integer) ((MR_Unsigned) Base_19 + (MR_Unsigned) Var_54);
{
#define MR_PROC_LABEL mercury_drive__sh2_budget_4_p_0

	MR_Integer I;
	MR_Integer V;
	MR_Word IO0;
	MR_Word IO;

	I = Var_52 ;
	IO0 = (MR_Word)(MR_Integer) 0 ;
		{
V = md_cells[(unsigned) I]; IO = IO0;

		;}
#undef MR_PROC_LABEL
	 PC_22  = V;
}
        Var_57 = (MR_Integer) 19;
        Var_55 = (MR_Integer) ((MR_Unsigned) Base_19 + (MR_Unsigned) Var_57);
{
#define MR_PROC_LABEL mercury_drive__sh2_budget_4_p_0

	MR_Integer I;
	MR_Integer V;
	MR_Word IO0;
	MR_Word IO;

	I = Var_55 ;
	IO0 = (MR_Word)(MR_Integer) 0 ;
		{
V = md_cells[(unsigned) I]; IO = IO0;

		;}
#undef MR_PROC_LABEL
	 VBR_23  = V;
}
        Var_59 = (MR_Integer) 4;
        Var_58 = (MR_Integer) ((MR_Unsigned) SP0_21 - (MR_Unsigned) Var_59);
        Var_60 = (MR_Integer) 4294967295;
        SP1_24 = (Var_58 & Var_60);
        Var_61 = (MR_Integer) 4;
        mercury_drive__sh2_write_6_p_0(C_5, SP1_24, Var_61, SR_20);
        Var_64 = (MR_Integer) 4;
        Var_63 = (MR_Integer) ((MR_Unsigned) SP1_24 - (MR_Unsigned) Var_64);
        Var_65 = (MR_Integer) 4294967295;
        SP2_25 = (Var_63 & Var_65);
        Var_66 = (MR_Integer) 4;
        mercury_drive__sh2_write_6_p_0(C_5, SP2_25, Var_66, PC_22);
        Var_70 = (MR_Integer) 15;
        Var_68 = (MR_Integer) ((MR_Unsigned) Base_19 + (MR_Unsigned) Var_70);
{
#define MR_PROC_LABEL mercury_drive__sh2_budget_4_p_0

	MR_Integer I;
	MR_Integer V;
	MR_Word IO0;
	MR_Word IO;

	I = Var_68 ;
	V = SP2_25 ;
	IO0 = (MR_Word)(MR_Integer) 0 ;
		{
md_cells[(unsigned) I] = (unsigned) V; IO = IO0;

		;}
#undef MR_PROC_LABEL
}
        Var_74 = (MR_Integer) 22;
        Var_71 = (MR_Integer) ((MR_Unsigned) Base_19 + (MR_Unsigned) Var_74);
        Var_76 = (MR_Integer) 4294967055;
        Var_75 = (SR_20 & Var_76);
        Var_78 = (MR_Integer) 4;
        Var_77 = (IRL_17 << Var_78);
        Var_72 = (Var_75 | Var_77);
{
#define MR_PROC_LABEL mercury_drive__sh2_budget_4_p_0

	MR_Integer I;
	MR_Integer V;
	MR_Word IO0;
	MR_Word IO;

	I = Var_71 ;
	V = Var_72 ;
	IO0 = (MR_Word)(MR_Integer) 0 ;
		{
md_cells[(unsigned) I] = (unsigned) V; IO = IO0;

		;}
#undef MR_PROC_LABEL
}
        Var_84 = (MR_Integer) 4;
        Var_83 = (MR_Integer) ((MR_Unsigned) Vec_18 * (MR_Unsigned) Var_84);
        Var_82 = (MR_Integer) ((MR_Unsigned) VBR_23 + (MR_Unsigned) Var_83);
        Var_85 = (MR_Integer) 4294967295;
        Var_79 = (Var_82 & Var_85);
        Var_80 = (MR_Integer) 4;
        mercury_drive__sh2_read_6_p_0(C_5, Var_79, Var_80, &Handler_26);
        Var_88 = (MR_Integer) 16;
        Var_86 = (MR_Integer) ((MR_Unsigned) Base_19 + (MR_Unsigned) Var_88);
{
#define MR_PROC_LABEL mercury_drive__sh2_budget_4_p_0

	MR_Integer I;
	MR_Integer V;
	MR_Word IO0;
	MR_Word IO;

	I = Var_86 ;
	V = Handler_26 ;
	IO0 = (MR_Word)(MR_Integer) 0 ;
		{
md_cells[(unsigned) I] = (unsigned) V; IO = IO0;

		;}
#undef MR_PROC_LABEL
}
      }
    }
    mercury_drive__sh2_run_4_p_0(C_5, N_6);
  }
}

static void MR_CALL 
mercury_drive__sh2_run_4_p_0(
  MR_Integer C_5,
  MR_Integer N_6)
{
  while (MR_TRUE)
  {
    MR_bool succeeded;
    MR_Integer Var_15 = (MR_Integer) 0;

    // setup for model_det tailcalls optimized into a loop
    ;
    succeeded = (N_6 > Var_15);
    if (succeeded)
    {
      MR_Integer Base_8;
      MR_Integer Slp_9;
      MR_Integer Bad_10;
      MR_Integer Var_16;
      MR_Integer Var_18;
      MR_Integer Var_19;
      MR_Integer Var_33 = (MR_Integer) 299264;
      MR_Integer Var_34;
      MR_Integer Var_35 = (MR_Integer) 64;

      Var_34 = (MR_Integer) ((MR_Unsigned) C_5 * (MR_Unsigned) Var_35);
      Base_8 = (MR_Integer) ((MR_Unsigned) Var_33 + (MR_Unsigned) Var_34);
      Var_18 = (MR_Integer) 23;
      Var_16 = (MR_Integer) ((MR_Unsigned) Base_8 + (MR_Unsigned) Var_18);
{
#define MR_PROC_LABEL mercury_drive__sh2_run_4_p_0

	MR_Integer I;
	MR_Integer V;
	MR_Word IO0;
	MR_Word IO;

	I = Var_16 ;
	IO0 = (MR_Word)(MR_Integer) 0 ;
		{
V = md_cells[(unsigned) I]; IO = IO0;

		;}
#undef MR_PROC_LABEL
	 Slp_9  = V;
}
      Var_19 = (MR_Integer) 19;
{
#define MR_PROC_LABEL mercury_drive__sh2_run_4_p_0

	MR_Integer I;
	MR_Integer V;
	MR_Word IO0;
	MR_Word IO;

	I = Var_19 ;
	IO0 = (MR_Word)(MR_Integer) 0 ;
		{
V = md_cells[(unsigned) I]; IO = IO0;

		;}
#undef MR_PROC_LABEL
	 Bad_10  = V;
}
      succeeded = (Slp_9 == (MR_Integer) 0);
      if (succeeded)
        succeeded = (Bad_10 == (MR_Integer) 0);
      if (succeeded)
      {
        MR_Integer PC0_11;
        MR_Integer O_12;
        MR_Integer Var_21;
        MR_Integer Var_23 = (MR_Integer) 16;
        MR_Integer Var_24;
        MR_Integer Var_26;
        MR_Integer Var_29;
        MR_Integer Var_31;
        MR_Integer next_value_of_N_6;

        Var_21 = (MR_Integer) ((MR_Unsigned) Base_8 + (MR_Unsigned) Var_23);
{
#define MR_PROC_LABEL mercury_drive__sh2_run_4_p_0

	MR_Integer I;
	MR_Integer V;
	MR_Word IO0;
	MR_Word IO;

	I = Var_21 ;
	IO0 = (MR_Word)(MR_Integer) 0 ;
		{
V = md_cells[(unsigned) I]; IO = IO0;

		;}
#undef MR_PROC_LABEL
	 PC0_11  = V;
}
        Var_26 = (MR_Integer) 25;
        Var_24 = (MR_Integer) ((MR_Unsigned) Base_8 + (MR_Unsigned) Var_26);
{
#define MR_PROC_LABEL mercury_drive__sh2_run_4_p_0

	MR_Integer I;
	MR_Integer V;
	MR_Word IO0;
	MR_Word IO;

	I = Var_24 ;
	V = PC0_11 ;
	IO0 = (MR_Word)(MR_Integer) 0 ;
		{
md_cells[(unsigned) I] = (unsigned) V; IO = IO0;

		;}
#undef MR_PROC_LABEL
}
        mercury_drive__sh2_fetch16_4_p_0(C_5, &O_12);
        mercury_drive__sh2_exec_5_p_0(C_5, O_12, PC0_11);
        Var_31 = (MR_Integer) 1;
        Var_29 = (MR_Integer) ((MR_Unsigned) N_6 - (MR_Unsigned) Var_31);
        // direct tailcall eliminated
        ;
        next_value_of_N_6 = Var_29;
        N_6 = next_value_of_N_6;
        continue;
      }
    }
    break;
  }
}

static void MR_CALL 
mercury_drive__sh2_slot_3_p_0(
  MR_Integer C_4)
{
  {
    MR_Integer Base_6;
    MR_Integer PC0_7;
    MR_Integer O_8;
    MR_Integer Var_11;
    MR_Integer Var_13;
    MR_Integer Var_14;
    MR_Integer Var_16;
    MR_Integer Var_20 = (MR_Integer) 299264;
    MR_Integer Var_21;
    MR_Integer Var_22 = (MR_Integer) 64;

    Var_21 = (MR_Integer) ((MR_Unsigned) C_4 * (MR_Unsigned) Var_22);
    Base_6 = (MR_Integer) ((MR_Unsigned) Var_20 + (MR_Unsigned) Var_21);
    Var_13 = (MR_Integer) 16;
    Var_11 = (MR_Integer) ((MR_Unsigned) Base_6 + (MR_Unsigned) Var_13);
{
#define MR_PROC_LABEL mercury_drive__sh2_slot_3_p_0

	MR_Integer I;
	MR_Integer V;
	MR_Word IO0;
	MR_Word IO;

	I = Var_11 ;
	IO0 = (MR_Word)(MR_Integer) 0 ;
		{
V = md_cells[(unsigned) I]; IO = IO0;

		;}
#undef MR_PROC_LABEL
	 PC0_7  = V;
}
    Var_16 = (MR_Integer) 25;
    Var_14 = (MR_Integer) ((MR_Unsigned) Base_6 + (MR_Unsigned) Var_16);
{
#define MR_PROC_LABEL mercury_drive__sh2_slot_3_p_0

	MR_Integer I;
	MR_Integer V;
	MR_Word IO0;
	MR_Word IO;

	I = Var_14 ;
	V = PC0_7 ;
	IO0 = (MR_Word)(MR_Integer) 0 ;
		{
md_cells[(unsigned) I] = (unsigned) V; IO = IO0;

		;}
#undef MR_PROC_LABEL
}
    mercury_drive__sh2_fetch16_4_p_0(C_4, &O_8);
    mercury_drive__sh2_exec_5_p_0(C_4, O_8, PC0_7);
  }
}

static void MR_CALL 
mercury_drive__sh2_exec_5_p_0(
  MR_Integer C_6,
  MR_Integer O_7,
  MR_Integer PC0_8)
{
  {
    MR_bool succeeded;
    MR_Integer Base_10;
    MR_Integer G_11;
    MR_Integer N_12;
    MR_Integer M_13;
    MR_Integer K_14;
    MR_Integer Var_22;
    MR_Integer Var_23;
    MR_Integer Var_24;
    MR_Integer Var_25;
    MR_Integer Var_26;
    MR_Integer Var_27;
    MR_Integer Var_28;
    MR_Integer Var_29;

    Base_10 = mercury_drive__sh_1_f_0(C_6);
    Var_22 = (MR_Integer) 12;
    G_11 = (O_7 >> Var_22);
    Var_24 = (MR_Integer) 8;
    Var_23 = (O_7 >> Var_24);
    Var_25 = (MR_Integer) 15;
    N_12 = (Var_23 & Var_25);
    Var_27 = (MR_Integer) 4;
    Var_26 = (O_7 >> Var_27);
    Var_28 = (MR_Integer) 15;
    M_13 = (Var_26 & Var_28);
    Var_29 = (MR_Integer) 15;
    K_14 = (O_7 & Var_29);
    succeeded = (G_11 == (MR_Integer) 14);
    if (succeeded)
    {
      MR_Integer Var_30 = (MR_Integer) ((MR_Unsigned) Base_10 + (MR_Unsigned) N_12);
      MR_Integer Var_31;
      MR_Integer Var_33;
      MR_Integer Var_34 = (MR_Integer) 1;
      MR_Integer Var_35;

      Var_33 = mercury_drive__signed_2_f_0(O_7, Var_34);
      Var_35 = (MR_Integer) 4294967295;
      Var_31 = (Var_33 & Var_35);
      mercury_drive__wr_4_p_0(Var_30, Var_31);
    }
    else
    {
      succeeded = (G_11 == (MR_Integer) 7);
      if (succeeded)
      {
        MR_Integer V_15;
        MR_Integer Var_36 = (MR_Integer) ((MR_Unsigned) Base_10 + (MR_Unsigned) N_12);
        MR_Integer Var_38;
        MR_Integer Var_39;
        MR_Integer Var_41;
        MR_Integer Var_42;
        MR_Integer Var_43;
        MR_Integer Var_44;

        mercury_drive__rd_4_p_0(Var_36, &V_15);
        Var_38 = (MR_Integer) ((MR_Unsigned) Base_10 + (MR_Unsigned) N_12);
        Var_43 = (MR_Integer) 1;
        Var_42 = mercury_drive__signed_2_f_0(O_7, Var_43);
        Var_41 = (MR_Integer) ((MR_Unsigned) V_15 + (MR_Unsigned) Var_42);
        Var_44 = (MR_Integer) 4294967295;
        Var_39 = (Var_41 & Var_44);
        mercury_drive__wr_4_p_0(Var_38, Var_39);
      }
      else
      {
        succeeded = (G_11 == (MR_Integer) 13);
        if (succeeded)
        {
          MR_Integer Addr_16;
          MR_Integer Var_45;
          MR_Integer Var_46;
          MR_Integer Var_47;
          MR_Integer Var_48 = (MR_Integer) 4294967292;
          MR_Integer Var_49;
          MR_Integer Var_50;
          MR_Integer Var_51;
          MR_Integer Var_52;
          MR_Integer Var_53;
          MR_Integer Var_54;
          MR_Integer Var_55;
          MR_Integer Var_57;
          MR_Integer V_134;

          Var_47 = (PC0_8 & Var_48);
          Var_49 = (MR_Integer) 4;
          Var_46 = (MR_Integer) ((MR_Unsigned) Var_47 + (MR_Unsigned) Var_49);
          Var_52 = (MR_Integer) 255;
          Var_51 = (O_7 & Var_52);
          Var_53 = (MR_Integer) 2;
          Var_50 = (Var_51 << Var_53);
          Var_45 = (MR_Integer) ((MR_Unsigned) Var_46 + (MR_Unsigned) Var_50);
          Var_54 = (MR_Integer) 4294967295;
          Addr_16 = (Var_45 & Var_54);
          Var_55 = (MR_Integer) 4;
          mercury_drive__sh2_read_6_p_0(C_6, Addr_16, Var_55, &V_134);
          Var_57 = (MR_Integer) ((MR_Unsigned) Base_10 + (MR_Unsigned) N_12);
          mercury_drive__wr_4_p_0(Var_57, V_134);
        }
        else
        {
          succeeded = (G_11 == (MR_Integer) 9);
          if (succeeded)
          {
            MR_Integer Var_59;
            MR_Integer Var_60;
            MR_Integer Var_61 = (MR_Integer) 4;
            MR_Integer Var_62;
            MR_Integer Var_63;
            MR_Integer Var_64;
            MR_Integer Var_65;
            MR_Integer Var_66;
            MR_Integer Var_67;
            MR_Integer Var_69;
            MR_Integer Var_70;
            MR_Integer Var_72;
            MR_Integer Var_73;
            MR_Integer Var_74;
            MR_Integer V_135;
            MR_Integer Addr_136;

            Var_60 = (MR_Integer) ((MR_Unsigned) PC0_8 + (MR_Unsigned) Var_61);
            Var_64 = (MR_Integer) 255;
            Var_63 = (O_7 & Var_64);
            Var_65 = (MR_Integer) 1;
            Var_62 = (Var_63 << Var_65);
            Var_59 = (MR_Integer) ((MR_Unsigned) Var_60 + (MR_Unsigned) Var_62);
            Var_66 = (MR_Integer) 4294967295;
            Addr_136 = (Var_59 & Var_66);
            Var_67 = (MR_Integer) 2;
            mercury_drive__sh2_read_6_p_0(C_6, Addr_136, Var_67, &V_135);
            Var_69 = (MR_Integer) ((MR_Unsigned) Base_10 + (MR_Unsigned) N_12);
            Var_73 = (MR_Integer) 2;
            Var_72 = mercury_drive__signed_2_f_0(V_135, Var_73);
            Var_74 = (MR_Integer) 4294967295;
            Var_70 = (Var_72 & Var_74);
            mercury_drive__wr_4_p_0(Var_69, Var_70);
          }
          else
          {
            succeeded = (G_11 == (MR_Integer) 1);
            if (succeeded)
            {
              MR_Integer VM_17;
              MR_Integer VN_18;
              MR_Integer Var_75 = (MR_Integer) ((MR_Unsigned) Base_10 + (MR_Unsigned) M_13);
              MR_Integer Var_77;
              MR_Integer Var_79;
              MR_Integer Var_80;
              MR_Integer Var_82;
              MR_Integer Var_83;
              MR_Integer Var_84;
              MR_Integer Var_85;

              mercury_drive__rd_4_p_0(Var_75, &VM_17);
              Var_77 = (MR_Integer) ((MR_Unsigned) Base_10 + (MR_Unsigned) N_12);
              mercury_drive__rd_4_p_0(Var_77, &VN_18);
              Var_84 = (MR_Integer) 2;
              Var_83 = (K_14 << Var_84);
              Var_82 = (MR_Integer) ((MR_Unsigned) VN_18 + (MR_Unsigned) Var_83);
              Var_85 = (MR_Integer) 4294967295;
              Var_79 = (Var_82 & Var_85);
              Var_80 = (MR_Integer) 4;
              mercury_drive__sh2_write_6_p_0(C_6, Var_79, Var_80, VM_17);
            }
            else
            {
              succeeded = (G_11 == (MR_Integer) 5);
              if (succeeded)
              {
                MR_Integer Var_86 = (MR_Integer) ((MR_Unsigned) Base_10 + (MR_Unsigned) M_13);
                MR_Integer Var_88;
                MR_Integer Var_89;
                MR_Integer Var_91;
                MR_Integer Var_92;
                MR_Integer Var_93;
                MR_Integer Var_94;
                MR_Integer Var_95;
                MR_Integer V_137;
                MR_Integer VM_138;

                mercury_drive__rd_4_p_0(Var_86, &VM_138);
                Var_93 = (MR_Integer) 2;
                Var_92 = (K_14 << Var_93);
                Var_91 = (MR_Integer) ((MR_Unsigned) VM_138 + (MR_Unsigned) Var_92);
                Var_94 = (MR_Integer) 4294967295;
                Var_88 = (Var_91 & Var_94);
                Var_89 = (MR_Integer) 4;
                mercury_drive__sh2_read_6_p_0(C_6, Var_88, Var_89, &V_137);
                Var_95 = (MR_Integer) ((MR_Unsigned) Base_10 + (MR_Unsigned) N_12);
                mercury_drive__wr_4_p_0(Var_95, V_137);
              }
              else
              {
                succeeded = (G_11 == (MR_Integer) 10);
                if (succeeded)
                {
                  MR_Integer Target_19;
                  MR_Integer Var_97;
                  MR_Integer Var_98;
                  MR_Integer Var_99 = (MR_Integer) 4;
                  MR_Integer Var_100;
                  MR_Integer Var_101;
                  MR_Integer Var_102;
                  MR_Integer Var_103;
                  MR_Integer Var_105;
                  MR_Integer Var_107;

                  Var_98 = (MR_Integer) ((MR_Unsigned) PC0_8 + (MR_Unsigned) Var_99);
                  Var_101 = mercury_drive__signed12_1_f_0(O_7);
                  Var_102 = (MR_Integer) 1;
                  Var_100 = (Var_101 << Var_102);
                  Var_97 = (MR_Integer) ((MR_Unsigned) Var_98 + (MR_Unsigned) Var_100);
                  Var_103 = (MR_Integer) 4294967295;
                  Target_19 = (Var_97 & Var_103);
                  mercury_drive__sh2_slot_3_p_0(C_6);
                  Var_107 = (MR_Integer) 16;
                  Var_105 = (MR_Integer) ((MR_Unsigned) Base_10 + (MR_Unsigned) Var_107);
                  mercury_drive__wr_4_p_0(Var_105, Target_19);
                }
                else
                {
                  succeeded = (G_11 == (MR_Integer) 11);
                  if (succeeded)
                  {
                    MR_Integer Var_108;
                    MR_Integer Var_109;
                    MR_Integer Var_111 = (MR_Integer) 17;
                    MR_Integer Var_112;
                    MR_Integer Var_113;
                    MR_Integer Var_114;
                    MR_Integer Var_115;
                    MR_Integer Var_116;
                    MR_Integer Var_117;
                    MR_Integer Var_118;
                    MR_Integer Var_119;
                    MR_Integer Var_120;
                    MR_Integer Var_121;
                    MR_Integer Var_123;
                    MR_Integer Var_125;
                    MR_Integer Target_139;

                    Var_108 = (MR_Integer) ((MR_Unsigned) Base_10 + (MR_Unsigned) Var_111);
                    Var_113 = (MR_Integer) 4;
                    Var_112 = (MR_Integer) ((MR_Unsigned) PC0_8 + (MR_Unsigned) Var_113);
                    Var_114 = (MR_Integer) 4294967295;
                    Var_109 = (Var_112 & Var_114);
                    mercury_drive__wr_4_p_0(Var_108, Var_109);
                    Var_117 = (MR_Integer) 4;
                    Var_116 = (MR_Integer) ((MR_Unsigned) PC0_8 + (MR_Unsigned) Var_117);
                    Var_119 = mercury_drive__signed12_1_f_0(O_7);
                    Var_120 = (MR_Integer) 1;
                    Var_118 = (Var_119 << Var_120);
                    Var_115 = (MR_Integer) ((MR_Unsigned) Var_116 + (MR_Unsigned) Var_118);
                    Var_121 = (MR_Integer) 4294967295;
                    Target_139 = (Var_115 & Var_121);
                    mercury_drive__sh2_slot_3_p_0(C_6);
                    Var_125 = (MR_Integer) 16;
                    Var_123 = (MR_Integer) ((MR_Unsigned) Base_10 + (MR_Unsigned) Var_125);
                    mercury_drive__wr_4_p_0(Var_123, Target_139);
                  }
                  else
                  {
                    succeeded = (G_11 == (MR_Integer) 2);
                    if (succeeded)
                      mercury_drive__sh2_exec_2_7_p_0(C_6, O_7, N_12, M_13, K_14);
                    else
                    {
                      succeeded = (G_11 == (MR_Integer) 3);
                      if (succeeded)
                        mercury_drive__sh2_exec_3_7_p_0(C_6, O_7, N_12, M_13, K_14);
                      else
                      {
                        succeeded = (G_11 == (MR_Integer) 4);
                        if (succeeded)
                          mercury_drive__sh2_exec_4_7_p_0(C_6, O_7, PC0_8, N_12, M_13);
                        else
                        {
                          succeeded = (G_11 == (MR_Integer) 6);
                          if (succeeded)
                            mercury_drive__sh2_exec_6_6_p_0(C_6, N_12, M_13, K_14);
                          else
                          {
                            succeeded = (G_11 == (MR_Integer) 8);
                            if (succeeded)
                              mercury_drive__sh2_exec_8_6_p_0(C_6, O_7, PC0_8, N_12);
                            else
                            {
                              succeeded = (G_11 == (MR_Integer) 12);
                              if (succeeded)
                                mercury_drive__sh2_exec_c_6_p_0(C_6, O_7, PC0_8, N_12);
                              else
                              {
                                succeeded = (G_11 == (MR_Integer) 0);
                                if (succeeded)
                                  mercury_drive__sh2_exec_0_8_p_0(C_6, O_7, PC0_8, N_12, M_13, K_14);
                                else
                                  mercury_drive__sh2_fault_4_p_0(C_6, O_7);
                              }
                            }
                          }
                        }
                      }
                    }
                  }
                }
              }
            }
          }
        }
      }
    }
  }
}

static void MR_CALL 
mercury_drive__sh2_exec_8_6_p_0(
  MR_Integer C_7,
  MR_Integer O_8,
  MR_Integer PC0_9,
  MR_Integer N_10)
{
  {
    MR_bool succeeded;
    MR_Integer Base_12;

    Base_12 = mercury_drive__sh_1_f_0(C_7);
    switch (N_10) {
      default:
        succeeded = MR_FALSE;
        break;
      case (MR_Integer) 0:
        succeeded = MR_TRUE;
        break;
      case (MR_Integer) 1:
        succeeded = MR_TRUE;
        break;
    }
    if (succeeded)
    {
      MR_Integer S_13;
      MR_Integer Rm_14;
      MR_Integer D_15;
      MR_Integer RM_16;
      MR_Integer R0_17;
      MR_Integer Var_25;
      MR_Integer Var_26;
      MR_Integer Var_27;
      MR_Integer Var_28;
      MR_Integer Var_29;
      MR_Integer Var_30;
      MR_Integer Var_32;
      MR_Integer Var_34;
      MR_Integer Var_35;
      MR_Integer Var_37;
      MR_Integer Var_38;

      succeeded = (N_10 == (MR_Integer) 0);
      if (succeeded)
        S_13 = (MR_Integer) 1;
      else
        S_13 = (MR_Integer) 2;
      Var_26 = (MR_Integer) 4;
      Var_25 = (O_8 >> Var_26);
      Var_27 = (MR_Integer) 15;
      Rm_14 = (Var_25 & Var_27);
      Var_29 = (MR_Integer) 15;
      Var_28 = (O_8 & Var_29);
      D_15 = (MR_Integer) ((MR_Unsigned) Var_28 * (MR_Unsigned) S_13);
      Var_30 = (MR_Integer) ((MR_Unsigned) Base_12 + (MR_Unsigned) Rm_14);
      mercury_drive__rd_4_p_0(Var_30, &RM_16);
      Var_34 = (MR_Integer) 0;
      Var_32 = (MR_Integer) ((MR_Unsigned) Base_12 + (MR_Unsigned) Var_34);
      mercury_drive__rd_4_p_0(Var_32, &R0_17);
      Var_37 = (MR_Integer) ((MR_Unsigned) RM_16 + (MR_Unsigned) D_15);
      Var_38 = (MR_Integer) 4294967295;
      Var_35 = (Var_37 & Var_38);
      mercury_drive__sh2_write_6_p_0(C_7, Var_35, S_13, R0_17);
    }
    else
    {
      switch (N_10) {
        default:
          succeeded = MR_FALSE;
          break;
        case (MR_Integer) 4:
          succeeded = MR_TRUE;
          break;
        case (MR_Integer) 5:
          succeeded = MR_TRUE;
          break;
      }
      if (succeeded)
      {
        MR_Integer V_18;
        MR_Integer Var_39;
        MR_Integer Var_40;
        MR_Integer Var_41;
        MR_Integer Var_42;
        MR_Integer Var_43;
        MR_Integer Var_44;
        MR_Integer Var_46;
        MR_Integer Var_48;
        MR_Integer Var_49;
        MR_Integer Var_50;
        MR_Integer Var_51;
        MR_Integer Var_53;
        MR_Integer Var_54;
        MR_Integer Var_55;
        MR_Integer S_105;
        MR_Integer Rm_106;
        MR_Integer D_107;
        MR_Integer RM_108;

        succeeded = (N_10 == (MR_Integer) 4);
        if (succeeded)
          S_105 = (MR_Integer) 1;
        else
          S_105 = (MR_Integer) 2;
        Var_40 = (MR_Integer) 4;
        Var_39 = (O_8 >> Var_40);
        Var_41 = (MR_Integer) 15;
        Rm_106 = (Var_39 & Var_41);
        Var_43 = (MR_Integer) 15;
        Var_42 = (O_8 & Var_43);
        D_107 = (MR_Integer) ((MR_Unsigned) Var_42 * (MR_Unsigned) S_105);
        Var_44 = (MR_Integer) ((MR_Unsigned) Base_12 + (MR_Unsigned) Rm_106);
        mercury_drive__rd_4_p_0(Var_44, &RM_108);
        Var_48 = (MR_Integer) ((MR_Unsigned) RM_108 + (MR_Unsigned) D_107);
        Var_49 = (MR_Integer) 4294967295;
        Var_46 = (Var_48 & Var_49);
        mercury_drive__sh2_read_6_p_0(C_7, Var_46, S_105, &V_18);
        Var_53 = (MR_Integer) 0;
        Var_50 = (MR_Integer) ((MR_Unsigned) Base_12 + (MR_Unsigned) Var_53);
        Var_54 = mercury_drive__signed_2_f_0(V_18, S_105);
        Var_55 = (MR_Integer) 4294967295;
        Var_51 = (Var_54 & Var_55);
        mercury_drive__wr_4_p_0(Var_50, Var_51);
      }
      else
      {
        succeeded = (N_10 == (MR_Integer) 8);
        if (succeeded)
        {
          MR_Integer SR_19;
          MR_Integer T_20;
          MR_Integer Var_56;
          MR_Integer Var_58 = (MR_Integer) 0;
          MR_Integer Var_59;
          MR_Integer Var_61;
          MR_Integer Var_65;
          MR_Integer Var_66;
          MR_Integer Var_68;
          MR_Integer Var_69;
          MR_Integer Var_70;
          MR_Integer Var_71;
          MR_Integer R0_109;
          MR_Integer Var_62;
          MR_Integer Var_63;
          MR_Integer Var_64;
          MR_Integer Var_123;

          Var_56 = (MR_Integer) ((MR_Unsigned) Base_12 + (MR_Unsigned) Var_58);
          mercury_drive__rd_4_p_0(Var_56, &R0_109);
          Var_61 = (MR_Integer) 22;
          Var_59 = (MR_Integer) ((MR_Unsigned) Base_12 + (MR_Unsigned) Var_61);
          mercury_drive__rd_4_p_0(Var_59, &SR_19);
          Var_63 = (MR_Integer) 4;
          Var_62 = mercury_drive__signed_2_f_0(R0_109, Var_63);
          Var_64 = (MR_Integer) 1;
          Var_123 = mercury_drive__signed_2_f_0(O_8, Var_64);
          succeeded = (Var_62 == Var_123);
          if (succeeded)
            T_20 = (MR_Integer) 1;
          else
            T_20 = (MR_Integer) 0;
          Var_68 = (MR_Integer) 22;
          Var_65 = (MR_Integer) ((MR_Unsigned) Base_12 + (MR_Unsigned) Var_68);
          Var_71 = (MR_Integer) 1;
          Var_70 = ~(Var_71);
          Var_69 = (SR_19 & Var_70);
          Var_66 = (Var_69 | T_20);
          mercury_drive__wr_4_p_0(Var_65, Var_66);
        }
        else
        {
          switch (N_10) {
            default:
              succeeded = MR_FALSE;
              break;
            case (MR_Integer) 9:
              succeeded = MR_TRUE;
              break;
            case (MR_Integer) 11:
              succeeded = MR_TRUE;
              break;
          }
          if (succeeded)
          {
            MR_Integer Want_21;
            MR_Integer Var_72;
            MR_Integer Var_74 = (MR_Integer) 22;
            MR_Integer SR_110;
            MR_Integer Var_75;
            MR_Integer Var_125;

            Var_72 = (MR_Integer) ((MR_Unsigned) Base_12 + (MR_Unsigned) Var_74);
            mercury_drive__rd_4_p_0(Var_72, &SR_110);
            succeeded = (N_10 == (MR_Integer) 9);
            if (succeeded)
              Want_21 = (MR_Integer) 1;
            else
              Want_21 = (MR_Integer) 0;
            Var_75 = (MR_Integer) 1;
            Var_125 = (SR_110 & Var_75);
            succeeded = (Want_21 == Var_125);
            if (succeeded)
            {
              MR_Integer Var_76;
              MR_Integer Var_77;
              MR_Integer Var_79 = (MR_Integer) 16;
              MR_Integer Var_80;
              MR_Integer Var_81;
              MR_Integer Var_82;
              MR_Integer Var_83;
              MR_Integer Var_84;
              MR_Integer Var_85;
              MR_Integer Var_86;
              MR_Integer Var_87;

              Var_76 = (MR_Integer) ((MR_Unsigned) Base_12 + (MR_Unsigned) Var_79);
              Var_82 = (MR_Integer) 4;
              Var_81 = (MR_Integer) ((MR_Unsigned) PC0_9 + (MR_Unsigned) Var_82);
              Var_85 = (MR_Integer) 1;
              Var_84 = mercury_drive__signed_2_f_0(O_8, Var_85);
              Var_86 = (MR_Integer) 1;
              Var_83 = (Var_84 << Var_86);
              Var_80 = (MR_Integer) ((MR_Unsigned) Var_81 + (MR_Unsigned) Var_83);
              Var_87 = (MR_Integer) 4294967295;
              Var_77 = (Var_80 & Var_87);
              mercury_drive__wr_4_p_0(Var_76, Var_77);
            }
          }
          else
          {
            switch (N_10) {
              default:
                succeeded = MR_FALSE;
                break;
              case (MR_Integer) 13:
                succeeded = MR_TRUE;
                break;
              case (MR_Integer) 15:
                succeeded = MR_TRUE;
                break;
            }
            if (succeeded)
            {
              MR_Integer Var_88;
              MR_Integer Var_90 = (MR_Integer) 22;
              MR_Integer SR_111;
              MR_Integer Want_112;
              MR_Integer Var_91;
              MR_Integer Var_127;

              Var_88 = (MR_Integer) ((MR_Unsigned) Base_12 + (MR_Unsigned) Var_90);
              mercury_drive__rd_4_p_0(Var_88, &SR_111);
              succeeded = (N_10 == (MR_Integer) 13);
              if (succeeded)
                Want_112 = (MR_Integer) 1;
              else
                Want_112 = (MR_Integer) 0;
              Var_91 = (MR_Integer) 1;
              Var_127 = (SR_111 & Var_91);
              succeeded = (Want_112 == Var_127);
              if (succeeded)
              {
                MR_Integer Target_22;
                MR_Integer Var_92;
                MR_Integer Var_93;
                MR_Integer Var_94 = (MR_Integer) 4;
                MR_Integer Var_95;
                MR_Integer Var_96;
                MR_Integer Var_97;
                MR_Integer Var_98;
                MR_Integer Var_99;
                MR_Integer Var_101;
                MR_Integer Var_103;

                Var_93 = (MR_Integer) ((MR_Unsigned) PC0_9 + (MR_Unsigned) Var_94);
                Var_97 = (MR_Integer) 1;
                Var_96 = mercury_drive__signed_2_f_0(O_8, Var_97);
                Var_98 = (MR_Integer) 1;
                Var_95 = (Var_96 << Var_98);
                Var_92 = (MR_Integer) ((MR_Unsigned) Var_93 + (MR_Unsigned) Var_95);
                Var_99 = (MR_Integer) 4294967295;
                Target_22 = (Var_92 & Var_99);
                mercury_drive__sh2_slot_3_p_0(C_7);
                Var_103 = (MR_Integer) 16;
                Var_101 = (MR_Integer) ((MR_Unsigned) Base_12 + (MR_Unsigned) Var_103);
                mercury_drive__wr_4_p_0(Var_101, Target_22);
              }
            }
            else
              mercury_drive__sh2_fault_4_p_0(C_7, O_8);
          }
        }
      }
    }
  }
}

static void MR_CALL 
mercury_drive__sh2_exec_4_7_p_0(
  MR_Integer C_8,
  MR_Integer O_9,
  MR_Integer PC0_10,
  MR_Integer N_11,
  MR_Integer M_12)
{
  {
    MR_bool succeeded;
    MR_Integer Base_14;
    MR_Integer Lo8_15;
    MR_Integer Var_32;

    Base_14 = mercury_drive__sh_1_f_0(C_8);
    Var_32 = (MR_Integer) 255;
    Lo8_15 = (O_9 & Var_32);
    succeeded = (Lo8_15 == (MR_Integer) 11);
    if (succeeded)
    {
      MR_Integer Target_16;
      MR_Integer Var_33 = (MR_Integer) ((MR_Unsigned) Base_14 + (MR_Unsigned) N_11);
      MR_Integer Var_35;
      MR_Integer Var_36;
      MR_Integer Var_38;
      MR_Integer Var_39;
      MR_Integer Var_40;
      MR_Integer Var_41;
      MR_Integer Var_43;
      MR_Integer Var_45;

      mercury_drive__rd_4_p_0(Var_33, &Target_16);
      Var_38 = (MR_Integer) 17;
      Var_35 = (MR_Integer) ((MR_Unsigned) Base_14 + (MR_Unsigned) Var_38);
      Var_40 = (MR_Integer) 4;
      Var_39 = (MR_Integer) ((MR_Unsigned) PC0_10 + (MR_Unsigned) Var_40);
      Var_41 = (MR_Integer) 4294967295;
      Var_36 = (Var_39 & Var_41);
      mercury_drive__wr_4_p_0(Var_35, Var_36);
      mercury_drive__sh2_slot_3_p_0(C_8);
      Var_45 = (MR_Integer) 16;
      Var_43 = (MR_Integer) ((MR_Unsigned) Base_14 + (MR_Unsigned) Var_45);
      mercury_drive__wr_4_p_0(Var_43, Target_16);
    }
    else
    {
      succeeded = (Lo8_15 == (MR_Integer) 43);
      if (succeeded)
      {
        MR_Integer Var_46 = (MR_Integer) ((MR_Unsigned) Base_14 + (MR_Unsigned) N_11);
        MR_Integer Var_49;
        MR_Integer Var_51;
        MR_Integer Target_441;

        mercury_drive__rd_4_p_0(Var_46, &Target_441);
        mercury_drive__sh2_slot_3_p_0(C_8);
        Var_51 = (MR_Integer) 16;
        Var_49 = (MR_Integer) ((MR_Unsigned) Base_14 + (MR_Unsigned) Var_51);
        mercury_drive__wr_4_p_0(Var_49, Target_441);
      }
      else
      {
        succeeded = (Lo8_15 == (MR_Integer) 16);
        if (succeeded)
        {
          MR_Integer RN_17;
          MR_Integer V_18;
          MR_Integer SR_19;
          MR_Integer Var_52 = (MR_Integer) ((MR_Unsigned) Base_14 + (MR_Unsigned) N_11);
          MR_Integer Var_54;
          MR_Integer Var_55;
          MR_Integer Var_56;
          MR_Integer Var_57;
          MR_Integer Var_59;
          MR_Integer Var_61;
          MR_Integer Var_62;
          MR_Integer Var_63;
          MR_Integer Var_65;
          MR_Integer Var_66;
          MR_Integer Var_67;
          MR_Integer Var_68;
          MR_Integer Var_69;

          mercury_drive__rd_4_p_0(Var_52, &RN_17);
          Var_55 = (MR_Integer) 1;
          Var_54 = (MR_Integer) ((MR_Unsigned) RN_17 - (MR_Unsigned) Var_55);
          Var_56 = (MR_Integer) 4294967295;
          V_18 = (Var_54 & Var_56);
          Var_57 = (MR_Integer) ((MR_Unsigned) Base_14 + (MR_Unsigned) N_11);
          mercury_drive__wr_4_p_0(Var_57, V_18);
          Var_61 = (MR_Integer) 22;
          Var_59 = (MR_Integer) ((MR_Unsigned) Base_14 + (MR_Unsigned) Var_61);
          mercury_drive__rd_4_p_0(Var_59, &SR_19);
          Var_65 = (MR_Integer) 22;
          Var_62 = (MR_Integer) ((MR_Unsigned) Base_14 + (MR_Unsigned) Var_65);
          Var_68 = (MR_Integer) 1;
          Var_67 = ~(Var_68);
          Var_66 = (SR_19 & Var_67);
          succeeded = (V_18 == (MR_Integer) 0);
          if (succeeded)
            Var_69 = (MR_Integer) 1;
          else
            Var_69 = (MR_Integer) 0;
          Var_63 = (Var_66 | Var_69);
          mercury_drive__wr_4_p_0(Var_62, Var_63);
        }
        else
        {
          succeeded = (Lo8_15 == (MR_Integer) 17);
          if (succeeded)
          {
            MR_Integer Var_70 = (MR_Integer) ((MR_Unsigned) Base_14 + (MR_Unsigned) N_11);
            MR_Integer Var_72;
            MR_Integer Var_74;
            MR_Integer Var_75;
            MR_Integer Var_76;
            MR_Integer Var_78;
            MR_Integer Var_79;
            MR_Integer Var_80;
            MR_Integer Var_81;
            MR_Integer Var_82;
            MR_Integer RN_442;
            MR_Integer SR_443;
            MR_Integer Var_83;
            MR_Integer Var_84;
            MR_Integer Var_85;

            mercury_drive__rd_4_p_0(Var_70, &RN_442);
            Var_74 = (MR_Integer) 22;
            Var_72 = (MR_Integer) ((MR_Unsigned) Base_14 + (MR_Unsigned) Var_74);
            mercury_drive__rd_4_p_0(Var_72, &SR_443);
            Var_78 = (MR_Integer) 22;
            Var_75 = (MR_Integer) ((MR_Unsigned) Base_14 + (MR_Unsigned) Var_78);
            Var_81 = (MR_Integer) 1;
            Var_80 = ~(Var_81);
            Var_79 = (SR_443 & Var_80);
            Var_85 = (MR_Integer) 4;
            Var_83 = mercury_drive__signed_2_f_0(RN_442, Var_85);
            Var_84 = (MR_Integer) 0;
            succeeded = (Var_83 >= Var_84);
            if (succeeded)
              Var_82 = (MR_Integer) 1;
            else
              Var_82 = (MR_Integer) 0;
            Var_76 = (Var_79 | Var_82);
            mercury_drive__wr_4_p_0(Var_75, Var_76);
          }
          else
          {
            succeeded = (Lo8_15 == (MR_Integer) 21);
            if (succeeded)
            {
              MR_Integer Var_86 = (MR_Integer) ((MR_Unsigned) Base_14 + (MR_Unsigned) N_11);
              MR_Integer Var_88;
              MR_Integer Var_90;
              MR_Integer Var_91;
              MR_Integer Var_92;
              MR_Integer Var_94;
              MR_Integer Var_95;
              MR_Integer Var_96;
              MR_Integer Var_97;
              MR_Integer Var_98;
              MR_Integer RN_444;
              MR_Integer SR_445;
              MR_Integer Var_99;
              MR_Integer Var_100;
              MR_Integer Var_101;

              mercury_drive__rd_4_p_0(Var_86, &RN_444);
              Var_90 = (MR_Integer) 22;
              Var_88 = (MR_Integer) ((MR_Unsigned) Base_14 + (MR_Unsigned) Var_90);
              mercury_drive__rd_4_p_0(Var_88, &SR_445);
              Var_94 = (MR_Integer) 22;
              Var_91 = (MR_Integer) ((MR_Unsigned) Base_14 + (MR_Unsigned) Var_94);
              Var_97 = (MR_Integer) 1;
              Var_96 = ~(Var_97);
              Var_95 = (SR_445 & Var_96);
              Var_101 = (MR_Integer) 4;
              Var_99 = mercury_drive__signed_2_f_0(RN_444, Var_101);
              Var_100 = (MR_Integer) 0;
              succeeded = (Var_99 > Var_100);
              if (succeeded)
                Var_98 = (MR_Integer) 1;
              else
                Var_98 = (MR_Integer) 0;
              Var_92 = (Var_95 | Var_98);
              mercury_drive__wr_4_p_0(Var_91, Var_92);
            }
            else
            {
              succeeded = (Lo8_15 == (MR_Integer) 27);
              if (succeeded)
              {
                MR_Integer Addr_20;
                MR_Integer B_21;
                MR_Integer Var_102 = (MR_Integer) ((MR_Unsigned) Base_14 + (MR_Unsigned) N_11);
                MR_Integer Var_104;
                MR_Integer Var_106;
                MR_Integer Var_108;
                MR_Integer Var_109;
                MR_Integer Var_110;
                MR_Integer Var_112;
                MR_Integer Var_113;
                MR_Integer Var_114;
                MR_Integer Var_115;
                MR_Integer Var_116;
                MR_Integer Var_117;
                MR_Integer Var_118;
                MR_Integer Var_120;
                MR_Integer SR_446;

                mercury_drive__rd_4_p_0(Var_102, &Addr_20);
                Var_104 = (MR_Integer) 1;
                mercury_drive__sh2_read_6_p_0(C_8, Addr_20, Var_104, &B_21);
                Var_108 = (MR_Integer) 22;
                Var_106 = (MR_Integer) ((MR_Unsigned) Base_14 + (MR_Unsigned) Var_108);
                mercury_drive__rd_4_p_0(Var_106, &SR_446);
                Var_112 = (MR_Integer) 22;
                Var_109 = (MR_Integer) ((MR_Unsigned) Base_14 + (MR_Unsigned) Var_112);
                Var_115 = (MR_Integer) 1;
                Var_114 = ~(Var_115);
                Var_113 = (SR_446 & Var_114);
                succeeded = (B_21 == (MR_Integer) 0);
                if (succeeded)
                  Var_116 = (MR_Integer) 1;
                else
                  Var_116 = (MR_Integer) 0;
                Var_110 = (Var_113 | Var_116);
                mercury_drive__wr_4_p_0(Var_109, Var_110);
                Var_117 = (MR_Integer) 1;
                Var_120 = (MR_Integer) 128;
                Var_118 = (B_21 | Var_120);
                mercury_drive__sh2_write_6_p_0(C_8, Addr_20, Var_117, Var_118);
              }
              else
              {
                switch (Lo8_15) {
                  default:
                    succeeded = MR_FALSE;
                    break;
                  case (MR_Integer) 0:
                    succeeded = MR_TRUE;
                    break;
                  case (MR_Integer) 32:
                    succeeded = MR_TRUE;
                    break;
                }
                if (succeeded)
                {
                  MR_Integer Var_121 = (MR_Integer) ((MR_Unsigned) Base_14 + (MR_Unsigned) N_11);
                  MR_Integer Var_123;
                  MR_Integer Var_125;
                  MR_Integer Var_126;
                  MR_Integer Var_127;
                  MR_Integer Var_129;
                  MR_Integer Var_130;
                  MR_Integer Var_131;
                  MR_Integer Var_132;
                  MR_Integer Var_133;
                  MR_Integer Var_134;
                  MR_Integer Var_135;
                  MR_Integer Var_136;
                  MR_Integer Var_137;
                  MR_Integer Var_138;
                  MR_Integer Var_140;
                  MR_Integer Var_141;
                  MR_Integer Var_142;
                  MR_Integer RN_447;
                  MR_Integer SR_448;

                  mercury_drive__rd_4_p_0(Var_121, &RN_447);
                  Var_125 = (MR_Integer) 22;
                  Var_123 = (MR_Integer) ((MR_Unsigned) Base_14 + (MR_Unsigned) Var_125);
                  mercury_drive__rd_4_p_0(Var_123, &SR_448);
                  Var_129 = (MR_Integer) 22;
                  Var_126 = (MR_Integer) ((MR_Unsigned) Base_14 + (MR_Unsigned) Var_129);
                  Var_132 = (MR_Integer) 1;
                  Var_131 = ~(Var_132);
                  Var_130 = (SR_448 & Var_131);
                  Var_135 = (MR_Integer) 31;
                  Var_134 = (RN_447 >> Var_135);
                  Var_136 = (MR_Integer) 1;
                  Var_133 = (Var_134 & Var_136);
                  Var_127 = (Var_130 | Var_133);
                  mercury_drive__wr_4_p_0(Var_126, Var_127);
                  Var_137 = (MR_Integer) ((MR_Unsigned) Base_14 + (MR_Unsigned) N_11);
                  Var_141 = (MR_Integer) 1;
                  Var_140 = (RN_447 << Var_141);
                  Var_142 = (MR_Integer) 4294967295;
                  Var_138 = (Var_140 & Var_142);
                  mercury_drive__wr_4_p_0(Var_137, Var_138);
                }
                else
                {
                  succeeded = (Lo8_15 == (MR_Integer) 1);
                  if (succeeded)
                  {
                    MR_Integer Var_143 = (MR_Integer) ((MR_Unsigned) Base_14 + (MR_Unsigned) N_11);
                    MR_Integer Var_145;
                    MR_Integer Var_147;
                    MR_Integer Var_148;
                    MR_Integer Var_149;
                    MR_Integer Var_151;
                    MR_Integer Var_152;
                    MR_Integer Var_153;
                    MR_Integer Var_154;
                    MR_Integer Var_155;
                    MR_Integer Var_156;
                    MR_Integer Var_157;
                    MR_Integer Var_158;
                    MR_Integer Var_160;
                    MR_Integer Var_161;
                    MR_Integer Var_162;
                    MR_Integer RN_449;
                    MR_Integer SR_450;

                    mercury_drive__rd_4_p_0(Var_143, &RN_449);
                    Var_147 = (MR_Integer) 22;
                    Var_145 = (MR_Integer) ((MR_Unsigned) Base_14 + (MR_Unsigned) Var_147);
                    mercury_drive__rd_4_p_0(Var_145, &SR_450);
                    Var_151 = (MR_Integer) 22;
                    Var_148 = (MR_Integer) ((MR_Unsigned) Base_14 + (MR_Unsigned) Var_151);
                    Var_154 = (MR_Integer) 1;
                    Var_153 = ~(Var_154);
                    Var_152 = (SR_450 & Var_153);
                    Var_156 = (MR_Integer) 1;
                    Var_155 = (RN_449 & Var_156);
                    Var_149 = (Var_152 | Var_155);
                    mercury_drive__wr_4_p_0(Var_148, Var_149);
                    Var_157 = (MR_Integer) ((MR_Unsigned) Base_14 + (MR_Unsigned) N_11);
                    Var_161 = (MR_Integer) 1;
                    Var_160 = (RN_449 >> Var_161);
                    Var_162 = (MR_Integer) 2147483647;
                    Var_158 = (Var_160 & Var_162);
                    mercury_drive__wr_4_p_0(Var_157, Var_158);
                  }
                  else
                  {
                    succeeded = (Lo8_15 == (MR_Integer) 33);
                    if (succeeded)
                    {
                      MR_Integer Var_163 = (MR_Integer) ((MR_Unsigned) Base_14 + (MR_Unsigned) N_11);
                      MR_Integer Var_165;
                      MR_Integer Var_167;
                      MR_Integer Var_168;
                      MR_Integer Var_169;
                      MR_Integer Var_171;
                      MR_Integer Var_172;
                      MR_Integer Var_173;
                      MR_Integer Var_174;
                      MR_Integer Var_175;
                      MR_Integer Var_176;
                      MR_Integer Var_177;
                      MR_Integer Var_178;
                      MR_Integer Var_180;
                      MR_Integer Var_181;
                      MR_Integer Var_182;
                      MR_Integer Var_183;
                      MR_Integer Var_184;
                      MR_Integer RN_451;
                      MR_Integer SR_452;

                      mercury_drive__rd_4_p_0(Var_163, &RN_451);
                      Var_167 = (MR_Integer) 22;
                      Var_165 = (MR_Integer) ((MR_Unsigned) Base_14 + (MR_Unsigned) Var_167);
                      mercury_drive__rd_4_p_0(Var_165, &SR_452);
                      Var_171 = (MR_Integer) 22;
                      Var_168 = (MR_Integer) ((MR_Unsigned) Base_14 + (MR_Unsigned) Var_171);
                      Var_174 = (MR_Integer) 1;
                      Var_173 = ~(Var_174);
                      Var_172 = (SR_452 & Var_173);
                      Var_176 = (MR_Integer) 1;
                      Var_175 = (RN_451 & Var_176);
                      Var_169 = (Var_172 | Var_175);
                      mercury_drive__wr_4_p_0(Var_168, Var_169);
                      Var_177 = (MR_Integer) ((MR_Unsigned) Base_14 + (MR_Unsigned) N_11);
                      Var_182 = (MR_Integer) 4;
                      Var_181 = mercury_drive__signed_2_f_0(RN_451, Var_182);
                      Var_183 = (MR_Integer) 1;
                      Var_180 = (Var_181 >> Var_183);
                      Var_184 = (MR_Integer) 4294967295;
                      Var_178 = (Var_180 & Var_184);
                      mercury_drive__wr_4_p_0(Var_177, Var_178);
                    }
                    else
                    {
                      succeeded = (Lo8_15 == (MR_Integer) 4);
                      if (succeeded)
                      {
                        MR_Integer Bit_22;
                        MR_Integer Var_185 = (MR_Integer) ((MR_Unsigned) Base_14 + (MR_Unsigned) N_11);
                        MR_Integer Var_187;
                        MR_Integer Var_188;
                        MR_Integer Var_189;
                        MR_Integer Var_190;
                        MR_Integer Var_192;
                        MR_Integer Var_193;
                        MR_Integer Var_194;
                        MR_Integer Var_196;
                        MR_Integer Var_197;
                        MR_Integer Var_198;
                        MR_Integer Var_199;
                        MR_Integer Var_200;
                        MR_Integer Var_201;
                        MR_Integer Var_203;
                        MR_Integer Var_204;
                        MR_Integer Var_205;
                        MR_Integer Var_206;
                        MR_Integer RN_453;
                        MR_Integer SR_454;

                        mercury_drive__rd_4_p_0(Var_185, &RN_453);
                        Var_188 = (MR_Integer) 31;
                        Var_187 = (RN_453 >> Var_188);
                        Var_189 = (MR_Integer) 1;
                        Bit_22 = (Var_187 & Var_189);
                        Var_192 = (MR_Integer) 22;
                        Var_190 = (MR_Integer) ((MR_Unsigned) Base_14 + (MR_Unsigned) Var_192);
                        mercury_drive__rd_4_p_0(Var_190, &SR_454);
                        Var_196 = (MR_Integer) 22;
                        Var_193 = (MR_Integer) ((MR_Unsigned) Base_14 + (MR_Unsigned) Var_196);
                        Var_199 = (MR_Integer) 1;
                        Var_198 = ~(Var_199);
                        Var_197 = (SR_454 & Var_198);
                        Var_194 = (Var_197 | Bit_22);
                        mercury_drive__wr_4_p_0(Var_193, Var_194);
                        Var_200 = (MR_Integer) ((MR_Unsigned) Base_14 + (MR_Unsigned) N_11);
                        Var_205 = (MR_Integer) 1;
                        Var_204 = (RN_453 << Var_205);
                        Var_203 = (Var_204 | Bit_22);
                        Var_206 = (MR_Integer) 4294967295;
                        Var_201 = (Var_203 & Var_206);
                        mercury_drive__wr_4_p_0(Var_200, Var_201);
                      }
                      else
                      {
                        succeeded = (Lo8_15 == (MR_Integer) 5);
                        if (succeeded)
                        {
                          MR_Integer Var_207 = (MR_Integer) ((MR_Unsigned) Base_14 + (MR_Unsigned) N_11);
                          MR_Integer Var_209;
                          MR_Integer Var_210;
                          MR_Integer Var_212;
                          MR_Integer Var_213;
                          MR_Integer Var_214;
                          MR_Integer Var_216;
                          MR_Integer Var_217;
                          MR_Integer Var_218;
                          MR_Integer Var_219;
                          MR_Integer Var_220;
                          MR_Integer Var_221;
                          MR_Integer Var_223;
                          MR_Integer Var_224;
                          MR_Integer Var_225;
                          MR_Integer Var_226;
                          MR_Integer Var_227;
                          MR_Integer Var_228;
                          MR_Integer RN_455;
                          MR_Integer SR_456;
                          MR_Integer Bit_457;

                          mercury_drive__rd_4_p_0(Var_207, &RN_455);
                          Var_209 = (MR_Integer) 1;
                          Bit_457 = (RN_455 & Var_209);
                          Var_212 = (MR_Integer) 22;
                          Var_210 = (MR_Integer) ((MR_Unsigned) Base_14 + (MR_Unsigned) Var_212);
                          mercury_drive__rd_4_p_0(Var_210, &SR_456);
                          Var_216 = (MR_Integer) 22;
                          Var_213 = (MR_Integer) ((MR_Unsigned) Base_14 + (MR_Unsigned) Var_216);
                          Var_219 = (MR_Integer) 1;
                          Var_218 = ~(Var_219);
                          Var_217 = (SR_456 & Var_218);
                          Var_214 = (Var_217 | Bit_457);
                          mercury_drive__wr_4_p_0(Var_213, Var_214);
                          Var_220 = (MR_Integer) ((MR_Unsigned) Base_14 + (MR_Unsigned) N_11);
                          Var_225 = (MR_Integer) 1;
                          Var_224 = (RN_455 >> Var_225);
                          Var_227 = (MR_Integer) 31;
                          Var_226 = (Bit_457 << Var_227);
                          Var_223 = (Var_224 | Var_226);
                          Var_228 = (MR_Integer) 4294967295;
                          Var_221 = (Var_223 & Var_228);
                          mercury_drive__wr_4_p_0(Var_220, Var_221);
                        }
                        else
                        {
                          succeeded = (Lo8_15 == (MR_Integer) 36);
                          if (succeeded)
                          {
                            MR_Integer Var_229 = (MR_Integer) ((MR_Unsigned) Base_14 + (MR_Unsigned) N_11);
                            MR_Integer Var_231;
                            MR_Integer Var_232;
                            MR_Integer Var_233;
                            MR_Integer Var_234;
                            MR_Integer Var_236;
                            MR_Integer Var_237;
                            MR_Integer Var_238;
                            MR_Integer Var_240;
                            MR_Integer Var_241;
                            MR_Integer Var_242;
                            MR_Integer Var_243;
                            MR_Integer Var_244;
                            MR_Integer Var_245;
                            MR_Integer Var_246;
                            MR_Integer Var_247;
                            MR_Integer Var_249;
                            MR_Integer Var_250;
                            MR_Integer Var_251;
                            MR_Integer Var_252;
                            MR_Integer RN_458;
                            MR_Integer SR_459;
                            MR_Integer Bit_460;

                            mercury_drive__rd_4_p_0(Var_229, &RN_458);
                            Var_232 = (MR_Integer) 31;
                            Var_231 = (RN_458 >> Var_232);
                            Var_233 = (MR_Integer) 1;
                            Bit_460 = (Var_231 & Var_233);
                            Var_236 = (MR_Integer) 22;
                            Var_234 = (MR_Integer) ((MR_Unsigned) Base_14 + (MR_Unsigned) Var_236);
                            mercury_drive__rd_4_p_0(Var_234, &SR_459);
                            Var_237 = (MR_Integer) ((MR_Unsigned) Base_14 + (MR_Unsigned) N_11);
                            Var_242 = (MR_Integer) 1;
                            Var_241 = (RN_458 << Var_242);
                            Var_244 = (MR_Integer) 1;
                            Var_243 = (SR_459 & Var_244);
                            Var_240 = (Var_241 | Var_243);
                            Var_245 = (MR_Integer) 4294967295;
                            Var_238 = (Var_240 & Var_245);
                            mercury_drive__wr_4_p_0(Var_237, Var_238);
                            Var_249 = (MR_Integer) 22;
                            Var_246 = (MR_Integer) ((MR_Unsigned) Base_14 + (MR_Unsigned) Var_249);
                            Var_252 = (MR_Integer) 1;
                            Var_251 = ~(Var_252);
                            Var_250 = (SR_459 & Var_251);
                            Var_247 = (Var_250 | Bit_460);
                            mercury_drive__wr_4_p_0(Var_246, Var_247);
                          }
                          else
                          {
                            succeeded = (Lo8_15 == (MR_Integer) 37);
                            if (succeeded)
                            {
                              MR_Integer Var_253 = (MR_Integer) ((MR_Unsigned) Base_14 + (MR_Unsigned) N_11);
                              MR_Integer Var_255;
                              MR_Integer Var_256;
                              MR_Integer Var_258;
                              MR_Integer Var_259;
                              MR_Integer Var_260;
                              MR_Integer Var_262;
                              MR_Integer Var_263;
                              MR_Integer Var_264;
                              MR_Integer Var_265;
                              MR_Integer Var_266;
                              MR_Integer Var_267;
                              MR_Integer Var_268;
                              MR_Integer Var_269;
                              MR_Integer Var_270;
                              MR_Integer Var_271;
                              MR_Integer Var_273;
                              MR_Integer Var_274;
                              MR_Integer Var_275;
                              MR_Integer Var_276;
                              MR_Integer RN_461;
                              MR_Integer SR_462;
                              MR_Integer Bit_463;

                              mercury_drive__rd_4_p_0(Var_253, &RN_461);
                              Var_255 = (MR_Integer) 1;
                              Bit_463 = (RN_461 & Var_255);
                              Var_258 = (MR_Integer) 22;
                              Var_256 = (MR_Integer) ((MR_Unsigned) Base_14 + (MR_Unsigned) Var_258);
                              mercury_drive__rd_4_p_0(Var_256, &SR_462);
                              Var_259 = (MR_Integer) ((MR_Unsigned) Base_14 + (MR_Unsigned) N_11);
                              Var_264 = (MR_Integer) 1;
                              Var_263 = (RN_461 >> Var_264);
                              Var_267 = (MR_Integer) 1;
                              Var_266 = (SR_462 & Var_267);
                              Var_268 = (MR_Integer) 31;
                              Var_265 = (Var_266 << Var_268);
                              Var_262 = (Var_263 | Var_265);
                              Var_269 = (MR_Integer) 4294967295;
                              Var_260 = (Var_262 & Var_269);
                              mercury_drive__wr_4_p_0(Var_259, Var_260);
                              Var_273 = (MR_Integer) 22;
                              Var_270 = (MR_Integer) ((MR_Unsigned) Base_14 + (MR_Unsigned) Var_273);
                              Var_276 = (MR_Integer) 1;
                              Var_275 = ~(Var_276);
                              Var_274 = (SR_462 & Var_275);
                              Var_271 = (Var_274 | Bit_463);
                              mercury_drive__wr_4_p_0(Var_270, Var_271);
                            }
                            else
                            {
                              succeeded = (Lo8_15 == (MR_Integer) 8);
                              if (succeeded)
                              {
                                MR_Integer Var_277 = (MR_Integer) ((MR_Unsigned) Base_14 + (MR_Unsigned) N_11);
                                MR_Integer Var_279;
                                MR_Integer Var_280;
                                MR_Integer Var_282;
                                MR_Integer Var_283;
                                MR_Integer Var_284;
                                MR_Integer RN_464;

                                mercury_drive__rd_4_p_0(Var_277, &RN_464);
                                Var_279 = (MR_Integer) ((MR_Unsigned) Base_14 + (MR_Unsigned) N_11);
                                Var_283 = (MR_Integer) 2;
                                Var_282 = (RN_464 << Var_283);
                                Var_284 = (MR_Integer) 4294967295;
                                Var_280 = (Var_282 & Var_284);
                                mercury_drive__wr_4_p_0(Var_279, Var_280);
                              }
                              else
                              {
                                succeeded = (Lo8_15 == (MR_Integer) 9);
                                if (succeeded)
                                {
                                  MR_Integer Var_285 = (MR_Integer) ((MR_Unsigned) Base_14 + (MR_Unsigned) N_11);
                                  MR_Integer Var_287;
                                  MR_Integer Var_288;
                                  MR_Integer Var_290;
                                  MR_Integer Var_291;
                                  MR_Integer Var_292;
                                  MR_Integer RN_465;

                                  mercury_drive__rd_4_p_0(Var_285, &RN_465);
                                  Var_287 = (MR_Integer) ((MR_Unsigned) Base_14 + (MR_Unsigned) N_11);
                                  Var_291 = (MR_Integer) 2;
                                  Var_290 = (RN_465 >> Var_291);
                                  Var_292 = (MR_Integer) 1073741823;
                                  Var_288 = (Var_290 & Var_292);
                                  mercury_drive__wr_4_p_0(Var_287, Var_288);
                                }
                                else
                                {
                                  succeeded = (Lo8_15 == (MR_Integer) 24);
                                  if (succeeded)
                                  {
                                    MR_Integer Var_293 = (MR_Integer) ((MR_Unsigned) Base_14 + (MR_Unsigned) N_11);
                                    MR_Integer Var_295;
                                    MR_Integer Var_296;
                                    MR_Integer Var_298;
                                    MR_Integer Var_299;
                                    MR_Integer Var_300;
                                    MR_Integer RN_466;

                                    mercury_drive__rd_4_p_0(Var_293, &RN_466);
                                    Var_295 = (MR_Integer) ((MR_Unsigned) Base_14 + (MR_Unsigned) N_11);
                                    Var_299 = (MR_Integer) 8;
                                    Var_298 = (RN_466 << Var_299);
                                    Var_300 = (MR_Integer) 4294967295;
                                    Var_296 = (Var_298 & Var_300);
                                    mercury_drive__wr_4_p_0(Var_295, Var_296);
                                  }
                                  else
                                  {
                                    succeeded = (Lo8_15 == (MR_Integer) 25);
                                    if (succeeded)
                                    {
                                      MR_Integer Var_301 = (MR_Integer) ((MR_Unsigned) Base_14 + (MR_Unsigned) N_11);
                                      MR_Integer Var_303;
                                      MR_Integer Var_304;
                                      MR_Integer Var_306;
                                      MR_Integer Var_307;
                                      MR_Integer Var_308;
                                      MR_Integer RN_467;

                                      mercury_drive__rd_4_p_0(Var_301, &RN_467);
                                      Var_303 = (MR_Integer) ((MR_Unsigned) Base_14 + (MR_Unsigned) N_11);
                                      Var_307 = (MR_Integer) 8;
                                      Var_306 = (RN_467 >> Var_307);
                                      Var_308 = (MR_Integer) 16777215;
                                      Var_304 = (Var_306 & Var_308);
                                      mercury_drive__wr_4_p_0(Var_303, Var_304);
                                    }
                                    else
                                    {
                                      succeeded = (Lo8_15 == (MR_Integer) 40);
                                      if (succeeded)
                                      {
                                        MR_Integer Var_309 = (MR_Integer) ((MR_Unsigned) Base_14 + (MR_Unsigned) N_11);
                                        MR_Integer Var_311;
                                        MR_Integer Var_312;
                                        MR_Integer Var_314;
                                        MR_Integer Var_315;
                                        MR_Integer Var_316;
                                        MR_Integer RN_468;

                                        mercury_drive__rd_4_p_0(Var_309, &RN_468);
                                        Var_311 = (MR_Integer) ((MR_Unsigned) Base_14 + (MR_Unsigned) N_11);
                                        Var_315 = (MR_Integer) 16;
                                        Var_314 = (RN_468 << Var_315);
                                        Var_316 = (MR_Integer) 4294967295;
                                        Var_312 = (Var_314 & Var_316);
                                        mercury_drive__wr_4_p_0(Var_311, Var_312);
                                      }
                                      else
                                      {
                                        succeeded = (Lo8_15 == (MR_Integer) 41);
                                        if (succeeded)
                                        {
                                          MR_Integer Var_317 = (MR_Integer) ((MR_Unsigned) Base_14 + (MR_Unsigned) N_11);
                                          MR_Integer Var_319;
                                          MR_Integer Var_320;
                                          MR_Integer Var_322;
                                          MR_Integer Var_323;
                                          MR_Integer Var_324;
                                          MR_Integer RN_469;

                                          mercury_drive__rd_4_p_0(Var_317, &RN_469);
                                          Var_319 = (MR_Integer) ((MR_Unsigned) Base_14 + (MR_Unsigned) N_11);
                                          Var_323 = (MR_Integer) 16;
                                          Var_322 = (RN_469 >> Var_323);
                                          Var_324 = (MR_Integer) 65535;
                                          Var_320 = (Var_322 & Var_324);
                                          mercury_drive__wr_4_p_0(Var_319, Var_320);
                                        }
                                        else
                                        {
                                          switch (Lo8_15) {
                                            default:
                                              succeeded = MR_FALSE;
                                              break;
                                            case (MR_Integer) 10:
                                              succeeded = MR_TRUE;
                                              break;
                                            case (MR_Integer) 26:
                                              succeeded = MR_TRUE;
                                              break;
                                            case (MR_Integer) 42:
                                              succeeded = MR_TRUE;
                                              break;
                                          }
                                          if (succeeded)
                                          {
                                            MR_Integer Reg_23;
                                            MR_Integer Var_325 = (MR_Integer) ((MR_Unsigned) Base_14 + (MR_Unsigned) N_11);
                                            MR_Integer Var_327;
                                            MR_Integer V_470;

                                            mercury_drive__rd_4_p_0(Var_325, &V_470);
                                            succeeded = (Lo8_15 == (MR_Integer) 10);
                                            if (succeeded)
                                              Reg_23 = (MR_Integer) 20;
                                            else
                                            {
                                              succeeded = (Lo8_15 == (MR_Integer) 26);
                                              if (succeeded)
                                                Reg_23 = (MR_Integer) 21;
                                              else
                                                Reg_23 = (MR_Integer) 17;
                                            }
                                            Var_327 = (MR_Integer) ((MR_Unsigned) Base_14 + (MR_Unsigned) Reg_23);
                                            mercury_drive__wr_4_p_0(Var_327, V_470);
                                          }
                                          else
                                          {
                                            switch (Lo8_15) {
                                              default:
                                                succeeded = MR_FALSE;
                                                break;
                                              case (MR_Integer) 6:
                                                succeeded = MR_TRUE;
                                                break;
                                              case (MR_Integer) 22:
                                                succeeded = MR_TRUE;
                                                break;
                                              case (MR_Integer) 38:
                                                succeeded = MR_TRUE;
                                                break;
                                            }
                                            if (succeeded)
                                            {
                                              MR_Integer Var_329 = (MR_Integer) ((MR_Unsigned) Base_14 + (MR_Unsigned) N_11);
                                              MR_Integer Var_331;
                                              MR_Integer Var_333;
                                              MR_Integer Var_334;
                                              MR_Integer Var_336;
                                              MR_Integer Var_337;
                                              MR_Integer Var_338;
                                              MR_Integer Var_339;
                                              MR_Integer V_471;
                                              MR_Integer Addr_472;
                                              MR_Integer Reg_473;

                                              mercury_drive__rd_4_p_0(Var_329, &Addr_472);
                                              Var_331 = (MR_Integer) 4;
                                              mercury_drive__sh2_read_6_p_0(C_8, Addr_472, Var_331, &V_471);
                                              Var_333 = (MR_Integer) ((MR_Unsigned) Base_14 + (MR_Unsigned) N_11);
                                              Var_337 = (MR_Integer) 4;
                                              Var_336 = (MR_Integer) ((MR_Unsigned) Addr_472 + (MR_Unsigned) Var_337);
                                              Var_338 = (MR_Integer) 4294967295;
                                              Var_334 = (Var_336 & Var_338);
                                              mercury_drive__wr_4_p_0(Var_333, Var_334);
                                              succeeded = (Lo8_15 == (MR_Integer) 6);
                                              if (succeeded)
                                                Reg_473 = (MR_Integer) 20;
                                              else
                                              {
                                                succeeded = (Lo8_15 == (MR_Integer) 22);
                                                if (succeeded)
                                                  Reg_473 = (MR_Integer) 21;
                                                else
                                                  Reg_473 = (MR_Integer) 17;
                                              }
                                              Var_339 = (MR_Integer) ((MR_Unsigned) Base_14 + (MR_Unsigned) Reg_473);
                                              mercury_drive__wr_4_p_0(Var_339, V_471);
                                            }
                                            else
                                            {
                                              switch (Lo8_15) {
                                                default:
                                                  succeeded = MR_FALSE;
                                                  break;
                                                case (MR_Integer) 2:
                                                  succeeded = MR_TRUE;
                                                  break;
                                                case (MR_Integer) 18:
                                                  succeeded = MR_TRUE;
                                                  break;
                                                case (MR_Integer) 34:
                                                  succeeded = MR_TRUE;
                                                  break;
                                              }
                                              if (succeeded)
                                              {
                                                MR_Integer Addr0_24;
                                                MR_Integer Var_341;
                                                MR_Integer Var_343;
                                                MR_Integer Var_345;
                                                MR_Integer Var_346;
                                                MR_Integer Var_347;
                                                MR_Integer Var_348;
                                                MR_Integer Var_350;
                                                MR_Integer V_474;
                                                MR_Integer Addr_475;
                                                MR_Integer Reg_476;

                                                succeeded = (Lo8_15 == (MR_Integer) 2);
                                                if (succeeded)
                                                  Reg_476 = (MR_Integer) 20;
                                                else
                                                {
                                                  succeeded = (Lo8_15 == (MR_Integer) 18);
                                                  if (succeeded)
                                                    Reg_476 = (MR_Integer) 21;
                                                  else
                                                    Reg_476 = (MR_Integer) 17;
                                                }
                                                Var_341 = (MR_Integer) ((MR_Unsigned) Base_14 + (MR_Unsigned) Reg_476);
                                                mercury_drive__rd_4_p_0(Var_341, &V_474);
                                                Var_343 = (MR_Integer) ((MR_Unsigned) Base_14 + (MR_Unsigned) N_11);
                                                mercury_drive__rd_4_p_0(Var_343, &Addr0_24);
                                                Var_346 = (MR_Integer) 4;
                                                Var_345 = (MR_Integer) ((MR_Unsigned) Addr0_24 - (MR_Unsigned) Var_346);
                                                Var_347 = (MR_Integer) 4294967295;
                                                Addr_475 = (Var_345 & Var_347);
                                                Var_348 = (MR_Integer) ((MR_Unsigned) Base_14 + (MR_Unsigned) N_11);
                                                mercury_drive__wr_4_p_0(Var_348, Addr_475);
                                                Var_350 = (MR_Integer) 4;
                                                mercury_drive__sh2_write_6_p_0(C_8, Addr_475, Var_350, V_474);
                                              }
                                              else
                                              {
                                                switch (Lo8_15) {
                                                  default:
                                                    succeeded = MR_FALSE;
                                                    break;
                                                  case (MR_Integer) 14:
                                                    succeeded = MR_TRUE;
                                                    break;
                                                  case (MR_Integer) 30:
                                                    succeeded = MR_TRUE;
                                                    break;
                                                  case (MR_Integer) 46:
                                                    succeeded = MR_TRUE;
                                                    break;
                                                }
                                                if (succeeded)
                                                {
                                                  MR_Integer Var_352 = (MR_Integer) ((MR_Unsigned) Base_14 + (MR_Unsigned) N_11);
                                                  MR_Integer V_477;

                                                  mercury_drive__rd_4_p_0(Var_352, &V_477);
                                                  succeeded = (Lo8_15 == (MR_Integer) 14);
                                                  if (succeeded)
                                                  {
                                                    MR_Integer Var_354;
                                                    MR_Integer Var_355;
                                                    MR_Integer Var_357 = (MR_Integer) 22;
                                                    MR_Integer Var_358;

                                                    Var_354 = (MR_Integer) ((MR_Unsigned) Base_14 + (MR_Unsigned) Var_357);
                                                    Var_358 = (MR_Integer) 1011;
                                                    Var_355 = (V_477 & Var_358);
                                                    mercury_drive__wr_4_p_0(Var_354, Var_355);
                                                  }
                                                  else
                                                  {
                                                    succeeded = (Lo8_15 == (MR_Integer) 30);
                                                    if (succeeded)
                                                    {
                                                      MR_Integer Var_359;
                                                      MR_Integer Var_361 = (MR_Integer) 18;

                                                      Var_359 = (MR_Integer) ((MR_Unsigned) Base_14 + (MR_Unsigned) Var_361);
                                                      mercury_drive__wr_4_p_0(Var_359, V_477);
                                                    }
                                                    else
                                                    {
                                                      MR_Integer Var_362;
                                                      MR_Integer Var_364 = (MR_Integer) 19;

                                                      Var_362 = (MR_Integer) ((MR_Unsigned) Base_14 + (MR_Unsigned) Var_364);
                                                      mercury_drive__wr_4_p_0(Var_362, V_477);
                                                    }
                                                  }
                                                }
                                                else
                                                {
                                                  switch (Lo8_15) {
                                                    default:
                                                      succeeded = MR_FALSE;
                                                      break;
                                                    case (MR_Integer) 7:
                                                      succeeded = MR_TRUE;
                                                      break;
                                                    case (MR_Integer) 23:
                                                      succeeded = MR_TRUE;
                                                      break;
                                                    case (MR_Integer) 39:
                                                      succeeded = MR_TRUE;
                                                      break;
                                                  }
                                                  if (succeeded)
                                                  {
                                                    MR_Integer Var_365 = (MR_Integer) ((MR_Unsigned) Base_14 + (MR_Unsigned) N_11);
                                                    MR_Integer Var_367;
                                                    MR_Integer Var_369;
                                                    MR_Integer Var_370;
                                                    MR_Integer Var_372;
                                                    MR_Integer Var_373;
                                                    MR_Integer Var_374;
                                                    MR_Integer V_478;
                                                    MR_Integer Addr_479;

                                                    mercury_drive__rd_4_p_0(Var_365, &Addr_479);
                                                    Var_367 = (MR_Integer) 4;
                                                    mercury_drive__sh2_read_6_p_0(C_8, Addr_479, Var_367, &V_478);
                                                    Var_369 = (MR_Integer) ((MR_Unsigned) Base_14 + (MR_Unsigned) N_11);
                                                    Var_373 = (MR_Integer) 4;
                                                    Var_372 = (MR_Integer) ((MR_Unsigned) Addr_479 + (MR_Unsigned) Var_373);
                                                    Var_374 = (MR_Integer) 4294967295;
                                                    Var_370 = (Var_372 & Var_374);
                                                    mercury_drive__wr_4_p_0(Var_369, Var_370);
                                                    succeeded = (Lo8_15 == (MR_Integer) 7);
                                                    if (succeeded)
                                                    {
                                                      MR_Integer Var_375;
                                                      MR_Integer Var_376;
                                                      MR_Integer Var_378 = (MR_Integer) 22;
                                                      MR_Integer Var_379;

                                                      Var_375 = (MR_Integer) ((MR_Unsigned) Base_14 + (MR_Unsigned) Var_378);
                                                      Var_379 = (MR_Integer) 1011;
                                                      Var_376 = (V_478 & Var_379);
                                                      mercury_drive__wr_4_p_0(Var_375, Var_376);
                                                    }
                                                    else
                                                    {
                                                      succeeded = (Lo8_15 == (MR_Integer) 23);
                                                      if (succeeded)
                                                      {
                                                        MR_Integer Var_380;
                                                        MR_Integer Var_382 = (MR_Integer) 18;

                                                        Var_380 = (MR_Integer) ((MR_Unsigned) Base_14 + (MR_Unsigned) Var_382);
                                                        mercury_drive__wr_4_p_0(Var_380, V_478);
                                                      }
                                                      else
                                                      {
                                                        MR_Integer Var_383;
                                                        MR_Integer Var_385 = (MR_Integer) 19;

                                                        Var_383 = (MR_Integer) ((MR_Unsigned) Base_14 + (MR_Unsigned) Var_385);
                                                        mercury_drive__wr_4_p_0(Var_383, V_478);
                                                      }
                                                    }
                                                  }
                                                  else
                                                  {
                                                    switch (Lo8_15) {
                                                      default:
                                                        succeeded = MR_FALSE;
                                                        break;
                                                      case (MR_Integer) 3:
                                                        succeeded = MR_TRUE;
                                                        break;
                                                      case (MR_Integer) 19:
                                                        succeeded = MR_TRUE;
                                                        break;
                                                      case (MR_Integer) 35:
                                                        succeeded = MR_TRUE;
                                                        break;
                                                    }
                                                    if (succeeded)
                                                    {
                                                      MR_Integer Var_395;
                                                      MR_Integer Var_397;
                                                      MR_Integer Var_398;
                                                      MR_Integer Var_399;
                                                      MR_Integer Var_400;
                                                      MR_Integer Var_402;
                                                      MR_Integer V_480;
                                                      MR_Integer Addr_481;
                                                      MR_Integer Addr0_482;

                                                      succeeded = (Lo8_15 == (MR_Integer) 3);
                                                      if (succeeded)
                                                      {
                                                        MR_Integer Var_386;
                                                        MR_Integer Var_388 = (MR_Integer) 22;

                                                        Var_386 = (MR_Integer) ((MR_Unsigned) Base_14 + (MR_Unsigned) Var_388);
                                                        mercury_drive__rd_4_p_0(Var_386, &V_480);
                                                      }
                                                      else
                                                      {
                                                        succeeded = (Lo8_15 == (MR_Integer) 19);
                                                        if (succeeded)
                                                        {
                                                          MR_Integer Var_389;
                                                          MR_Integer Var_391 = (MR_Integer) 18;

                                                          Var_389 = (MR_Integer) ((MR_Unsigned) Base_14 + (MR_Unsigned) Var_391);
                                                          mercury_drive__rd_4_p_0(Var_389, &V_480);
                                                        }
                                                        else
                                                        {
                                                          MR_Integer Var_392;
                                                          MR_Integer Var_394 = (MR_Integer) 19;

                                                          Var_392 = (MR_Integer) ((MR_Unsigned) Base_14 + (MR_Unsigned) Var_394);
                                                          mercury_drive__rd_4_p_0(Var_392, &V_480);
                                                        }
                                                      }
                                                      Var_395 = (MR_Integer) ((MR_Unsigned) Base_14 + (MR_Unsigned) N_11);
                                                      mercury_drive__rd_4_p_0(Var_395, &Addr0_482);
                                                      Var_398 = (MR_Integer) 4;
                                                      Var_397 = (MR_Integer) ((MR_Unsigned) Addr0_482 - (MR_Unsigned) Var_398);
                                                      Var_399 = (MR_Integer) 4294967295;
                                                      Addr_481 = (Var_397 & Var_399);
                                                      Var_400 = (MR_Integer) ((MR_Unsigned) Base_14 + (MR_Unsigned) N_11);
                                                      mercury_drive__wr_4_p_0(Var_400, Addr_481);
                                                      Var_402 = (MR_Integer) 4;
                                                      mercury_drive__sh2_write_6_p_0(C_8, Addr_481, Var_402, V_480);
                                                    }
                                                    else
                                                    {
                                                      MR_Integer Var_404;
                                                      MR_Integer Var_405 = (MR_Integer) 15;

                                                      Var_404 = (O_9 & Var_405);
                                                      succeeded = (Var_404 == (MR_Integer) 15);
                                                      if (succeeded)
                                                      {
                                                        MR_Integer AN_25;
                                                        MR_Integer AM_26;
                                                        MR_Integer W1_27;
                                                        MR_Integer W2_28;
                                                        MR_Integer ML0_29;
                                                        MR_Integer Var_406 = (MR_Integer) ((MR_Unsigned) Base_14 + (MR_Unsigned) N_11);
                                                        MR_Integer Var_408;
                                                        MR_Integer Var_410;
                                                        MR_Integer Var_412;
                                                        MR_Integer Var_414;
                                                        MR_Integer Var_415;
                                                        MR_Integer Var_417;
                                                        MR_Integer Var_418;
                                                        MR_Integer Var_419;
                                                        MR_Integer Var_420;
                                                        MR_Integer Var_421;
                                                        MR_Integer Var_423;
                                                        MR_Integer Var_424;
                                                        MR_Integer Var_425;
                                                        MR_Integer Var_426;
                                                        MR_Integer Var_428;
                                                        MR_Integer Var_429;
                                                        MR_Integer Var_430;
                                                        MR_Integer Var_432;
                                                        MR_Integer Var_433;
                                                        MR_Integer Var_434;
                                                        MR_Integer Var_435;
                                                        MR_Integer Var_436;
                                                        MR_Integer Var_437;
                                                        MR_Integer Var_438;
                                                        MR_Integer Var_439;

                                                        mercury_drive__rd_4_p_0(Var_406, &AN_25);
                                                        Var_408 = (MR_Integer) ((MR_Unsigned) Base_14 + (MR_Unsigned) M_12);
                                                        mercury_drive__rd_4_p_0(Var_408, &AM_26);
                                                        Var_410 = (MR_Integer) 2;
                                                        mercury_drive__sh2_read_6_p_0(C_8, AN_25, Var_410, &W1_27);
                                                        Var_412 = (MR_Integer) 2;
                                                        mercury_drive__sh2_read_6_p_0(C_8, AM_26, Var_412, &W2_28);
                                                        Var_414 = (MR_Integer) ((MR_Unsigned) Base_14 + (MR_Unsigned) N_11);
                                                        Var_418 = (MR_Integer) 2;
                                                        Var_417 = (MR_Integer) ((MR_Unsigned) AN_25 + (MR_Unsigned) Var_418);
                                                        Var_419 = (MR_Integer) 4294967295;
                                                        Var_415 = (Var_417 & Var_419);
                                                        mercury_drive__wr_4_p_0(Var_414, Var_415);
                                                        Var_420 = (MR_Integer) ((MR_Unsigned) Base_14 + (MR_Unsigned) M_12);
                                                        Var_424 = (MR_Integer) 2;
                                                        Var_423 = (MR_Integer) ((MR_Unsigned) AM_26 + (MR_Unsigned) Var_424);
                                                        Var_425 = (MR_Integer) 4294967295;
                                                        Var_421 = (Var_423 & Var_425);
                                                        mercury_drive__wr_4_p_0(Var_420, Var_421);
                                                        Var_428 = (MR_Integer) 21;
                                                        Var_426 = (MR_Integer) ((MR_Unsigned) Base_14 + (MR_Unsigned) Var_428);
                                                        mercury_drive__rd_4_p_0(Var_426, &ML0_29);
                                                        Var_432 = (MR_Integer) 21;
                                                        Var_429 = (MR_Integer) ((MR_Unsigned) Base_14 + (MR_Unsigned) Var_432);
                                                        Var_436 = (MR_Integer) 2;
                                                        Var_435 = mercury_drive__signed_2_f_0(W1_27, Var_436);
                                                        Var_438 = (MR_Integer) 2;
                                                        Var_437 = mercury_drive__signed_2_f_0(W2_28, Var_438);
                                                        Var_434 = (MR_Integer) ((MR_Unsigned) Var_435 * (MR_Unsigned) Var_437);
                                                        Var_433 = (MR_Integer) ((MR_Unsigned) ML0_29 + (MR_Unsigned) Var_434);
                                                        Var_439 = (MR_Integer) 4294967295;
                                                        Var_430 = (Var_433 & Var_439);
                                                        mercury_drive__wr_4_p_0(Var_429, Var_430);
                                                      }
                                                      else
                                                        mercury_drive__sh2_fault_4_p_0(C_8, O_9);
                                                    }
                                                  }
                                                }
                                              }
                                            }
                                          }
                                        }
                                      }
                                    }
                                  }
                                }
                              }
                            }
                          }
                        }
                      }
                    }
                  }
                }
              }
            }
          }
        }
      }
    }
  }
}

static void MR_CALL 
mercury_drive__sh2_exec_0_8_p_0(
  MR_Integer C_9,
  MR_Integer O_10,
  MR_Integer PC0_11,
  MR_Integer N_12,
  MR_Integer M_13,
  MR_Integer K_14)
{
  {
    MR_bool succeeded;
    MR_Integer Base_16;

    Base_16 = mercury_drive__sh_1_f_0(C_9);
    succeeded = (O_10 == (MR_Integer) 9);
    if (!(succeeded))
    {
      succeeded = (O_10 == (MR_Integer) 8);
      if (succeeded)
      {
        MR_Integer SR_17;
        MR_Integer Var_31;
        MR_Integer Var_33 = (MR_Integer) 22;
        MR_Integer Var_34;
        MR_Integer Var_35;
        MR_Integer Var_37;
        MR_Integer Var_38;
        MR_Integer Var_39;

        Var_31 = (MR_Integer) ((MR_Unsigned) Base_16 + (MR_Unsigned) Var_33);
        mercury_drive__rd_4_p_0(Var_31, &SR_17);
        Var_37 = (MR_Integer) 22;
        Var_34 = (MR_Integer) ((MR_Unsigned) Base_16 + (MR_Unsigned) Var_37);
        Var_39 = (MR_Integer) 1;
        Var_38 = ~(Var_39);
        Var_35 = (SR_17 & Var_38);
        mercury_drive__wr_4_p_0(Var_34, Var_35);
      }
      else
      {
        succeeded = (O_10 == (MR_Integer) 24);
        if (succeeded)
        {
          MR_Integer Var_40;
          MR_Integer Var_42 = (MR_Integer) 22;
          MR_Integer Var_43;
          MR_Integer Var_44;
          MR_Integer Var_46;
          MR_Integer Var_47;
          MR_Integer SR_203;

          Var_40 = (MR_Integer) ((MR_Unsigned) Base_16 + (MR_Unsigned) Var_42);
          mercury_drive__rd_4_p_0(Var_40, &SR_203);
          Var_46 = (MR_Integer) 22;
          Var_43 = (MR_Integer) ((MR_Unsigned) Base_16 + (MR_Unsigned) Var_46);
          Var_47 = (MR_Integer) 1;
          Var_44 = (SR_203 | Var_47);
          mercury_drive__wr_4_p_0(Var_43, Var_44);
        }
        else
        {
          succeeded = (O_10 == (MR_Integer) 40);
          if (succeeded)
          {
            MR_Integer Var_48;
            MR_Integer Var_49;
            MR_Integer Var_51 = (MR_Integer) 20;
            MR_Integer Var_52;
            MR_Integer Var_53;
            MR_Integer Var_55;

            Var_48 = (MR_Integer) ((MR_Unsigned) Base_16 + (MR_Unsigned) Var_51);
            Var_49 = (MR_Integer) 0;
            mercury_drive__wr_4_p_0(Var_48, Var_49);
            Var_55 = (MR_Integer) 21;
            Var_52 = (MR_Integer) ((MR_Unsigned) Base_16 + (MR_Unsigned) Var_55);
            Var_53 = (MR_Integer) 0;
            mercury_drive__wr_4_p_0(Var_52, Var_53);
          }
          else
          {
            succeeded = (O_10 == (MR_Integer) 25);
            if (succeeded)
            {
              MR_Integer Var_56;
              MR_Integer Var_58 = (MR_Integer) 22;
              MR_Integer Var_59;
              MR_Integer Var_60;
              MR_Integer Var_62;
              MR_Integer Var_63;
              MR_Integer Var_64;
              MR_Integer SR_204;

              Var_56 = (MR_Integer) ((MR_Unsigned) Base_16 + (MR_Unsigned) Var_58);
              mercury_drive__rd_4_p_0(Var_56, &SR_204);
              Var_62 = (MR_Integer) 22;
              Var_59 = (MR_Integer) ((MR_Unsigned) Base_16 + (MR_Unsigned) Var_62);
              Var_64 = (MR_Integer) 769;
              Var_63 = ~(Var_64);
              Var_60 = (SR_204 & Var_63);
              mercury_drive__wr_4_p_0(Var_59, Var_60);
            }
            else
            {
              succeeded = (O_10 == (MR_Integer) 11);
              if (succeeded)
              {
                MR_Integer Target_18;
                MR_Integer Var_65;
                MR_Integer Var_67 = (MR_Integer) 17;
                MR_Integer Var_69;
                MR_Integer Var_71;

                Var_65 = (MR_Integer) ((MR_Unsigned) Base_16 + (MR_Unsigned) Var_67);
                mercury_drive__rd_4_p_0(Var_65, &Target_18);
                mercury_drive__sh2_slot_3_p_0(C_9);
                Var_71 = (MR_Integer) 16;
                Var_69 = (MR_Integer) ((MR_Unsigned) Base_16 + (MR_Unsigned) Var_71);
                mercury_drive__wr_4_p_0(Var_69, Target_18);
              }
              else
              {
                succeeded = (O_10 == (MR_Integer) 27);
                if (succeeded)
                {
                  MR_Integer Var_72;
                  MR_Integer Var_73;
                  MR_Integer Var_75 = (MR_Integer) 23;

                  Var_72 = (MR_Integer) ((MR_Unsigned) Base_16 + (MR_Unsigned) Var_75);
                  Var_73 = (MR_Integer) 1;
                  mercury_drive__wr_4_p_0(Var_72, Var_73);
                }
                else
                {
                  succeeded = (O_10 == (MR_Integer) 43);
                  if (succeeded)
                  {
                    MR_Integer SP0_19;
                    MR_Integer NewSR_20;
                    MR_Integer Var_76;
                    MR_Integer Var_78 = (MR_Integer) 15;
                    MR_Integer Var_79;
                    MR_Integer Var_81;
                    MR_Integer Var_82;
                    MR_Integer Var_84;
                    MR_Integer Var_85;
                    MR_Integer Var_86;
                    MR_Integer Var_87;
                    MR_Integer Var_88;
                    MR_Integer Var_90;
                    MR_Integer Var_91;
                    MR_Integer Var_92;
                    MR_Integer Var_93;
                    MR_Integer Var_95;
                    MR_Integer Var_96;
                    MR_Integer Var_98;
                    MR_Integer Var_99;
                    MR_Integer Var_100;
                    MR_Integer Var_102;
                    MR_Integer Target_205;

                    Var_76 = (MR_Integer) ((MR_Unsigned) Base_16 + (MR_Unsigned) Var_78);
                    mercury_drive__rd_4_p_0(Var_76, &SP0_19);
                    Var_79 = (MR_Integer) 4;
                    mercury_drive__sh2_read_6_p_0(C_9, SP0_19, Var_79, &Target_205);
                    Var_85 = (MR_Integer) 4;
                    Var_84 = (MR_Integer) ((MR_Unsigned) SP0_19 + (MR_Unsigned) Var_85);
                    Var_86 = (MR_Integer) 4294967295;
                    Var_81 = (Var_84 & Var_86);
                    Var_82 = (MR_Integer) 4;
                    mercury_drive__sh2_read_6_p_0(C_9, Var_81, Var_82, &NewSR_20);
                    Var_90 = (MR_Integer) 15;
                    Var_87 = (MR_Integer) ((MR_Unsigned) Base_16 + (MR_Unsigned) Var_90);
                    Var_92 = (MR_Integer) 8;
                    Var_91 = (MR_Integer) ((MR_Unsigned) SP0_19 + (MR_Unsigned) Var_92);
                    Var_93 = (MR_Integer) 4294967295;
                    Var_88 = (Var_91 & Var_93);
                    mercury_drive__wr_4_p_0(Var_87, Var_88);
                    mercury_drive__sh2_slot_3_p_0(C_9);
                    Var_98 = (MR_Integer) 22;
                    Var_95 = (MR_Integer) ((MR_Unsigned) Base_16 + (MR_Unsigned) Var_98);
                    Var_99 = (MR_Integer) 1011;
                    Var_96 = (NewSR_20 & Var_99);
                    mercury_drive__wr_4_p_0(Var_95, Var_96);
                    Var_102 = (MR_Integer) 16;
                    Var_100 = (MR_Integer) ((MR_Unsigned) Base_16 + (MR_Unsigned) Var_102);
                    mercury_drive__wr_4_p_0(Var_100, Target_205);
                  }
                  else
                  {
                    switch (K_14) {
                      default:
                        succeeded = MR_FALSE;
                        break;
                      case (MR_Integer) 4:
                        succeeded = MR_TRUE;
                        break;
                      case (MR_Integer) 5:
                        succeeded = MR_TRUE;
                        break;
                      case (MR_Integer) 6:
                        succeeded = MR_TRUE;
                        break;
                    }
                    if (succeeded)
                    {
                      MR_Integer S_21;
                      MR_Integer R0_22;
                      MR_Integer RN_23;
                      MR_Integer RM_24;
                      MR_Integer Var_103;
                      MR_Integer Var_105;
                      MR_Integer Var_106;
                      MR_Integer Var_108;
                      MR_Integer Var_110;
                      MR_Integer Var_112;
                      MR_Integer Var_113;

                      succeeded = (K_14 == (MR_Integer) 4);
                      if (succeeded)
                        S_21 = (MR_Integer) 1;
                      else
                      {
                        succeeded = (K_14 == (MR_Integer) 5);
                        if (succeeded)
                          S_21 = (MR_Integer) 2;
                        else
                          S_21 = (MR_Integer) 4;
                      }
                      Var_105 = (MR_Integer) 0;
                      Var_103 = (MR_Integer) ((MR_Unsigned) Base_16 + (MR_Unsigned) Var_105);
                      mercury_drive__rd_4_p_0(Var_103, &R0_22);
                      Var_106 = (MR_Integer) ((MR_Unsigned) Base_16 + (MR_Unsigned) N_12);
                      mercury_drive__rd_4_p_0(Var_106, &RN_23);
                      Var_108 = (MR_Integer) ((MR_Unsigned) Base_16 + (MR_Unsigned) M_13);
                      mercury_drive__rd_4_p_0(Var_108, &RM_24);
                      Var_112 = (MR_Integer) ((MR_Unsigned) R0_22 + (MR_Unsigned) RN_23);
                      Var_113 = (MR_Integer) 4294967295;
                      Var_110 = (Var_112 & Var_113);
                      mercury_drive__sh2_write_6_p_0(C_9, Var_110, S_21, RM_24);
                    }
                    else
                    {
                      switch (K_14) {
                        default:
                          succeeded = MR_FALSE;
                          break;
                        case (MR_Integer) 12:
                          succeeded = MR_TRUE;
                          break;
                        case (MR_Integer) 13:
                          succeeded = MR_TRUE;
                          break;
                        case (MR_Integer) 14:
                          succeeded = MR_TRUE;
                          break;
                      }
                      if (succeeded)
                      {
                        MR_Integer V_25;
                        MR_Integer Var_114;
                        MR_Integer Var_116;
                        MR_Integer Var_117;
                        MR_Integer Var_119;
                        MR_Integer Var_121;
                        MR_Integer Var_122;
                        MR_Integer Var_123;
                        MR_Integer Var_124;
                        MR_Integer S_206;
                        MR_Integer R0_207;
                        MR_Integer RM_208;

                        succeeded = (K_14 == (MR_Integer) 12);
                        if (succeeded)
                          S_206 = (MR_Integer) 1;
                        else
                        {
                          succeeded = (K_14 == (MR_Integer) 13);
                          if (succeeded)
                            S_206 = (MR_Integer) 2;
                          else
                            S_206 = (MR_Integer) 4;
                        }
                        Var_116 = (MR_Integer) 0;
                        Var_114 = (MR_Integer) ((MR_Unsigned) Base_16 + (MR_Unsigned) Var_116);
                        mercury_drive__rd_4_p_0(Var_114, &R0_207);
                        Var_117 = (MR_Integer) ((MR_Unsigned) Base_16 + (MR_Unsigned) M_13);
                        mercury_drive__rd_4_p_0(Var_117, &RM_208);
                        Var_121 = (MR_Integer) ((MR_Unsigned) R0_207 + (MR_Unsigned) RM_208);
                        Var_122 = (MR_Integer) 4294967295;
                        Var_119 = (Var_121 & Var_122);
                        mercury_drive__sh2_read_6_p_0(C_9, Var_119, S_206, &V_25);
                        Var_123 = (MR_Integer) ((MR_Unsigned) Base_16 + (MR_Unsigned) N_12);
                        succeeded = (S_206 == (MR_Integer) 4);
                        if (succeeded)
                          Var_124 = V_25;
                        else
                        {
                          MR_Integer Var_126;
                          MR_Integer Var_127;

                          Var_126 = mercury_drive__signed_2_f_0(V_25, S_206);
                          Var_127 = (MR_Integer) 4294967295;
                          Var_124 = (Var_126 & Var_127);
                        }
                        mercury_drive__wr_4_p_0(Var_123, Var_124);
                      }
                      else
                      {
                        succeeded = (K_14 == (MR_Integer) 7);
                        if (succeeded)
                        {
                          MR_Integer VN_26;
                          MR_Integer VM_27;
                          MR_Integer Lo_28;
                          MR_Integer Var_128 = (MR_Integer) ((MR_Unsigned) Base_16 + (MR_Unsigned) N_12);
                          MR_Integer Var_130;
                          MR_Integer Var_132;
                          MR_Integer Var_134;
                          MR_Integer Var_136;
                          MR_Integer Var_137;
                          MR_Integer Var_139;

                          mercury_drive__rd_4_p_0(Var_128, &VN_26);
                          Var_130 = (MR_Integer) ((MR_Unsigned) Base_16 + (MR_Unsigned) M_13);
                          mercury_drive__rd_4_p_0(Var_130, &VM_27);
                          Var_132 = (MR_Integer) 0;
                          mercury_drive__sh2_dmul_6_p_0(C_9, Var_132, VN_26, VM_27);
                          Var_136 = (MR_Integer) 21;
                          Var_134 = (MR_Integer) ((MR_Unsigned) Base_16 + (MR_Unsigned) Var_136);
                          mercury_drive__rd_4_p_0(Var_134, &Lo_28);
                          Var_139 = (MR_Integer) 21;
                          Var_137 = (MR_Integer) ((MR_Unsigned) Base_16 + (MR_Unsigned) Var_139);
                          mercury_drive__wr_4_p_0(Var_137, Lo_28);
                        }
                        else
                        {
                          succeeded = (K_14 == (MR_Integer) 2);
                          if (succeeded)
                          {
                            MR_Integer Var_149;
                            MR_Integer V_209;

                            succeeded = (M_13 == (MR_Integer) 0);
                            if (succeeded)
                            {
                              MR_Integer Var_140;
                              MR_Integer Var_142 = (MR_Integer) 22;

                              Var_140 = (MR_Integer) ((MR_Unsigned) Base_16 + (MR_Unsigned) Var_142);
                              mercury_drive__rd_4_p_0(Var_140, &V_209);
                            }
                            else
                            {
                              succeeded = (M_13 == (MR_Integer) 1);
                              if (succeeded)
                              {
                                MR_Integer Var_143;
                                MR_Integer Var_145 = (MR_Integer) 18;

                                Var_143 = (MR_Integer) ((MR_Unsigned) Base_16 + (MR_Unsigned) Var_145);
                                mercury_drive__rd_4_p_0(Var_143, &V_209);
                              }
                              else
                              {
                                succeeded = (M_13 == (MR_Integer) 2);
                                if (succeeded)
                                {
                                  MR_Integer Var_146;
                                  MR_Integer Var_148 = (MR_Integer) 19;

                                  Var_146 = (MR_Integer) ((MR_Unsigned) Base_16 + (MR_Unsigned) Var_148);
                                  mercury_drive__rd_4_p_0(Var_146, &V_209);
                                }
                                else
                                  V_209 = (MR_Integer) 0;
                              }
                            }
                            Var_149 = (MR_Integer) ((MR_Unsigned) Base_16 + (MR_Unsigned) N_12);
                            mercury_drive__wr_4_p_0(Var_149, V_209);
                          }
                          else
                          {
                            succeeded = (K_14 == (MR_Integer) 10);
                            if (succeeded)
                            {
                              MR_Integer Var_160;
                              MR_Integer V_210;

                              succeeded = (M_13 == (MR_Integer) 0);
                              if (succeeded)
                              {
                                MR_Integer Var_151;
                                MR_Integer Var_153 = (MR_Integer) 20;

                                Var_151 = (MR_Integer) ((MR_Unsigned) Base_16 + (MR_Unsigned) Var_153);
                                mercury_drive__rd_4_p_0(Var_151, &V_210);
                              }
                              else
                              {
                                succeeded = (M_13 == (MR_Integer) 1);
                                if (succeeded)
                                {
                                  MR_Integer Var_154;
                                  MR_Integer Var_156 = (MR_Integer) 21;

                                  Var_154 = (MR_Integer) ((MR_Unsigned) Base_16 + (MR_Unsigned) Var_156);
                                  mercury_drive__rd_4_p_0(Var_154, &V_210);
                                }
                                else
                                {
                                  succeeded = (M_13 == (MR_Integer) 2);
                                  if (succeeded)
                                  {
                                    MR_Integer Var_157;
                                    MR_Integer Var_159 = (MR_Integer) 17;

                                    Var_157 = (MR_Integer) ((MR_Unsigned) Base_16 + (MR_Unsigned) Var_159);
                                    mercury_drive__rd_4_p_0(Var_157, &V_210);
                                  }
                                  else
                                    V_210 = (MR_Integer) 0;
                                }
                              }
                              Var_160 = (MR_Integer) ((MR_Unsigned) Base_16 + (MR_Unsigned) N_12);
                              mercury_drive__wr_4_p_0(Var_160, V_210);
                            }
                            else
                            {
                              MR_Integer Var_162;
                              MR_Integer Var_163 = (MR_Integer) 61695;

                              Var_162 = (O_10 & Var_163);
                              succeeded = (Var_162 == (MR_Integer) 41);
                              if (succeeded)
                              {
                                MR_Integer Var_164;
                                MR_Integer Var_166 = (MR_Integer) 22;
                                MR_Integer Var_167;
                                MR_Integer Var_168;
                                MR_Integer Var_170;
                                MR_Integer SR_211;

                                Var_164 = (MR_Integer) ((MR_Unsigned) Base_16 + (MR_Unsigned) Var_166);
                                mercury_drive__rd_4_p_0(Var_164, &SR_211);
                                Var_167 = (MR_Integer) ((MR_Unsigned) Base_16 + (MR_Unsigned) N_12);
                                Var_170 = (MR_Integer) 1;
                                Var_168 = (SR_211 & Var_170);
                                mercury_drive__wr_4_p_0(Var_167, Var_168);
                              }
                              else
                              {
                                MR_Integer Var_171;
                                MR_Integer Var_172 = (MR_Integer) 61695;

                                Var_171 = (O_10 & Var_172);
                                succeeded = (Var_171 == (MR_Integer) 35);
                                if (succeeded)
                                {
                                  MR_Integer Var_173 = (MR_Integer) ((MR_Unsigned) Base_16 + (MR_Unsigned) N_12);
                                  MR_Integer Var_175;
                                  MR_Integer Var_176;
                                  MR_Integer Var_177;
                                  MR_Integer Var_178;
                                  MR_Integer Var_180;
                                  MR_Integer Var_182;
                                  MR_Integer Target_212;
                                  MR_Integer RN_213;

                                  mercury_drive__rd_4_p_0(Var_173, &RN_213);
                                  Var_177 = (MR_Integer) 4;
                                  Var_176 = (MR_Integer) ((MR_Unsigned) PC0_11 + (MR_Unsigned) Var_177);
                                  Var_175 = (MR_Integer) ((MR_Unsigned) Var_176 + (MR_Unsigned) RN_213);
                                  Var_178 = (MR_Integer) 4294967295;
                                  Target_212 = (Var_175 & Var_178);
                                  mercury_drive__sh2_slot_3_p_0(C_9);
                                  Var_182 = (MR_Integer) 16;
                                  Var_180 = (MR_Integer) ((MR_Unsigned) Base_16 + (MR_Unsigned) Var_182);
                                  mercury_drive__wr_4_p_0(Var_180, Target_212);
                                }
                                else
                                {
                                  MR_Integer Var_183;
                                  MR_Integer Var_184 = (MR_Integer) 61695;

                                  Var_183 = (O_10 & Var_184);
                                  succeeded = (Var_183 == (MR_Integer) 3);
                                  if (succeeded)
                                  {
                                    MR_Integer Var_185 = (MR_Integer) ((MR_Unsigned) Base_16 + (MR_Unsigned) N_12);
                                    MR_Integer Var_187;
                                    MR_Integer Var_188;
                                    MR_Integer Var_190;
                                    MR_Integer Var_191;
                                    MR_Integer Var_192;
                                    MR_Integer Var_193;
                                    MR_Integer Var_194;
                                    MR_Integer Var_195;
                                    MR_Integer Var_196;
                                    MR_Integer Var_197;
                                    MR_Integer Var_199;
                                    MR_Integer Var_201;
                                    MR_Integer Target_214;
                                    MR_Integer RN_215;

                                    mercury_drive__rd_4_p_0(Var_185, &RN_215);
                                    Var_190 = (MR_Integer) 17;
                                    Var_187 = (MR_Integer) ((MR_Unsigned) Base_16 + (MR_Unsigned) Var_190);
                                    Var_192 = (MR_Integer) 4;
                                    Var_191 = (MR_Integer) ((MR_Unsigned) PC0_11 + (MR_Unsigned) Var_192);
                                    Var_193 = (MR_Integer) 4294967295;
                                    Var_188 = (Var_191 & Var_193);
                                    mercury_drive__wr_4_p_0(Var_187, Var_188);
                                    Var_196 = (MR_Integer) 4;
                                    Var_195 = (MR_Integer) ((MR_Unsigned) PC0_11 + (MR_Unsigned) Var_196);
                                    Var_194 = (MR_Integer) ((MR_Unsigned) Var_195 + (MR_Unsigned) RN_215);
                                    Var_197 = (MR_Integer) 4294967295;
                                    Target_214 = (Var_194 & Var_197);
                                    mercury_drive__sh2_slot_3_p_0(C_9);
                                    Var_201 = (MR_Integer) 16;
                                    Var_199 = (MR_Integer) ((MR_Unsigned) Base_16 + (MR_Unsigned) Var_201);
                                    mercury_drive__wr_4_p_0(Var_199, Target_214);
                                  }
                                  else
                                    mercury_drive__sh2_fault_4_p_0(C_9, O_10);
                                }
                              }
                            }
                          }
                        }
                      }
                    }
                  }
                }
              }
            }
          }
        }
      }
    }
  }
}

static void MR_CALL 
mercury_drive__sh2_exec_c_6_p_0(
  MR_Integer C_7,
  MR_Integer O_8,
  MR_Integer PC0_9,
  MR_Integer N_10)
{
  {
    MR_bool succeeded;
    MR_Integer Base_12;
    MR_Integer Imm_13;
    MR_Integer Var_29;
    MR_Integer Var_30;

    Base_12 = mercury_drive__sh_1_f_0(C_7);
    Var_29 = (MR_Integer) 255;
    Imm_13 = (O_8 & Var_29);
    Var_30 = (MR_Integer) 3;
    succeeded = (N_10 < Var_30);
    if (succeeded)
    {
      MR_Integer S_14;
      MR_Integer GBR_15;
      MR_Integer R0_16;
      MR_Integer Var_31;
      MR_Integer Var_33;
      MR_Integer Var_34;
      MR_Integer Var_36;
      MR_Integer Var_37;
      MR_Integer Var_39;
      MR_Integer Var_40;
      MR_Integer Var_41;

      succeeded = (N_10 == (MR_Integer) 0);
      if (succeeded)
        S_14 = (MR_Integer) 1;
      else
      {
        succeeded = (N_10 == (MR_Integer) 1);
        if (succeeded)
          S_14 = (MR_Integer) 2;
        else
          S_14 = (MR_Integer) 4;
      }
      Var_33 = (MR_Integer) 18;
      Var_31 = (MR_Integer) ((MR_Unsigned) Base_12 + (MR_Unsigned) Var_33);
      mercury_drive__rd_4_p_0(Var_31, &GBR_15);
      Var_36 = (MR_Integer) 0;
      Var_34 = (MR_Integer) ((MR_Unsigned) Base_12 + (MR_Unsigned) Var_36);
      mercury_drive__rd_4_p_0(Var_34, &R0_16);
      Var_40 = (MR_Integer) ((MR_Unsigned) Imm_13 * (MR_Unsigned) S_14);
      Var_39 = (MR_Integer) ((MR_Unsigned) GBR_15 + (MR_Unsigned) Var_40);
      Var_41 = (MR_Integer) 4294967295;
      Var_37 = (Var_39 & Var_41);
      mercury_drive__sh2_write_6_p_0(C_7, Var_37, S_14, R0_16);
    }
    else
    {
      MR_Integer Var_42 = (MR_Integer) 4;
      MR_Integer Var_43;

      succeeded = (N_10 >= Var_42);
      if (succeeded)
      {
        Var_43 = (MR_Integer) 6;
        succeeded = (N_10 <= Var_43);
      }
      if (succeeded)
      {
        MR_Integer V_17;
        MR_Integer Var_44;
        MR_Integer Var_46;
        MR_Integer Var_47;
        MR_Integer Var_49;
        MR_Integer Var_50;
        MR_Integer Var_51;
        MR_Integer Var_52;
        MR_Integer Var_53;
        MR_Integer Var_55;
        MR_Integer S_174;
        MR_Integer GBR_175;

        succeeded = (N_10 == (MR_Integer) 4);
        if (succeeded)
          S_174 = (MR_Integer) 1;
        else
        {
          succeeded = (N_10 == (MR_Integer) 5);
          if (succeeded)
            S_174 = (MR_Integer) 2;
          else
            S_174 = (MR_Integer) 4;
        }
        Var_46 = (MR_Integer) 18;
        Var_44 = (MR_Integer) ((MR_Unsigned) Base_12 + (MR_Unsigned) Var_46);
        mercury_drive__rd_4_p_0(Var_44, &GBR_175);
        Var_50 = (MR_Integer) ((MR_Unsigned) Imm_13 * (MR_Unsigned) S_174);
        Var_49 = (MR_Integer) ((MR_Unsigned) GBR_175 + (MR_Unsigned) Var_50);
        Var_51 = (MR_Integer) 4294967295;
        Var_47 = (Var_49 & Var_51);
        mercury_drive__sh2_read_6_p_0(C_7, Var_47, S_174, &V_17);
        Var_55 = (MR_Integer) 0;
        Var_52 = (MR_Integer) ((MR_Unsigned) Base_12 + (MR_Unsigned) Var_55);
        succeeded = (S_174 == (MR_Integer) 4);
        if (succeeded)
          Var_53 = V_17;
        else
        {
          MR_Integer Var_56;
          MR_Integer Var_57;

          Var_56 = mercury_drive__signed_2_f_0(V_17, S_174);
          Var_57 = (MR_Integer) 4294967295;
          Var_53 = (Var_56 & Var_57);
        }
        mercury_drive__wr_4_p_0(Var_52, Var_53);
      }
      else
      {
        succeeded = (N_10 == (MR_Integer) 7);
        if (succeeded)
        {
          MR_Integer Var_58;
          MR_Integer Var_59;
          MR_Integer Var_61 = (MR_Integer) 0;
          MR_Integer Var_62;
          MR_Integer Var_63;
          MR_Integer Var_64;
          MR_Integer Var_65;
          MR_Integer Var_66;
          MR_Integer Var_67;
          MR_Integer Var_68;
          MR_Integer Var_69;

          Var_58 = (MR_Integer) ((MR_Unsigned) Base_12 + (MR_Unsigned) Var_61);
          Var_65 = (MR_Integer) 4294967292;
          Var_64 = (PC0_9 & Var_65);
          Var_66 = (MR_Integer) 4;
          Var_63 = (MR_Integer) ((MR_Unsigned) Var_64 + (MR_Unsigned) Var_66);
          Var_68 = (MR_Integer) 2;
          Var_67 = (Imm_13 << Var_68);
          Var_62 = (MR_Integer) ((MR_Unsigned) Var_63 + (MR_Unsigned) Var_67);
          Var_69 = (MR_Integer) 4294967295;
          Var_59 = (Var_62 & Var_69);
          mercury_drive__wr_4_p_0(Var_58, Var_59);
        }
        else
        {
          succeeded = (N_10 == (MR_Integer) 8);
          if (succeeded)
          {
            MR_Integer SR_18;
            MR_Integer Var_70;
            MR_Integer Var_72 = (MR_Integer) 0;
            MR_Integer Var_73;
            MR_Integer Var_75;
            MR_Integer Var_76;
            MR_Integer Var_77;
            MR_Integer Var_79;
            MR_Integer Var_80;
            MR_Integer Var_81;
            MR_Integer Var_82;
            MR_Integer Var_83;
            MR_Integer R0_176;
            MR_Integer Var_84;

            Var_70 = (MR_Integer) ((MR_Unsigned) Base_12 + (MR_Unsigned) Var_72);
            mercury_drive__rd_4_p_0(Var_70, &R0_176);
            Var_75 = (MR_Integer) 22;
            Var_73 = (MR_Integer) ((MR_Unsigned) Base_12 + (MR_Unsigned) Var_75);
            mercury_drive__rd_4_p_0(Var_73, &SR_18);
            Var_79 = (MR_Integer) 22;
            Var_76 = (MR_Integer) ((MR_Unsigned) Base_12 + (MR_Unsigned) Var_79);
            Var_82 = (MR_Integer) 1;
            Var_81 = ~(Var_82);
            Var_80 = (SR_18 & Var_81);
            Var_84 = (R0_176 & Imm_13);
            succeeded = (Var_84 == (MR_Integer) 0);
            if (succeeded)
              Var_83 = (MR_Integer) 1;
            else
              Var_83 = (MR_Integer) 0;
            Var_77 = (Var_80 | Var_83);
            mercury_drive__wr_4_p_0(Var_76, Var_77);
          }
          else
          {
            succeeded = (N_10 == (MR_Integer) 9);
            if (succeeded)
            {
              MR_Integer Var_85;
              MR_Integer Var_87 = (MR_Integer) 0;
              MR_Integer Var_88;
              MR_Integer Var_89;
              MR_Integer Var_91;
              MR_Integer R0_177;

              Var_85 = (MR_Integer) ((MR_Unsigned) Base_12 + (MR_Unsigned) Var_87);
              mercury_drive__rd_4_p_0(Var_85, &R0_177);
              Var_91 = (MR_Integer) 0;
              Var_88 = (MR_Integer) ((MR_Unsigned) Base_12 + (MR_Unsigned) Var_91);
              Var_89 = (R0_177 & Imm_13);
              mercury_drive__wr_4_p_0(Var_88, Var_89);
            }
            else
            {
              succeeded = (N_10 == (MR_Integer) 10);
              if (succeeded)
              {
                MR_Integer Var_92;
                MR_Integer Var_94 = (MR_Integer) 0;
                MR_Integer Var_95;
                MR_Integer Var_96;
                MR_Integer Var_98;
                MR_Integer R0_178;

                Var_92 = (MR_Integer) ((MR_Unsigned) Base_12 + (MR_Unsigned) Var_94);
                mercury_drive__rd_4_p_0(Var_92, &R0_178);
                Var_98 = (MR_Integer) 0;
                Var_95 = (MR_Integer) ((MR_Unsigned) Base_12 + (MR_Unsigned) Var_98);
                Var_96 = (R0_178 ^ Imm_13);
                mercury_drive__wr_4_p_0(Var_95, Var_96);
              }
              else
              {
                succeeded = (N_10 == (MR_Integer) 11);
                if (succeeded)
                {
                  MR_Integer Var_99;
                  MR_Integer Var_101 = (MR_Integer) 0;
                  MR_Integer Var_102;
                  MR_Integer Var_103;
                  MR_Integer Var_105;
                  MR_Integer R0_179;

                  Var_99 = (MR_Integer) ((MR_Unsigned) Base_12 + (MR_Unsigned) Var_101);
                  mercury_drive__rd_4_p_0(Var_99, &R0_179);
                  Var_105 = (MR_Integer) 0;
                  Var_102 = (MR_Integer) ((MR_Unsigned) Base_12 + (MR_Unsigned) Var_105);
                  Var_103 = (R0_179 | Imm_13);
                  mercury_drive__wr_4_p_0(Var_102, Var_103);
                }
                else
                {
                  MR_Integer Var_106 = (MR_Integer) 12;

                  succeeded = (N_10 >= Var_106);
                  if (succeeded)
                  {
                    MR_Integer Addr_19;
                    MR_Integer B_20;
                    MR_Integer Var_107;
                    MR_Integer Var_109 = (MR_Integer) 18;
                    MR_Integer Var_110;
                    MR_Integer Var_112;
                    MR_Integer Var_113;
                    MR_Integer Var_114;
                    MR_Integer Var_115;
                    MR_Integer GBR_182;
                    MR_Integer R0_183;

                    Var_107 = (MR_Integer) ((MR_Unsigned) Base_12 + (MR_Unsigned) Var_109);
                    mercury_drive__rd_4_p_0(Var_107, &GBR_182);
                    Var_112 = (MR_Integer) 0;
                    Var_110 = (MR_Integer) ((MR_Unsigned) Base_12 + (MR_Unsigned) Var_112);
                    mercury_drive__rd_4_p_0(Var_110, &R0_183);
                    Var_113 = (MR_Integer) ((MR_Unsigned) GBR_182 + (MR_Unsigned) R0_183);
                    Var_114 = (MR_Integer) 4294967295;
                    Addr_19 = (Var_113 & Var_114);
                    Var_115 = (MR_Integer) 1;
                    mercury_drive__sh2_read_6_p_0(C_7, Addr_19, Var_115, &B_20);
                    succeeded = (N_10 == (MR_Integer) 12);
                    if (succeeded)
                    {
                      MR_Integer Var_117;
                      MR_Integer Var_119 = (MR_Integer) 22;
                      MR_Integer Var_120;
                      MR_Integer Var_121;
                      MR_Integer Var_123;
                      MR_Integer Var_124;
                      MR_Integer Var_125;
                      MR_Integer Var_126;
                      MR_Integer Var_127;
                      MR_Integer SR_180;
                      MR_Integer Var_128;

                      Var_117 = (MR_Integer) ((MR_Unsigned) Base_12 + (MR_Unsigned) Var_119);
                      mercury_drive__rd_4_p_0(Var_117, &SR_180);
                      Var_123 = (MR_Integer) 22;
                      Var_120 = (MR_Integer) ((MR_Unsigned) Base_12 + (MR_Unsigned) Var_123);
                      Var_126 = (MR_Integer) 1;
                      Var_125 = ~(Var_126);
                      Var_124 = (SR_180 & Var_125);
                      Var_128 = (B_20 & Imm_13);
                      succeeded = (Var_128 == (MR_Integer) 0);
                      if (succeeded)
                        Var_127 = (MR_Integer) 1;
                      else
                        Var_127 = (MR_Integer) 0;
                      Var_121 = (Var_124 | Var_127);
                      mercury_drive__wr_4_p_0(Var_120, Var_121);
                    }
                    else
                    {
                      succeeded = (N_10 == (MR_Integer) 13);
                      if (succeeded)
                      {
                        MR_Integer Var_129 = (MR_Integer) 1;
                        MR_Integer Var_130 = (B_20 & Imm_13);

                        mercury_drive__sh2_write_6_p_0(C_7, Addr_19, Var_129, Var_130);
                      }
                      else
                      {
                        succeeded = (N_10 == (MR_Integer) 14);
                        if (succeeded)
                        {
                          MR_Integer Var_132 = (MR_Integer) 1;
                          MR_Integer Var_133 = (B_20 ^ Imm_13);

                          mercury_drive__sh2_write_6_p_0(C_7, Addr_19, Var_132, Var_133);
                        }
                        else
                        {
                          MR_Integer Var_135 = (MR_Integer) 1;
                          MR_Integer Var_136 = (B_20 | Imm_13);

                          mercury_drive__sh2_write_6_p_0(C_7, Addr_19, Var_135, Var_136);
                        }
                      }
                    }
                  }
                  else
                  {
                    succeeded = (N_10 == (MR_Integer) 3);
                    if (succeeded)
                    {
                      MR_Integer SP0_21;
                      MR_Integer PC_22;
                      MR_Integer VBR_23;
                      MR_Integer SP1_24;
                      MR_Integer SP2_25;
                      MR_Integer Handler_26;
                      MR_Integer Var_138;
                      MR_Integer Var_140 = (MR_Integer) 15;
                      MR_Integer Var_141;
                      MR_Integer Var_143;
                      MR_Integer Var_144;
                      MR_Integer Var_146;
                      MR_Integer Var_147;
                      MR_Integer Var_149;
                      MR_Integer Var_150;
                      MR_Integer Var_151;
                      MR_Integer Var_152;
                      MR_Integer Var_153;
                      MR_Integer Var_155;
                      MR_Integer Var_156;
                      MR_Integer Var_157;
                      MR_Integer Var_158;
                      MR_Integer Var_160;
                      MR_Integer Var_162;
                      MR_Integer Var_163;
                      MR_Integer Var_164;
                      MR_Integer Var_166;
                      MR_Integer Var_167;
                      MR_Integer Var_168;
                      MR_Integer Var_169;
                      MR_Integer Var_170;
                      MR_Integer Var_172;
                      MR_Integer SR_185;

                      Var_138 = (MR_Integer) ((MR_Unsigned) Base_12 + (MR_Unsigned) Var_140);
                      mercury_drive__rd_4_p_0(Var_138, &SP0_21);
                      Var_143 = (MR_Integer) 16;
                      Var_141 = (MR_Integer) ((MR_Unsigned) Base_12 + (MR_Unsigned) Var_143);
                      mercury_drive__rd_4_p_0(Var_141, &PC_22);
                      Var_146 = (MR_Integer) 22;
                      Var_144 = (MR_Integer) ((MR_Unsigned) Base_12 + (MR_Unsigned) Var_146);
                      mercury_drive__rd_4_p_0(Var_144, &SR_185);
                      Var_149 = (MR_Integer) 19;
                      Var_147 = (MR_Integer) ((MR_Unsigned) Base_12 + (MR_Unsigned) Var_149);
                      mercury_drive__rd_4_p_0(Var_147, &VBR_23);
                      Var_151 = (MR_Integer) 4;
                      Var_150 = (MR_Integer) ((MR_Unsigned) SP0_21 - (MR_Unsigned) Var_151);
                      Var_152 = (MR_Integer) 4294967295;
                      SP1_24 = (Var_150 & Var_152);
                      Var_153 = (MR_Integer) 4;
                      mercury_drive__sh2_write_6_p_0(C_7, SP1_24, Var_153, SR_185);
                      Var_156 = (MR_Integer) 4;
                      Var_155 = (MR_Integer) ((MR_Unsigned) SP1_24 - (MR_Unsigned) Var_156);
                      Var_157 = (MR_Integer) 4294967295;
                      SP2_25 = (Var_155 & Var_157);
                      Var_158 = (MR_Integer) 4;
                      mercury_drive__sh2_write_6_p_0(C_7, SP2_25, Var_158, PC_22);
                      Var_162 = (MR_Integer) 15;
                      Var_160 = (MR_Integer) ((MR_Unsigned) Base_12 + (MR_Unsigned) Var_162);
                      mercury_drive__wr_4_p_0(Var_160, SP2_25);
                      Var_168 = (MR_Integer) 4;
                      Var_167 = (MR_Integer) ((MR_Unsigned) Imm_13 * (MR_Unsigned) Var_168);
                      Var_166 = (MR_Integer) ((MR_Unsigned) VBR_23 + (MR_Unsigned) Var_167);
                      Var_169 = (MR_Integer) 4294967295;
                      Var_163 = (Var_166 & Var_169);
                      Var_164 = (MR_Integer) 4;
                      mercury_drive__sh2_read_6_p_0(C_7, Var_163, Var_164, &Handler_26);
                      Var_172 = (MR_Integer) 16;
                      Var_170 = (MR_Integer) ((MR_Unsigned) Base_12 + (MR_Unsigned) Var_172);
                      mercury_drive__wr_4_p_0(Var_170, Handler_26);
                    }
                    else
                      mercury_drive__sh2_fault_4_p_0(C_7, O_8);
                  }
                }
              }
            }
          }
        }
      }
    }
  }
}

static void MR_CALL 
mercury_drive__sh2_exec_6_6_p_0(
  MR_Integer C_7,
  MR_Integer N_8,
  MR_Integer M_9,
  MR_Integer K_10)
{
  {
    MR_bool succeeded;
    MR_Integer Base_12;
    MR_Integer Var_21;

    Base_12 = mercury_drive__sh_1_f_0(C_7);
    Var_21 = (MR_Integer) 3;
    succeeded = (K_10 < Var_21);
    if (succeeded)
    {
      MR_Integer S_13;
      MR_Integer RM_14;
      MR_Integer V_15;
      MR_Integer Var_22;
      MR_Integer Var_25;
      MR_Integer Var_26;

      succeeded = (K_10 == (MR_Integer) 0);
      if (succeeded)
        S_13 = (MR_Integer) 1;
      else
      {
        succeeded = (K_10 == (MR_Integer) 1);
        if (succeeded)
          S_13 = (MR_Integer) 2;
        else
          S_13 = (MR_Integer) 4;
      }
      Var_22 = (MR_Integer) ((MR_Unsigned) Base_12 + (MR_Unsigned) M_9);
      mercury_drive__rd_4_p_0(Var_22, &RM_14);
      mercury_drive__sh2_read_6_p_0(C_7, RM_14, S_13, &V_15);
      Var_25 = (MR_Integer) ((MR_Unsigned) Base_12 + (MR_Unsigned) N_8);
      succeeded = (S_13 == (MR_Integer) 4);
      if (succeeded)
        Var_26 = V_15;
      else
      {
        MR_Integer Var_28;
        MR_Integer Var_29;

        Var_28 = mercury_drive__signed_2_f_0(V_15, S_13);
        Var_29 = (MR_Integer) 4294967295;
        Var_26 = (Var_28 & Var_29);
      }
      mercury_drive__wr_4_p_0(Var_25, Var_26);
    }
    else
    {
      MR_Integer Var_30 = (MR_Integer) 4;
      MR_Integer Var_31;

      succeeded = (K_10 >= Var_30);
      if (succeeded)
      {
        Var_31 = (MR_Integer) 6;
        succeeded = (K_10 <= Var_31);
      }
      if (succeeded)
      {
        MR_Integer Var_32;
        MR_Integer Var_40;
        MR_Integer Var_41;
        MR_Integer S_144;
        MR_Integer RM_145;
        MR_Integer V_146;

        succeeded = (K_10 == (MR_Integer) 4);
        if (succeeded)
          S_144 = (MR_Integer) 1;
        else
        {
          succeeded = (K_10 == (MR_Integer) 5);
          if (succeeded)
            S_144 = (MR_Integer) 2;
          else
            S_144 = (MR_Integer) 4;
        }
        Var_32 = (MR_Integer) ((MR_Unsigned) Base_12 + (MR_Unsigned) M_9);
        mercury_drive__rd_4_p_0(Var_32, &RM_145);
        mercury_drive__sh2_read_6_p_0(C_7, RM_145, S_144, &V_146);
        succeeded = (N_8 != M_9);
        if (succeeded)
        {
          MR_Integer Var_35 = (MR_Integer) ((MR_Unsigned) Base_12 + (MR_Unsigned) M_9);
          MR_Integer Var_36;
          MR_Integer Var_38 = (MR_Integer) ((MR_Unsigned) RM_145 + (MR_Unsigned) S_144);
          MR_Integer Var_39 = (MR_Integer) 4294967295;

          Var_36 = (Var_38 & Var_39);
          mercury_drive__wr_4_p_0(Var_35, Var_36);
        }
        Var_40 = (MR_Integer) ((MR_Unsigned) Base_12 + (MR_Unsigned) N_8);
        succeeded = (S_144 == (MR_Integer) 4);
        if (succeeded)
          Var_41 = V_146;
        else
        {
          MR_Integer Var_43;
          MR_Integer Var_44;

          Var_43 = mercury_drive__signed_2_f_0(V_146, S_144);
          Var_44 = (MR_Integer) 4294967295;
          Var_41 = (Var_43 & Var_44);
        }
        mercury_drive__wr_4_p_0(Var_40, Var_41);
      }
      else
      {
        succeeded = (K_10 == (MR_Integer) 3);
        if (succeeded)
        {
          MR_Integer Var_45 = (MR_Integer) ((MR_Unsigned) Base_12 + (MR_Unsigned) M_9);
          MR_Integer Var_47;
          MR_Integer RM_147;

          mercury_drive__rd_4_p_0(Var_45, &RM_147);
          Var_47 = (MR_Integer) ((MR_Unsigned) Base_12 + (MR_Unsigned) N_8);
          mercury_drive__wr_4_p_0(Var_47, RM_147);
        }
        else
        {
          succeeded = (K_10 == (MR_Integer) 7);
          if (succeeded)
          {
            MR_Integer Var_49 = (MR_Integer) ((MR_Unsigned) Base_12 + (MR_Unsigned) M_9);
            MR_Integer Var_51;
            MR_Integer Var_52;
            MR_Integer Var_54;
            MR_Integer Var_55;
            MR_Integer RM_148;

            mercury_drive__rd_4_p_0(Var_49, &RM_148);
            Var_51 = (MR_Integer) ((MR_Unsigned) Base_12 + (MR_Unsigned) N_8);
            Var_54 = ~(RM_148);
            Var_55 = (MR_Integer) 4294967295;
            Var_52 = (Var_54 & Var_55);
            mercury_drive__wr_4_p_0(Var_51, Var_52);
          }
          else
          {
            succeeded = (K_10 == (MR_Integer) 8);
            if (succeeded)
            {
              MR_Integer Var_56 = (MR_Integer) ((MR_Unsigned) Base_12 + (MR_Unsigned) M_9);
              MR_Integer Var_58;
              MR_Integer Var_59;
              MR_Integer Var_61;
              MR_Integer Var_62;
              MR_Integer Var_63;
              MR_Integer Var_64;
              MR_Integer Var_65;
              MR_Integer Var_66;
              MR_Integer Var_67;
              MR_Integer Var_68;
              MR_Integer Var_69;
              MR_Integer Var_70;
              MR_Integer Var_71;
              MR_Integer RM_149;

              mercury_drive__rd_4_p_0(Var_56, &RM_149);
              Var_58 = (MR_Integer) ((MR_Unsigned) Base_12 + (MR_Unsigned) N_8);
              Var_63 = (MR_Integer) 4294901760;
              Var_62 = (RM_149 & Var_63);
              Var_66 = (MR_Integer) 255;
              Var_65 = (RM_149 & Var_66);
              Var_67 = (MR_Integer) 8;
              Var_64 = (Var_65 << Var_67);
              Var_61 = (Var_62 | Var_64);
              Var_70 = (MR_Integer) 8;
              Var_69 = (RM_149 >> Var_70);
              Var_71 = (MR_Integer) 255;
              Var_68 = (Var_69 & Var_71);
              Var_59 = (Var_61 | Var_68);
              mercury_drive__wr_4_p_0(Var_58, Var_59);
            }
            else
            {
              succeeded = (K_10 == (MR_Integer) 9);
              if (succeeded)
              {
                MR_Integer Var_72 = (MR_Integer) ((MR_Unsigned) Base_12 + (MR_Unsigned) M_9);
                MR_Integer Var_74;
                MR_Integer Var_75;
                MR_Integer Var_77;
                MR_Integer Var_78;
                MR_Integer Var_79;
                MR_Integer Var_80;
                MR_Integer Var_81;
                MR_Integer Var_82;
                MR_Integer Var_83;
                MR_Integer Var_84;
                MR_Integer Var_85;
                MR_Integer Var_86;
                MR_Integer RM_150;

                mercury_drive__rd_4_p_0(Var_72, &RM_150);
                Var_74 = (MR_Integer) ((MR_Unsigned) Base_12 + (MR_Unsigned) N_8);
                Var_80 = (MR_Integer) 65535;
                Var_79 = (RM_150 & Var_80);
                Var_81 = (MR_Integer) 16;
                Var_78 = (Var_79 << Var_81);
                Var_84 = (MR_Integer) 16;
                Var_83 = (RM_150 >> Var_84);
                Var_85 = (MR_Integer) 65535;
                Var_82 = (Var_83 & Var_85);
                Var_77 = (Var_78 | Var_82);
                Var_86 = (MR_Integer) 4294967295;
                Var_75 = (Var_77 & Var_86);
                mercury_drive__wr_4_p_0(Var_74, Var_75);
              }
              else
              {
                succeeded = (K_10 == (MR_Integer) 10);
                if (succeeded)
                {
                  MR_Integer SR_16;
                  MR_Integer Cin_17;
                  MR_Integer B_18;
                  MR_Integer Var_87 = (MR_Integer) ((MR_Unsigned) Base_12 + (MR_Unsigned) M_9);
                  MR_Integer Var_89;
                  MR_Integer Var_91;
                  MR_Integer Var_92;
                  MR_Integer Var_94;
                  MR_Integer Var_95;
                  MR_Integer Var_97;
                  MR_Integer Var_98;
                  MR_Integer Var_99;
                  MR_Integer Var_100;
                  MR_Integer Var_101;
                  MR_Integer Var_102;
                  MR_Integer Var_104;
                  MR_Integer Var_105;
                  MR_Integer Var_106;
                  MR_Integer Var_107;
                  MR_Integer RM_151;
                  MR_Integer Var_93;

                  mercury_drive__rd_4_p_0(Var_87, &RM_151);
                  Var_91 = (MR_Integer) 22;
                  Var_89 = (MR_Integer) ((MR_Unsigned) Base_12 + (MR_Unsigned) Var_91);
                  mercury_drive__rd_4_p_0(Var_89, &SR_16);
                  Var_92 = (MR_Integer) 1;
                  Cin_17 = (SR_16 & Var_92);
                  Var_93 = (RM_151 | Cin_17);
                  succeeded = (Var_93 != (MR_Integer) 0);
                  if (succeeded)
                    B_18 = (MR_Integer) 1;
                  else
                    B_18 = (MR_Integer) 0;
                  Var_94 = (MR_Integer) ((MR_Unsigned) Base_12 + (MR_Unsigned) N_8);
                  Var_99 = (MR_Integer) 0;
                  Var_98 = (MR_Integer) ((MR_Unsigned) Var_99 - (MR_Unsigned) RM_151);
                  Var_97 = (MR_Integer) ((MR_Unsigned) Var_98 - (MR_Unsigned) Cin_17);
                  Var_100 = (MR_Integer) 4294967295;
                  Var_95 = (Var_97 & Var_100);
                  mercury_drive__wr_4_p_0(Var_94, Var_95);
                  Var_104 = (MR_Integer) 22;
                  Var_101 = (MR_Integer) ((MR_Unsigned) Base_12 + (MR_Unsigned) Var_104);
                  Var_107 = (MR_Integer) 1;
                  Var_106 = ~(Var_107);
                  Var_105 = (SR_16 & Var_106);
                  Var_102 = (Var_105 | B_18);
                  mercury_drive__wr_4_p_0(Var_101, Var_102);
                }
                else
                {
                  succeeded = (K_10 == (MR_Integer) 11);
                  if (succeeded)
                  {
                    MR_Integer Var_108 = (MR_Integer) ((MR_Unsigned) Base_12 + (MR_Unsigned) M_9);
                    MR_Integer Var_110;
                    MR_Integer Var_111;
                    MR_Integer Var_113;
                    MR_Integer Var_114;
                    MR_Integer Var_115;
                    MR_Integer RM_152;

                    mercury_drive__rd_4_p_0(Var_108, &RM_152);
                    Var_110 = (MR_Integer) ((MR_Unsigned) Base_12 + (MR_Unsigned) N_8);
                    Var_114 = (MR_Integer) 0;
                    Var_113 = (MR_Integer) ((MR_Unsigned) Var_114 - (MR_Unsigned) RM_152);
                    Var_115 = (MR_Integer) 4294967295;
                    Var_111 = (Var_113 & Var_115);
                    mercury_drive__wr_4_p_0(Var_110, Var_111);
                  }
                  else
                  {
                    succeeded = (K_10 == (MR_Integer) 12);
                    if (succeeded)
                    {
                      MR_Integer Var_116 = (MR_Integer) ((MR_Unsigned) Base_12 + (MR_Unsigned) M_9);
                      MR_Integer Var_118;
                      MR_Integer Var_119;
                      MR_Integer Var_121;
                      MR_Integer RM_153;

                      mercury_drive__rd_4_p_0(Var_116, &RM_153);
                      Var_118 = (MR_Integer) ((MR_Unsigned) Base_12 + (MR_Unsigned) N_8);
                      Var_121 = (MR_Integer) 255;
                      Var_119 = (RM_153 & Var_121);
                      mercury_drive__wr_4_p_0(Var_118, Var_119);
                    }
                    else
                    {
                      succeeded = (K_10 == (MR_Integer) 13);
                      if (succeeded)
                      {
                        MR_Integer Var_122 = (MR_Integer) ((MR_Unsigned) Base_12 + (MR_Unsigned) M_9);
                        MR_Integer Var_124;
                        MR_Integer Var_125;
                        MR_Integer Var_127;
                        MR_Integer RM_154;

                        mercury_drive__rd_4_p_0(Var_122, &RM_154);
                        Var_124 = (MR_Integer) ((MR_Unsigned) Base_12 + (MR_Unsigned) N_8);
                        Var_127 = (MR_Integer) 65535;
                        Var_125 = (RM_154 & Var_127);
                        mercury_drive__wr_4_p_0(Var_124, Var_125);
                      }
                      else
                      {
                        succeeded = (K_10 == (MR_Integer) 14);
                        if (succeeded)
                        {
                          MR_Integer Var_128 = (MR_Integer) ((MR_Unsigned) Base_12 + (MR_Unsigned) M_9);
                          MR_Integer Var_130;
                          MR_Integer Var_131;
                          MR_Integer Var_133;
                          MR_Integer Var_134;
                          MR_Integer Var_135;
                          MR_Integer RM_155;

                          mercury_drive__rd_4_p_0(Var_128, &RM_155);
                          Var_130 = (MR_Integer) ((MR_Unsigned) Base_12 + (MR_Unsigned) N_8);
                          Var_134 = (MR_Integer) 1;
                          Var_133 = mercury_drive__signed_2_f_0(RM_155, Var_134);
                          Var_135 = (MR_Integer) 4294967295;
                          Var_131 = (Var_133 & Var_135);
                          mercury_drive__wr_4_p_0(Var_130, Var_131);
                        }
                        else
                        {
                          MR_Integer Var_136 = (MR_Integer) ((MR_Unsigned) Base_12 + (MR_Unsigned) M_9);
                          MR_Integer Var_138;
                          MR_Integer Var_139;
                          MR_Integer Var_141;
                          MR_Integer Var_142;
                          MR_Integer Var_143;
                          MR_Integer RM_156;

                          mercury_drive__rd_4_p_0(Var_136, &RM_156);
                          Var_138 = (MR_Integer) ((MR_Unsigned) Base_12 + (MR_Unsigned) N_8);
                          Var_142 = (MR_Integer) 2;
                          Var_141 = mercury_drive__signed_2_f_0(RM_156, Var_142);
                          Var_143 = (MR_Integer) 4294967295;
                          Var_139 = (Var_141 & Var_143);
                          mercury_drive__wr_4_p_0(Var_138, Var_139);
                        }
                      }
                    }
                  }
                }
              }
            }
          }
        }
      }
    }
  }
}

static void MR_CALL 
mercury_drive__sh2_exec_3_7_p_0(
  MR_Integer C_8,
  MR_Integer O_9,
  MR_Integer N_10,
  MR_Integer M_11,
  MR_Integer K_12)
{
  {
    MR_bool succeeded;
    MR_Integer Base_14;
    MR_Integer RN_15;
    MR_Integer RM_16;
    MR_Integer Var_28;
    MR_Integer Var_30;

    Base_14 = mercury_drive__sh_1_f_0(C_8);
    Var_28 = (MR_Integer) ((MR_Unsigned) Base_14 + (MR_Unsigned) N_10);
    mercury_drive__rd_4_p_0(Var_28, &RN_15);
    Var_30 = (MR_Integer) ((MR_Unsigned) Base_14 + (MR_Unsigned) M_11);
    mercury_drive__rd_4_p_0(Var_30, &RM_16);
    if ((((MR_Unsigned) K_12) <= ((MR_Unsigned) 7)))
      if (((MR_Unsigned) 205U & (((MR_Integer) 1 << K_12))))
        succeeded = MR_TRUE;
      else
        succeeded = MR_FALSE;
    else
      succeeded = MR_FALSE;
    if (succeeded)
    {
      MR_Integer SR_17;
      MR_Integer T_18;
      MR_Integer Var_32;
      MR_Integer Var_34 = (MR_Integer) 22;
      MR_Integer Var_43;
      MR_Integer Var_44;
      MR_Integer Var_46;
      MR_Integer Var_47;
      MR_Integer Var_48;
      MR_Integer Var_49;

      Var_32 = (MR_Integer) ((MR_Unsigned) Base_14 + (MR_Unsigned) Var_34);
      mercury_drive__rd_4_p_0(Var_32, &SR_17);
      succeeded = (K_12 == (MR_Integer) 0);
      if (succeeded)
      {
        succeeded = (RN_15 == RM_16);
        if (succeeded)
          T_18 = (MR_Integer) 1;
        else
          T_18 = (MR_Integer) 0;
      }
      else
      {
        succeeded = (K_12 == (MR_Integer) 2);
        if (succeeded)
        {
          succeeded = (RN_15 >= RM_16);
          if (succeeded)
            T_18 = (MR_Integer) 1;
          else
            T_18 = (MR_Integer) 0;
        }
        else
        {
          succeeded = (K_12 == (MR_Integer) 3);
          if (succeeded)
          {
            MR_Integer Var_35;
            MR_Integer Var_36;
            MR_Integer Var_37 = (MR_Integer) 4;
            MR_Integer Var_38;

            Var_35 = mercury_drive__signed_2_f_0(RN_15, Var_37);
            Var_38 = (MR_Integer) 4;
            Var_36 = mercury_drive__signed_2_f_0(RM_16, Var_38);
            succeeded = (Var_35 >= Var_36);
            if (succeeded)
              T_18 = (MR_Integer) 1;
            else
              T_18 = (MR_Integer) 0;
          }
          else
          {
            succeeded = (K_12 == (MR_Integer) 6);
            if (succeeded)
            {
              succeeded = (RN_15 > RM_16);
              if (succeeded)
                T_18 = (MR_Integer) 1;
              else
                T_18 = (MR_Integer) 0;
            }
            else
            {
              MR_Integer Var_39;
              MR_Integer Var_40;
              MR_Integer Var_41 = (MR_Integer) 4;
              MR_Integer Var_42;

              Var_39 = mercury_drive__signed_2_f_0(RN_15, Var_41);
              Var_42 = (MR_Integer) 4;
              Var_40 = mercury_drive__signed_2_f_0(RM_16, Var_42);
              succeeded = (Var_39 > Var_40);
              if (succeeded)
                T_18 = (MR_Integer) 1;
              else
                T_18 = (MR_Integer) 0;
            }
          }
        }
      }
      Var_46 = (MR_Integer) 22;
      Var_43 = (MR_Integer) ((MR_Unsigned) Base_14 + (MR_Unsigned) Var_46);
      Var_49 = (MR_Integer) 1;
      Var_48 = ~(Var_49);
      Var_47 = (SR_17 & Var_48);
      Var_44 = (Var_47 | T_18);
      mercury_drive__wr_4_p_0(Var_43, Var_44);
    }
    else
    {
      succeeded = (K_12 == (MR_Integer) 4);
      if (succeeded)
        mercury_drive__sh2_div1_5_p_0(C_8, N_10, M_11);
      else
      {
        succeeded = (K_12 == (MR_Integer) 5);
        if (succeeded)
        {
          MR_Integer Var_51 = (MR_Integer) 0;

          mercury_drive__sh2_dmul_6_p_0(C_8, Var_51, RM_16, RN_15);
        }
        else
        {
          succeeded = (K_12 == (MR_Integer) 13);
          if (succeeded)
          {
            MR_Integer Var_53 = (MR_Integer) 1;

            mercury_drive__sh2_dmul_6_p_0(C_8, Var_53, RM_16, RN_15);
          }
          else
          {
            succeeded = (K_12 == (MR_Integer) 12);
            if (succeeded)
            {
              MR_Integer Var_55 = (MR_Integer) ((MR_Unsigned) Base_14 + (MR_Unsigned) N_10);
              MR_Integer Var_56;
              MR_Integer Var_58 = (MR_Integer) ((MR_Unsigned) RN_15 + (MR_Unsigned) RM_16);
              MR_Integer Var_59 = (MR_Integer) 4294967295;

              Var_56 = (Var_58 & Var_59);
              mercury_drive__wr_4_p_0(Var_55, Var_56);
            }
            else
            {
              succeeded = (K_12 == (MR_Integer) 14);
              if (succeeded)
              {
                MR_Integer Sum_19;
                MR_Integer Var_60;
                MR_Integer Var_62 = (MR_Integer) 22;
                MR_Integer Var_63;
                MR_Integer Var_64;
                MR_Integer Var_65;
                MR_Integer Var_66;
                MR_Integer Var_67;
                MR_Integer Var_69;
                MR_Integer Var_70;
                MR_Integer Var_71;
                MR_Integer Var_73;
                MR_Integer Var_74;
                MR_Integer Var_75;
                MR_Integer Var_76;
                MR_Integer Var_77;
                MR_Integer SR_139;
                MR_Integer Var_78;

                Var_60 = (MR_Integer) ((MR_Unsigned) Base_14 + (MR_Unsigned) Var_62);
                mercury_drive__rd_4_p_0(Var_60, &SR_139);
                Var_63 = (MR_Integer) ((MR_Unsigned) RN_15 + (MR_Unsigned) RM_16);
                Var_65 = (MR_Integer) 1;
                Var_64 = (SR_139 & Var_65);
                Sum_19 = (MR_Integer) ((MR_Unsigned) Var_63 + (MR_Unsigned) Var_64);
                Var_66 = (MR_Integer) ((MR_Unsigned) Base_14 + (MR_Unsigned) N_10);
                Var_69 = (MR_Integer) 4294967295;
                Var_67 = (Sum_19 & Var_69);
                mercury_drive__wr_4_p_0(Var_66, Var_67);
                Var_73 = (MR_Integer) 22;
                Var_70 = (MR_Integer) ((MR_Unsigned) Base_14 + (MR_Unsigned) Var_73);
                Var_76 = (MR_Integer) 1;
                Var_75 = ~(Var_76);
                Var_74 = (SR_139 & Var_75);
                Var_78 = (MR_Integer) 4294967295;
                succeeded = (Sum_19 > Var_78);
                if (succeeded)
                  Var_77 = (MR_Integer) 1;
                else
                  Var_77 = (MR_Integer) 0;
                Var_71 = (Var_74 | Var_77);
                mercury_drive__wr_4_p_0(Var_70, Var_71);
              }
              else
              {
                succeeded = (K_12 == (MR_Integer) 15);
                if (succeeded)
                {
                  MR_Integer S1_20;
                  MR_Integer S2_21;
                  MR_Integer Res_22;
                  MR_Integer Ov_23;
                  MR_Integer Var_79 = (MR_Integer) 4;
                  MR_Integer Var_80;
                  MR_Integer Var_83;
                  MR_Integer Var_84;
                  MR_Integer Var_86;
                  MR_Integer Var_87;
                  MR_Integer Var_89;
                  MR_Integer Var_90;
                  MR_Integer Var_91;
                  MR_Integer Var_93;
                  MR_Integer Var_94;
                  MR_Integer Var_95;
                  MR_Integer Var_96;
                  MR_Integer SR_140;

                  S1_20 = mercury_drive__signed_2_f_0(RN_15, Var_79);
                  Var_80 = (MR_Integer) 4;
                  S2_21 = mercury_drive__signed_2_f_0(RM_16, Var_80);
                  Res_22 = (MR_Integer) ((MR_Unsigned) S1_20 + (MR_Unsigned) S2_21);
                  {
                    MR_Integer Var_82 = (-(MR_Integer) 2147483647 - 1);

                    succeeded = (Res_22 < Var_82);
                  }
                  if (!(succeeded))
                  {
                    MR_Integer Var_81 = (MR_Integer) 2147483647;

                    succeeded = (Res_22 > Var_81);
                  }
                  if (succeeded)
                    Ov_23 = (MR_Integer) 1;
                  else
                    Ov_23 = (MR_Integer) 0;
                  Var_83 = (MR_Integer) ((MR_Unsigned) Base_14 + (MR_Unsigned) N_10);
                  Var_86 = (MR_Integer) 4294967295;
                  Var_84 = (Res_22 & Var_86);
                  mercury_drive__wr_4_p_0(Var_83, Var_84);
                  Var_89 = (MR_Integer) 22;
                  Var_87 = (MR_Integer) ((MR_Unsigned) Base_14 + (MR_Unsigned) Var_89);
                  mercury_drive__rd_4_p_0(Var_87, &SR_140);
                  Var_93 = (MR_Integer) 22;
                  Var_90 = (MR_Integer) ((MR_Unsigned) Base_14 + (MR_Unsigned) Var_93);
                  Var_96 = (MR_Integer) 1;
                  Var_95 = ~(Var_96);
                  Var_94 = (SR_140 & Var_95);
                  Var_91 = (Var_94 | Ov_23);
                  mercury_drive__wr_4_p_0(Var_90, Var_91);
                }
                else
                {
                  succeeded = (K_12 == (MR_Integer) 8);
                  if (succeeded)
                  {
                    MR_Integer Var_97 = (MR_Integer) ((MR_Unsigned) Base_14 + (MR_Unsigned) N_10);
                    MR_Integer Var_98;
                    MR_Integer Var_100 = (MR_Integer) ((MR_Unsigned) RN_15 - (MR_Unsigned) RM_16);
                    MR_Integer Var_101 = (MR_Integer) 4294967295;

                    Var_98 = (Var_100 & Var_101);
                    mercury_drive__wr_4_p_0(Var_97, Var_98);
                  }
                  else
                  {
                    succeeded = (K_12 == (MR_Integer) 10);
                    if (succeeded)
                    {
                      MR_Integer Cin_24;
                      MR_Integer Borrow_25;
                      MR_Integer Var_102;
                      MR_Integer Var_104 = (MR_Integer) 22;
                      MR_Integer Var_105;
                      MR_Integer Var_107;
                      MR_Integer Var_108;
                      MR_Integer Var_110;
                      MR_Integer Var_111;
                      MR_Integer Var_112;
                      MR_Integer Var_113;
                      MR_Integer Var_114;
                      MR_Integer Var_116;
                      MR_Integer Var_117;
                      MR_Integer Var_118;
                      MR_Integer Var_119;
                      MR_Integer SR_141;
                      MR_Integer Var_106;

                      Var_102 = (MR_Integer) ((MR_Unsigned) Base_14 + (MR_Unsigned) Var_104);
                      mercury_drive__rd_4_p_0(Var_102, &SR_141);
                      Var_105 = (MR_Integer) 1;
                      Cin_24 = (SR_141 & Var_105);
                      Var_106 = (MR_Integer) ((MR_Unsigned) RM_16 + (MR_Unsigned) Cin_24);
                      succeeded = (RN_15 < Var_106);
                      if (succeeded)
                        Borrow_25 = (MR_Integer) 1;
                      else
                        Borrow_25 = (MR_Integer) 0;
                      Var_107 = (MR_Integer) ((MR_Unsigned) Base_14 + (MR_Unsigned) N_10);
                      Var_111 = (MR_Integer) ((MR_Unsigned) RN_15 - (MR_Unsigned) RM_16);
                      Var_110 = (MR_Integer) ((MR_Unsigned) Var_111 - (MR_Unsigned) Cin_24);
                      Var_112 = (MR_Integer) 4294967295;
                      Var_108 = (Var_110 & Var_112);
                      mercury_drive__wr_4_p_0(Var_107, Var_108);
                      Var_116 = (MR_Integer) 22;
                      Var_113 = (MR_Integer) ((MR_Unsigned) Base_14 + (MR_Unsigned) Var_116);
                      Var_119 = (MR_Integer) 1;
                      Var_118 = ~(Var_119);
                      Var_117 = (SR_141 & Var_118);
                      Var_114 = (Var_117 | Borrow_25);
                      mercury_drive__wr_4_p_0(Var_113, Var_114);
                    }
                    else
                    {
                      succeeded = (K_12 == (MR_Integer) 11);
                      if (succeeded)
                      {
                        MR_Integer Var_120 = (MR_Integer) 4;
                        MR_Integer Var_121;
                        MR_Integer Var_124;
                        MR_Integer Var_125;
                        MR_Integer Var_127;
                        MR_Integer Var_128;
                        MR_Integer Var_130;
                        MR_Integer Var_131;
                        MR_Integer Var_132;
                        MR_Integer Var_134;
                        MR_Integer Var_135;
                        MR_Integer Var_136;
                        MR_Integer Var_137;
                        MR_Integer SR_142;
                        MR_Integer S1_143;
                        MR_Integer S2_144;
                        MR_Integer Res_145;
                        MR_Integer Ov_146;

                        S1_143 = mercury_drive__signed_2_f_0(RN_15, Var_120);
                        Var_121 = (MR_Integer) 4;
                        S2_144 = mercury_drive__signed_2_f_0(RM_16, Var_121);
                        Res_145 = (MR_Integer) ((MR_Unsigned) S1_143 - (MR_Unsigned) S2_144);
                        {
                          MR_Integer Var_123 = (-(MR_Integer) 2147483647 - 1);

                          succeeded = (Res_145 < Var_123);
                        }
                        if (!(succeeded))
                        {
                          MR_Integer Var_122 = (MR_Integer) 2147483647;

                          succeeded = (Res_145 > Var_122);
                        }
                        if (succeeded)
                          Ov_146 = (MR_Integer) 1;
                        else
                          Ov_146 = (MR_Integer) 0;
                        Var_124 = (MR_Integer) ((MR_Unsigned) Base_14 + (MR_Unsigned) N_10);
                        Var_127 = (MR_Integer) 4294967295;
                        Var_125 = (Res_145 & Var_127);
                        mercury_drive__wr_4_p_0(Var_124, Var_125);
                        Var_130 = (MR_Integer) 22;
                        Var_128 = (MR_Integer) ((MR_Unsigned) Base_14 + (MR_Unsigned) Var_130);
                        mercury_drive__rd_4_p_0(Var_128, &SR_142);
                        Var_134 = (MR_Integer) 22;
                        Var_131 = (MR_Integer) ((MR_Unsigned) Base_14 + (MR_Unsigned) Var_134);
                        Var_137 = (MR_Integer) 1;
                        Var_136 = ~(Var_137);
                        Var_135 = (SR_142 & Var_136);
                        Var_132 = (Var_135 | Ov_146);
                        mercury_drive__wr_4_p_0(Var_131, Var_132);
                      }
                      else
                        mercury_drive__sh2_fault_4_p_0(C_8, O_9);
                    }
                  }
                }
              }
            }
          }
        }
      }
    }
  }
}

static void MR_CALL 
mercury_drive__sh2_div1_5_p_0(
  MR_Integer C_6,
  MR_Integer N_7,
  MR_Integer M_8)
{
  {
    MR_bool succeeded;
    MR_Integer Base_10;
    MR_Integer RN0_11;
    MR_Integer RM_12;
    MR_Integer SR_13;
    MR_Integer OldQ_14;
    MR_Integer MBit_15;
    MR_Integer T0_16;
    MR_Integer Q0_17;
    MR_Integer RN1_18;
    MR_Integer RN2_19;
    MR_Integer Q1_21;
    MR_Integer T1_22;
    MR_Integer Var_25;
    MR_Integer Var_27;
    MR_Integer Var_29;
    MR_Integer Var_31;
    MR_Integer Var_32;
    MR_Integer Var_33;
    MR_Integer Var_34;
    MR_Integer Var_35;
    MR_Integer Var_36;
    MR_Integer Var_37;
    MR_Integer Var_38;
    MR_Integer Var_39;
    MR_Integer Var_40;
    MR_Integer Var_41;
    MR_Integer Var_42;
    MR_Integer Var_43;
    MR_Integer Var_44;
    MR_Integer Var_45;
    MR_Integer Var_56;
    MR_Integer Var_58;
    MR_Integer Var_59;
    MR_Integer Var_61;
    MR_Integer Var_62;
    MR_Integer Var_63;
    MR_Integer Var_64;
    MR_Integer Var_65;
    MR_Integer Var_66;
    MR_Integer Var_67;
    MR_Integer Var_70 = (MR_Integer) 299264;
    MR_Integer Var_71;
    MR_Integer Var_72 = (MR_Integer) 64;

    Var_71 = (MR_Integer) ((MR_Unsigned) C_6 * (MR_Unsigned) Var_72);
    Base_10 = (MR_Integer) ((MR_Unsigned) Var_70 + (MR_Unsigned) Var_71);
    Var_25 = (MR_Integer) ((MR_Unsigned) Base_10 + (MR_Unsigned) N_7);
{
#define MR_PROC_LABEL mercury_drive__sh2_div1_5_p_0

	MR_Integer I;
	MR_Integer V;
	MR_Word IO0;
	MR_Word IO;

	I = Var_25 ;
	IO0 = (MR_Word)(MR_Integer) 0 ;
		{
V = md_cells[(unsigned) I]; IO = IO0;

		;}
#undef MR_PROC_LABEL
	 RN0_11  = V;
}
    Var_27 = (MR_Integer) ((MR_Unsigned) Base_10 + (MR_Unsigned) M_8);
{
#define MR_PROC_LABEL mercury_drive__sh2_div1_5_p_0

	MR_Integer I;
	MR_Integer V;
	MR_Word IO0;
	MR_Word IO;

	I = Var_27 ;
	IO0 = (MR_Word)(MR_Integer) 0 ;
		{
V = md_cells[(unsigned) I]; IO = IO0;

		;}
#undef MR_PROC_LABEL
	 RM_12  = V;
}
    Var_31 = (MR_Integer) 22;
    Var_29 = (MR_Integer) ((MR_Unsigned) Base_10 + (MR_Unsigned) Var_31);
{
#define MR_PROC_LABEL mercury_drive__sh2_div1_5_p_0

	MR_Integer I;
	MR_Integer V;
	MR_Word IO0;
	MR_Word IO;

	I = Var_29 ;
	IO0 = (MR_Word)(MR_Integer) 0 ;
		{
V = md_cells[(unsigned) I]; IO = IO0;

		;}
#undef MR_PROC_LABEL
	 SR_13  = V;
}
    Var_33 = (MR_Integer) 8;
    Var_32 = (SR_13 >> Var_33);
    Var_34 = (MR_Integer) 1;
    OldQ_14 = (Var_32 & Var_34);
    Var_36 = (MR_Integer) 9;
    Var_35 = (SR_13 >> Var_36);
    Var_37 = (MR_Integer) 1;
    MBit_15 = (Var_35 & Var_37);
    Var_38 = (MR_Integer) 1;
    T0_16 = (SR_13 & Var_38);
    Var_40 = (MR_Integer) 31;
    Var_39 = (RN0_11 >> Var_40);
    Var_41 = (MR_Integer) 1;
    Q0_17 = (Var_39 & Var_41);
    Var_44 = (MR_Integer) 1;
    Var_43 = (RN0_11 << Var_44);
    Var_42 = (Var_43 | T0_16);
    Var_45 = (MR_Integer) 4294967295;
    RN1_18 = (Var_42 & Var_45);
    succeeded = (OldQ_14 == MBit_15);
    if (succeeded)
    {
      MR_Integer Tmp1_20;
      MR_Integer Var_46 = (MR_Integer) ((MR_Unsigned) RN1_18 - (MR_Unsigned) RM_12);
      MR_Integer Var_47 = (MR_Integer) 4294967295;

      RN2_19 = (Var_46 & Var_47);
      succeeded = (RN1_18 < RM_12);
      if (succeeded)
        Tmp1_20 = (MR_Integer) 1;
      else
        Tmp1_20 = (MR_Integer) 0;
      succeeded = (MBit_15 == (MR_Integer) 0);
      if (succeeded)
        Q1_21 = (Q0_17 ^ Tmp1_20);
      else
      {
        MR_Integer Var_48;
        MR_Integer Var_49 = (MR_Integer) 1;

        Var_48 = (Q0_17 ^ Var_49);
        Q1_21 = (Var_48 ^ Tmp1_20);
      }
    }
    else
    {
      MR_Integer Var_50 = (MR_Integer) ((MR_Unsigned) RN1_18 + (MR_Unsigned) RM_12);
      MR_Integer Var_51 = (MR_Integer) 4294967295;
      MR_Integer Tmp1_68;
      MR_Integer Var_52;
      MR_Integer Var_53;

      RN2_19 = (Var_50 & Var_51);
      Var_52 = (MR_Integer) ((MR_Unsigned) RN1_18 + (MR_Unsigned) RM_12);
      Var_53 = (MR_Integer) 4294967295;
      succeeded = (Var_52 > Var_53);
      if (succeeded)
        Tmp1_68 = (MR_Integer) 1;
      else
        Tmp1_68 = (MR_Integer) 0;
      succeeded = (MBit_15 == (MR_Integer) 0);
      if (succeeded)
      {
        MR_Integer Var_54;
        MR_Integer Var_55 = (MR_Integer) 1;

        Var_54 = (Q0_17 ^ Var_55);
        Q1_21 = (Var_54 ^ Tmp1_68);
      }
      else
        Q1_21 = (Q0_17 ^ Tmp1_68);
    }
    succeeded = (Q1_21 == MBit_15);
    if (succeeded)
      T1_22 = (MR_Integer) 1;
    else
      T1_22 = (MR_Integer) 0;
    Var_56 = (MR_Integer) ((MR_Unsigned) Base_10 + (MR_Unsigned) N_7);
{
#define MR_PROC_LABEL mercury_drive__sh2_div1_5_p_0

	MR_Integer I;
	MR_Integer V;
	MR_Word IO0;
	MR_Word IO;

	I = Var_56 ;
	V = RN2_19 ;
	IO0 = (MR_Word)(MR_Integer) 0 ;
		{
md_cells[(unsigned) I] = (unsigned) V; IO = IO0;

		;}
#undef MR_PROC_LABEL
}
    Var_61 = (MR_Integer) 22;
    Var_58 = (MR_Integer) ((MR_Unsigned) Base_10 + (MR_Unsigned) Var_61);
    Var_65 = (MR_Integer) 257;
    Var_64 = ~(Var_65);
    Var_63 = (SR_13 & Var_64);
    Var_67 = (MR_Integer) 8;
    Var_66 = (Q1_21 << Var_67);
    Var_62 = (Var_63 | Var_66);
    Var_59 = (Var_62 | T1_22);
{
#define MR_PROC_LABEL mercury_drive__sh2_div1_5_p_0

	MR_Integer I;
	MR_Integer V;
	MR_Word IO0;
	MR_Word IO;

	I = Var_58 ;
	V = Var_59 ;
	IO0 = (MR_Word)(MR_Integer) 0 ;
		{
md_cells[(unsigned) I] = (unsigned) V; IO = IO0;

		;}
#undef MR_PROC_LABEL
}
  }
}

static void MR_CALL 
mercury_drive__sh2_exec_2_7_p_0(
  MR_Integer C_8,
  MR_Integer O_9,
  MR_Integer N_10,
  MR_Integer M_11,
  MR_Integer K_12)
{
  {
    MR_bool succeeded;
    MR_Integer Base_14;
    MR_Integer Var_26;

    Base_14 = mercury_drive__sh_1_f_0(C_8);
    Var_26 = (MR_Integer) 3;
    succeeded = (K_12 < Var_26);
    if (succeeded)
    {
      MR_Integer S_15;
      MR_Integer RN_16;
      MR_Integer RM_17;
      MR_Integer Var_27;
      MR_Integer Var_29;

      succeeded = (K_12 == (MR_Integer) 0);
      if (succeeded)
        S_15 = (MR_Integer) 1;
      else
      {
        succeeded = (K_12 == (MR_Integer) 1);
        if (succeeded)
          S_15 = (MR_Integer) 2;
        else
          S_15 = (MR_Integer) 4;
      }
      Var_27 = (MR_Integer) ((MR_Unsigned) Base_14 + (MR_Unsigned) N_10);
      mercury_drive__rd_4_p_0(Var_27, &RN_16);
      Var_29 = (MR_Integer) ((MR_Unsigned) Base_14 + (MR_Unsigned) M_11);
      mercury_drive__rd_4_p_0(Var_29, &RM_17);
      mercury_drive__sh2_write_6_p_0(C_8, RN_16, S_15, RM_17);
    }
    else
    {
      MR_Integer Var_32 = (MR_Integer) 4;
      MR_Integer Var_33;

      succeeded = (K_12 >= Var_32);
      if (succeeded)
      {
        Var_33 = (MR_Integer) 6;
        succeeded = (K_12 <= Var_33);
      }
      if (succeeded)
      {
        MR_Integer NewN_18;
        MR_Integer Var_34;
        MR_Integer Var_36;
        MR_Integer Var_38;
        MR_Integer Var_39;
        MR_Integer S_177;
        MR_Integer RN_178;
        MR_Integer RM_179;

        succeeded = (K_12 == (MR_Integer) 4);
        if (succeeded)
          S_177 = (MR_Integer) 1;
        else
        {
          succeeded = (K_12 == (MR_Integer) 5);
          if (succeeded)
            S_177 = (MR_Integer) 2;
          else
            S_177 = (MR_Integer) 4;
        }
        Var_34 = (MR_Integer) ((MR_Unsigned) Base_14 + (MR_Unsigned) N_10);
        mercury_drive__rd_4_p_0(Var_34, &RN_178);
        Var_36 = (MR_Integer) ((MR_Unsigned) Base_14 + (MR_Unsigned) M_11);
        mercury_drive__rd_4_p_0(Var_36, &RM_179);
        Var_38 = (MR_Integer) ((MR_Unsigned) RN_178 - (MR_Unsigned) S_177);
        Var_39 = (MR_Integer) 4294967295;
        NewN_18 = (Var_38 & Var_39);
        mercury_drive__sh2_write_6_p_0(C_8, NewN_18, S_177, RM_179);
        succeeded = (N_10 != M_11);
        if (succeeded)
        {
          MR_Integer Var_41 = (MR_Integer) ((MR_Unsigned) Base_14 + (MR_Unsigned) N_10);

          mercury_drive__wr_4_p_0(Var_41, NewN_18);
        }
        else
        {
          succeeded = (K_12 != (MR_Integer) 4);
          if (succeeded)
          {
            MR_Integer Var_43 = (MR_Integer) ((MR_Unsigned) Base_14 + (MR_Unsigned) N_10);

            mercury_drive__wr_4_p_0(Var_43, NewN_18);
          }
        }
      }
      else
      {
        succeeded = (K_12 == (MR_Integer) 7);
        if (succeeded)
        {
          MR_Integer SR_19;
          MR_Integer Qn_20;
          MR_Integer Mn_21;
          MR_Integer T_22;
          MR_Integer Var_45 = (MR_Integer) ((MR_Unsigned) Base_14 + (MR_Unsigned) N_10);
          MR_Integer Var_47;
          MR_Integer Var_49;
          MR_Integer Var_51;
          MR_Integer Var_56;
          MR_Integer Var_57;
          MR_Integer Var_59;
          MR_Integer Var_60;
          MR_Integer Var_61;
          MR_Integer Var_62;
          MR_Integer Var_63;
          MR_Integer Var_64;
          MR_Integer Var_65;
          MR_Integer Var_66;
          MR_Integer Var_67;
          MR_Integer Var_68;
          MR_Integer RN_180;
          MR_Integer RM_181;
          MR_Integer Var_52;
          MR_Integer Var_53;
          MR_Integer Var_54;
          MR_Integer Var_55;

          mercury_drive__rd_4_p_0(Var_45, &RN_180);
          Var_47 = (MR_Integer) ((MR_Unsigned) Base_14 + (MR_Unsigned) M_11);
          mercury_drive__rd_4_p_0(Var_47, &RM_181);
          Var_51 = (MR_Integer) 22;
          Var_49 = (MR_Integer) ((MR_Unsigned) Base_14 + (MR_Unsigned) Var_51);
          mercury_drive__rd_4_p_0(Var_49, &SR_19);
          Var_53 = (MR_Integer) 2147483648;
          Var_52 = (RN_180 & Var_53);
          succeeded = (Var_52 != (MR_Integer) 0);
          if (succeeded)
            Qn_20 = (MR_Integer) 1;
          else
            Qn_20 = (MR_Integer) 0;
          Var_55 = (MR_Integer) 2147483648;
          Var_54 = (RM_181 & Var_55);
          succeeded = (Var_54 != (MR_Integer) 0);
          if (succeeded)
            Mn_21 = (MR_Integer) 1;
          else
            Mn_21 = (MR_Integer) 0;
          succeeded = (Qn_20 != Mn_21);
          if (succeeded)
            T_22 = (MR_Integer) 1;
          else
            T_22 = (MR_Integer) 0;
          Var_59 = (MR_Integer) 22;
          Var_56 = (MR_Integer) ((MR_Unsigned) Base_14 + (MR_Unsigned) Var_59);
          Var_64 = (MR_Integer) 769;
          Var_63 = ~(Var_64);
          Var_62 = (SR_19 & Var_63);
          Var_66 = (MR_Integer) 8;
          Var_65 = (Qn_20 << Var_66);
          Var_61 = (Var_62 | Var_65);
          Var_68 = (MR_Integer) 9;
          Var_67 = (Mn_21 << Var_68);
          Var_60 = (Var_61 | Var_67);
          Var_57 = (Var_60 | T_22);
          mercury_drive__wr_4_p_0(Var_56, Var_57);
        }
        else
        {
          succeeded = (K_12 == (MR_Integer) 8);
          if (succeeded)
          {
            MR_Integer Var_69 = (MR_Integer) ((MR_Unsigned) Base_14 + (MR_Unsigned) N_10);
            MR_Integer Var_71;
            MR_Integer Var_73;
            MR_Integer Var_75;
            MR_Integer Var_77;
            MR_Integer Var_78;
            MR_Integer Var_80;
            MR_Integer Var_81;
            MR_Integer Var_82;
            MR_Integer Var_83;
            MR_Integer RN_182;
            MR_Integer RM_183;
            MR_Integer SR_184;
            MR_Integer T_185;
            MR_Integer Var_76;

            mercury_drive__rd_4_p_0(Var_69, &RN_182);
            Var_71 = (MR_Integer) ((MR_Unsigned) Base_14 + (MR_Unsigned) M_11);
            mercury_drive__rd_4_p_0(Var_71, &RM_183);
            Var_75 = (MR_Integer) 22;
            Var_73 = (MR_Integer) ((MR_Unsigned) Base_14 + (MR_Unsigned) Var_75);
            mercury_drive__rd_4_p_0(Var_73, &SR_184);
            Var_76 = (RN_182 & RM_183);
            succeeded = (Var_76 == (MR_Integer) 0);
            if (succeeded)
              T_185 = (MR_Integer) 1;
            else
              T_185 = (MR_Integer) 0;
            Var_80 = (MR_Integer) 22;
            Var_77 = (MR_Integer) ((MR_Unsigned) Base_14 + (MR_Unsigned) Var_80);
            Var_83 = (MR_Integer) 1;
            Var_82 = ~(Var_83);
            Var_81 = (SR_184 & Var_82);
            Var_78 = (Var_81 | T_185);
            mercury_drive__wr_4_p_0(Var_77, Var_78);
          }
          else
          {
            succeeded = (K_12 == (MR_Integer) 9);
            if (succeeded)
            {
              MR_Integer Var_84 = (MR_Integer) ((MR_Unsigned) Base_14 + (MR_Unsigned) N_10);
              MR_Integer Var_86;
              MR_Integer Var_88;
              MR_Integer Var_89;
              MR_Integer RN_186;
              MR_Integer RM_187;

              mercury_drive__rd_4_p_0(Var_84, &RN_186);
              Var_86 = (MR_Integer) ((MR_Unsigned) Base_14 + (MR_Unsigned) M_11);
              mercury_drive__rd_4_p_0(Var_86, &RM_187);
              Var_88 = (MR_Integer) ((MR_Unsigned) Base_14 + (MR_Unsigned) N_10);
              Var_89 = (RN_186 & RM_187);
              mercury_drive__wr_4_p_0(Var_88, Var_89);
            }
            else
            {
              succeeded = (K_12 == (MR_Integer) 10);
              if (succeeded)
              {
                MR_Integer Var_91 = (MR_Integer) ((MR_Unsigned) Base_14 + (MR_Unsigned) N_10);
                MR_Integer Var_93;
                MR_Integer Var_95;
                MR_Integer Var_96;
                MR_Integer RN_188;
                MR_Integer RM_189;

                mercury_drive__rd_4_p_0(Var_91, &RN_188);
                Var_93 = (MR_Integer) ((MR_Unsigned) Base_14 + (MR_Unsigned) M_11);
                mercury_drive__rd_4_p_0(Var_93, &RM_189);
                Var_95 = (MR_Integer) ((MR_Unsigned) Base_14 + (MR_Unsigned) N_10);
                Var_96 = (RN_188 ^ RM_189);
                mercury_drive__wr_4_p_0(Var_95, Var_96);
              }
              else
              {
                succeeded = (K_12 == (MR_Integer) 11);
                if (succeeded)
                {
                  MR_Integer Var_98 = (MR_Integer) ((MR_Unsigned) Base_14 + (MR_Unsigned) N_10);
                  MR_Integer Var_100;
                  MR_Integer Var_102;
                  MR_Integer Var_103;
                  MR_Integer RN_190;
                  MR_Integer RM_191;

                  mercury_drive__rd_4_p_0(Var_98, &RN_190);
                  Var_100 = (MR_Integer) ((MR_Unsigned) Base_14 + (MR_Unsigned) M_11);
                  mercury_drive__rd_4_p_0(Var_100, &RM_191);
                  Var_102 = (MR_Integer) ((MR_Unsigned) Base_14 + (MR_Unsigned) N_10);
                  Var_103 = (RN_190 | RM_191);
                  mercury_drive__wr_4_p_0(Var_102, Var_103);
                }
                else
                {
                  succeeded = (K_12 == (MR_Integer) 12);
                  if (succeeded)
                  {
                    MR_Integer Diff_23;
                    MR_Integer Var_105 = (MR_Integer) ((MR_Unsigned) Base_14 + (MR_Unsigned) N_10);
                    MR_Integer Var_107;
                    MR_Integer Var_109;
                    MR_Integer Var_111;
                    MR_Integer Var_126;
                    MR_Integer Var_127;
                    MR_Integer Var_129;
                    MR_Integer Var_130;
                    MR_Integer Var_131;
                    MR_Integer Var_132;
                    MR_Integer RN_192;
                    MR_Integer RM_193;
                    MR_Integer SR_194;
                    MR_Integer T_195;

                    mercury_drive__rd_4_p_0(Var_105, &RN_192);
                    Var_107 = (MR_Integer) ((MR_Unsigned) Base_14 + (MR_Unsigned) M_11);
                    mercury_drive__rd_4_p_0(Var_107, &RM_193);
                    Diff_23 = (RN_192 ^ RM_193);
                    Var_111 = (MR_Integer) 22;
                    Var_109 = (MR_Integer) ((MR_Unsigned) Base_14 + (MR_Unsigned) Var_111);
                    mercury_drive__rd_4_p_0(Var_109, &SR_194);
                    {
                      MR_Integer Var_124;
                      MR_Integer Var_125 = (MR_Integer) 255;

                      Var_124 = (Diff_23 & Var_125);
                      succeeded = (Var_124 == (MR_Integer) 0);
                    }
                    if (!(succeeded))
                    {
                      {
                        MR_Integer Var_120;
                        MR_Integer Var_121;
                        MR_Integer Var_122 = (MR_Integer) 8;
                        MR_Integer Var_123;

                        Var_121 = (Diff_23 >> Var_122);
                        Var_123 = (MR_Integer) 255;
                        Var_120 = (Var_121 & Var_123);
                        succeeded = (Var_120 == (MR_Integer) 0);
                      }
                      if (!(succeeded))
                      {
                        {
                          MR_Integer Var_116;
                          MR_Integer Var_117;
                          MR_Integer Var_118 = (MR_Integer) 16;
                          MR_Integer Var_119;

                          Var_117 = (Diff_23 >> Var_118);
                          Var_119 = (MR_Integer) 255;
                          Var_116 = (Var_117 & Var_119);
                          succeeded = (Var_116 == (MR_Integer) 0);
                        }
                        if (!(succeeded))
                        {
                          MR_Integer Var_112;
                          MR_Integer Var_113;
                          MR_Integer Var_114 = (MR_Integer) 24;
                          MR_Integer Var_115;

                          Var_113 = (Diff_23 >> Var_114);
                          Var_115 = (MR_Integer) 255;
                          Var_112 = (Var_113 & Var_115);
                          succeeded = (Var_112 == (MR_Integer) 0);
                        }
                      }
                    }
                    if (succeeded)
                      T_195 = (MR_Integer) 1;
                    else
                      T_195 = (MR_Integer) 0;
                    Var_129 = (MR_Integer) 22;
                    Var_126 = (MR_Integer) ((MR_Unsigned) Base_14 + (MR_Unsigned) Var_129);
                    Var_132 = (MR_Integer) 1;
                    Var_131 = ~(Var_132);
                    Var_130 = (SR_194 & Var_131);
                    Var_127 = (Var_130 | T_195);
                    mercury_drive__wr_4_p_0(Var_126, Var_127);
                  }
                  else
                  {
                    succeeded = (K_12 == (MR_Integer) 13);
                    if (succeeded)
                    {
                      MR_Integer Var_133 = (MR_Integer) ((MR_Unsigned) Base_14 + (MR_Unsigned) N_10);
                      MR_Integer Var_135;
                      MR_Integer Var_137;
                      MR_Integer Var_138;
                      MR_Integer Var_140;
                      MR_Integer Var_141;
                      MR_Integer Var_142;
                      MR_Integer Var_143;
                      MR_Integer Var_144;
                      MR_Integer Var_145;
                      MR_Integer Var_146;
                      MR_Integer Var_147;
                      MR_Integer Var_148;
                      MR_Integer Var_149;
                      MR_Integer RN_196;
                      MR_Integer RM_197;

                      mercury_drive__rd_4_p_0(Var_133, &RN_196);
                      Var_135 = (MR_Integer) ((MR_Unsigned) Base_14 + (MR_Unsigned) M_11);
                      mercury_drive__rd_4_p_0(Var_135, &RM_197);
                      Var_137 = (MR_Integer) ((MR_Unsigned) Base_14 + (MR_Unsigned) N_10);
                      Var_143 = (MR_Integer) 65535;
                      Var_142 = (RM_197 & Var_143);
                      Var_144 = (MR_Integer) 16;
                      Var_141 = (Var_142 << Var_144);
                      Var_147 = (MR_Integer) 16;
                      Var_146 = (RN_196 >> Var_147);
                      Var_148 = (MR_Integer) 65535;
                      Var_145 = (Var_146 & Var_148);
                      Var_140 = (Var_141 | Var_145);
                      Var_149 = (MR_Integer) 4294967295;
                      Var_138 = (Var_140 & Var_149);
                      mercury_drive__wr_4_p_0(Var_137, Var_138);
                    }
                    else
                    {
                      succeeded = (K_12 == (MR_Integer) 14);
                      if (succeeded)
                      {
                        MR_Integer Var_150 = (MR_Integer) ((MR_Unsigned) Base_14 + (MR_Unsigned) N_10);
                        MR_Integer Var_152;
                        MR_Integer Var_154;
                        MR_Integer Var_155;
                        MR_Integer Var_157;
                        MR_Integer Var_158;
                        MR_Integer Var_159;
                        MR_Integer Var_160;
                        MR_Integer Var_161;
                        MR_Integer RN_198;
                        MR_Integer RM_199;

                        mercury_drive__rd_4_p_0(Var_150, &RN_198);
                        Var_152 = (MR_Integer) ((MR_Unsigned) Base_14 + (MR_Unsigned) M_11);
                        mercury_drive__rd_4_p_0(Var_152, &RM_199);
                        Var_157 = (MR_Integer) 21;
                        Var_154 = (MR_Integer) ((MR_Unsigned) Base_14 + (MR_Unsigned) Var_157);
                        Var_159 = (MR_Integer) 65535;
                        Var_158 = (RN_198 & Var_159);
                        Var_161 = (MR_Integer) 65535;
                        Var_160 = (RM_199 & Var_161);
                        Var_155 = (MR_Integer) ((MR_Unsigned) Var_158 * (MR_Unsigned) Var_160);
                        mercury_drive__wr_4_p_0(Var_154, Var_155);
                      }
                      else
                      {
                        succeeded = (K_12 == (MR_Integer) 15);
                        if (succeeded)
                        {
                          MR_Integer Var_162 = (MR_Integer) ((MR_Unsigned) Base_14 + (MR_Unsigned) N_10);
                          MR_Integer Var_164;
                          MR_Integer Var_166;
                          MR_Integer Var_167;
                          MR_Integer Var_169;
                          MR_Integer Var_170;
                          MR_Integer Var_171;
                          MR_Integer Var_172;
                          MR_Integer Var_173;
                          MR_Integer Var_174;
                          MR_Integer Var_175;
                          MR_Integer RN_200;
                          MR_Integer RM_201;

                          mercury_drive__rd_4_p_0(Var_162, &RN_200);
                          Var_164 = (MR_Integer) ((MR_Unsigned) Base_14 + (MR_Unsigned) M_11);
                          mercury_drive__rd_4_p_0(Var_164, &RM_201);
                          Var_169 = (MR_Integer) 21;
                          Var_166 = (MR_Integer) ((MR_Unsigned) Base_14 + (MR_Unsigned) Var_169);
                          Var_172 = (MR_Integer) 2;
                          Var_171 = mercury_drive__signed_2_f_0(RN_200, Var_172);
                          Var_174 = (MR_Integer) 2;
                          Var_173 = mercury_drive__signed_2_f_0(RM_201, Var_174);
                          Var_170 = (MR_Integer) ((MR_Unsigned) Var_171 * (MR_Unsigned) Var_173);
                          Var_175 = (MR_Integer) 4294967295;
                          Var_167 = (Var_170 & Var_175);
                          mercury_drive__wr_4_p_0(Var_166, Var_167);
                        }
                        else
                          mercury_drive__sh2_fault_4_p_0(C_8, O_9);
                      }
                    }
                  }
                }
              }
            }
          }
        }
      }
    }
  }
}

static void MR_CALL 
mercury_drive__sh2_dmul_6_p_0(
  MR_Integer C_7,
  MR_Integer Sgn_8,
  MR_Integer A0_9,
  MR_Integer B0_10)
{
  {
    MR_bool succeeded;
    MR_Integer Base_12;
    MR_Integer UA_15;
    MR_Integer UB_16;
    MR_Integer Neg_17;
    MR_Integer A0L_18;
    MR_Integer A1H_19;
    MR_Integer B0L_20;
    MR_Integer B1H_21;
    MR_Integer P00_22;
    MR_Integer P01_23;
    MR_Integer P10_24;
    MR_Integer P11_25;
    MR_Integer Mid_26;
    MR_Integer Lo0_27;
    MR_Integer Hi0_28;
    MR_Integer Lo_29;
    MR_Integer Hi_30;
    MR_Integer Var_45;
    MR_Integer Var_46;
    MR_Integer Var_47;
    MR_Integer Var_48;
    MR_Integer Var_49;
    MR_Integer Var_50;
    MR_Integer Var_51;
    MR_Integer Var_52;
    MR_Integer Var_53;
    MR_Integer Var_54;
    MR_Integer Var_55;
    MR_Integer Var_56;
    MR_Integer Var_57;
    MR_Integer Var_58;
    MR_Integer Var_59;
    MR_Integer Var_60;
    MR_Integer Var_61;
    MR_Integer Var_62;
    MR_Integer Var_63;
    MR_Integer Var_64;
    MR_Integer Var_65;
    MR_Integer Var_66;
    MR_Integer Var_67;
    MR_Integer Var_68;
    MR_Integer Var_69;
    MR_Integer Var_70;
    MR_Integer Var_71;
    MR_Integer Var_72;
    MR_Integer Var_73;
    MR_Integer Var_74;
    MR_Integer Var_75;
    MR_Integer Var_84;
    MR_Integer Var_86;
    MR_Integer Var_87;
    MR_Integer Var_89;
    MR_Integer Var_91 = (MR_Integer) 299264;
    MR_Integer Var_92;
    MR_Integer Var_93 = (MR_Integer) 64;

    Var_92 = (MR_Integer) ((MR_Unsigned) C_7 * (MR_Unsigned) Var_93);
    Base_12 = (MR_Integer) ((MR_Unsigned) Var_91 + (MR_Unsigned) Var_92);
    succeeded = (Sgn_8 == (MR_Integer) 1);
    if (succeeded)
    {
      MR_Integer SA_13;
      MR_Integer SB_14;
      MR_Integer Var_33 = (MR_Integer) 4;
      MR_Integer Var_34;
      MR_Integer Var_35;
      MR_Integer Var_37;

      SA_13 = mercury_drive__signed_2_f_0(A0_9, Var_33);
      Var_34 = (MR_Integer) 4;
      SB_14 = mercury_drive__signed_2_f_0(B0_10, Var_34);
      Var_35 = (MR_Integer) 0;
      succeeded = (SA_13 < Var_35);
      if (succeeded)
      {
        MR_Integer Var_36 = (MR_Integer) 0;

        UA_15 = (MR_Integer) ((MR_Unsigned) Var_36 - (MR_Unsigned) SA_13);
      }
      else
        UA_15 = SA_13;
      Var_37 = (MR_Integer) 0;
      succeeded = (SB_14 < Var_37);
      if (succeeded)
      {
        MR_Integer Var_38 = (MR_Integer) 0;

        UB_16 = (MR_Integer) ((MR_Unsigned) Var_38 - (MR_Unsigned) SB_14);
      }
      else
        UB_16 = SB_14;
      {
        MR_Integer Var_41 = (MR_Integer) 0;
        MR_Integer Var_42;

        succeeded = (SA_13 < Var_41);
        if (succeeded)
        {
          Var_42 = (MR_Integer) 0;
          succeeded = (SB_14 >= Var_42);
        }
      }
      if (!(succeeded))
      {
        MR_Integer Var_39 = (MR_Integer) 0;
        MR_Integer Var_40;

        succeeded = (SA_13 >= Var_39);
        if (succeeded)
        {
          Var_40 = (MR_Integer) 0;
          succeeded = (SB_14 < Var_40);
        }
      }
      if (succeeded)
        Neg_17 = (MR_Integer) 1;
      else
        Neg_17 = (MR_Integer) 0;
    }
    else
    {
      MR_Integer Var_43 = (MR_Integer) 4294967295;
      MR_Integer Var_44;

      UA_15 = (A0_9 & Var_43);
      Var_44 = (MR_Integer) 4294967295;
      UB_16 = (B0_10 & Var_44);
      Neg_17 = (MR_Integer) 0;
    }
    Var_45 = (MR_Integer) 65535;
    A0L_18 = (UA_15 & Var_45);
    Var_47 = (MR_Integer) 16;
    Var_46 = (UA_15 >> Var_47);
    Var_48 = (MR_Integer) 65535;
    A1H_19 = (Var_46 & Var_48);
    Var_49 = (MR_Integer) 65535;
    B0L_20 = (UB_16 & Var_49);
    Var_51 = (MR_Integer) 16;
    Var_50 = (UB_16 >> Var_51);
    Var_52 = (MR_Integer) 65535;
    B1H_21 = (Var_50 & Var_52);
    P00_22 = (MR_Integer) ((MR_Unsigned) A0L_18 * (MR_Unsigned) B0L_20);
    P01_23 = (MR_Integer) ((MR_Unsigned) A0L_18 * (MR_Unsigned) B1H_21);
    P10_24 = (MR_Integer) ((MR_Unsigned) A1H_19 * (MR_Unsigned) B0L_20);
    P11_25 = (MR_Integer) ((MR_Unsigned) A1H_19 * (MR_Unsigned) B1H_21);
    Var_55 = (MR_Integer) 16;
    Var_54 = (P00_22 >> Var_55);
    Var_57 = (MR_Integer) 65535;
    Var_56 = (P01_23 & Var_57);
    Var_53 = (MR_Integer) ((MR_Unsigned) Var_54 + (MR_Unsigned) Var_56);
    Var_59 = (MR_Integer) 65535;
    Var_58 = (P10_24 & Var_59);
    Mid_26 = (MR_Integer) ((MR_Unsigned) Var_53 + (MR_Unsigned) Var_58);
    Var_62 = (MR_Integer) 65535;
    Var_61 = (Mid_26 & Var_62);
    Var_63 = (MR_Integer) 16;
    Var_60 = (Var_61 << Var_63);
    Var_65 = (MR_Integer) 65535;
    Var_64 = (P00_22 & Var_65);
    Lo0_27 = (Var_60 | Var_64);
    Var_70 = (MR_Integer) 16;
    Var_69 = (P01_23 >> Var_70);
    Var_68 = (MR_Integer) ((MR_Unsigned) P11_25 + (MR_Unsigned) Var_69);
    Var_72 = (MR_Integer) 16;
    Var_71 = (P10_24 >> Var_72);
    Var_67 = (MR_Integer) ((MR_Unsigned) Var_68 + (MR_Unsigned) Var_71);
    Var_74 = (MR_Integer) 16;
    Var_73 = (Mid_26 >> Var_74);
    Var_66 = (MR_Integer) ((MR_Unsigned) Var_67 + (MR_Unsigned) Var_73);
    Var_75 = (MR_Integer) 4294967295;
    Hi0_28 = (Var_66 & Var_75);
    succeeded = (Neg_17 == (MR_Integer) 1);
    if (succeeded)
    {
      succeeded = (Lo0_27 == (MR_Integer) 0);
      if (succeeded)
      {
        MR_Integer Var_76;
        MR_Integer Var_77;
        MR_Integer Var_78;

        Lo_29 = (MR_Integer) 0;
        Var_77 = (MR_Integer) 0;
        Var_76 = (MR_Integer) ((MR_Unsigned) Var_77 - (MR_Unsigned) Hi0_28);
        Var_78 = (MR_Integer) 4294967295;
        Hi_30 = (Var_76 & Var_78);
      }
      else
      {
        MR_Integer Var_79;
        MR_Integer Var_80 = (MR_Integer) 0;
        MR_Integer Var_81;
        MR_Integer Var_82;
        MR_Integer Var_83;

        Var_79 = (MR_Integer) ((MR_Unsigned) Var_80 - (MR_Unsigned) Lo0_27);
        Var_81 = (MR_Integer) 4294967295;
        Lo_29 = (Var_79 & Var_81);
        Var_82 = ~(Hi0_28);
        Var_83 = (MR_Integer) 4294967295;
        Hi_30 = (Var_82 & Var_83);
      }
    }
    else
    {
      Lo_29 = Lo0_27;
      Hi_30 = Hi0_28;
    }
    Var_86 = (MR_Integer) 20;
    Var_84 = (MR_Integer) ((MR_Unsigned) Base_12 + (MR_Unsigned) Var_86);
{
#define MR_PROC_LABEL mercury_drive__sh2_dmul_6_p_0

	MR_Integer I;
	MR_Integer V;
	MR_Word IO0;
	MR_Word IO;

	I = Var_84 ;
	V = Hi_30 ;
	IO0 = (MR_Word)(MR_Integer) 0 ;
		{
md_cells[(unsigned) I] = (unsigned) V; IO = IO0;

		;}
#undef MR_PROC_LABEL
}
    Var_89 = (MR_Integer) 21;
    Var_87 = (MR_Integer) ((MR_Unsigned) Base_12 + (MR_Unsigned) Var_89);
{
#define MR_PROC_LABEL mercury_drive__sh2_dmul_6_p_0

	MR_Integer I;
	MR_Integer V;
	MR_Word IO0;
	MR_Word IO;

	I = Var_87 ;
	V = Lo_29 ;
	IO0 = (MR_Word)(MR_Integer) 0 ;
		{
md_cells[(unsigned) I] = (unsigned) V; IO = IO0;

		;}
#undef MR_PROC_LABEL
}
  }
}

static void MR_CALL 
mercury_drive__sh2_fault_4_p_0(
  MR_Integer C_5,
  MR_Integer O_6)
{
  {
    MR_Integer Base_8;
    MR_Integer P_9;
    MR_Integer Var_12;
    MR_Integer Var_14;
    MR_Integer Var_15;
    MR_Integer Var_16;
    MR_Integer Var_18;
    MR_Integer Var_19;
    MR_Integer Var_20;
    MR_Integer Var_21;
    MR_Integer Var_22;
    MR_Integer Var_23;
    MR_Integer Var_24;
    MR_Integer Var_26;
    MR_Integer Var_27;
    MR_Integer Var_29;
    MR_Integer Var_30;
    MR_Integer Var_31;
    MR_Integer Var_34 = (MR_Integer) 299264;
    MR_Integer Var_35;
    MR_Integer Var_36 = (MR_Integer) 64;

    Var_35 = (MR_Integer) ((MR_Unsigned) C_5 * (MR_Unsigned) Var_36);
    Base_8 = (MR_Integer) ((MR_Unsigned) Var_34 + (MR_Unsigned) Var_35);
    Var_14 = (MR_Integer) 25;
    Var_12 = (MR_Integer) ((MR_Unsigned) Base_8 + (MR_Unsigned) Var_14);
{
#define MR_PROC_LABEL mercury_drive__sh2_fault_4_p_0

	MR_Integer I;
	MR_Integer V;
	MR_Word IO0;
	MR_Word IO;

	I = Var_12 ;
	IO0 = (MR_Word)(MR_Integer) 0 ;
		{
V = md_cells[(unsigned) I]; IO = IO0;

		;}
#undef MR_PROC_LABEL
	 P_9  = V;
}
    Var_15 = (MR_Integer) 19;
    Var_21 = (MR_Integer) 3;
    Var_20 = (MR_Integer) ((MR_Unsigned) Var_21 + (MR_Unsigned) C_5);
    Var_22 = (MR_Integer) 16;
    Var_19 = (Var_20 << Var_22);
    Var_18 = (MR_Integer) ((MR_Unsigned) Var_19 + (MR_Unsigned) O_6);
    Var_23 = (MR_Integer) 1;
    Var_16 = (MR_Integer) ((MR_Unsigned) Var_18 + (MR_Unsigned) Var_23);
{
#define MR_PROC_LABEL mercury_drive__sh2_fault_4_p_0

	MR_Integer I;
	MR_Integer V;
	MR_Word IO0;
	MR_Word IO;

	I = Var_15 ;
	V = Var_16 ;
	IO0 = (MR_Word)(MR_Integer) 0 ;
		{
md_cells[(unsigned) I] = (unsigned) V; IO = IO0;

		;}
#undef MR_PROC_LABEL
}
    Var_24 = (MR_Integer) 20;
{
#define MR_PROC_LABEL mercury_drive__sh2_fault_4_p_0

	MR_Integer I;
	MR_Integer V;
	MR_Word IO0;
	MR_Word IO;

	I = Var_24 ;
	V = P_9 ;
	IO0 = (MR_Word)(MR_Integer) 0 ;
		{
md_cells[(unsigned) I] = (unsigned) V; IO = IO0;

		;}
#undef MR_PROC_LABEL
}
    Var_29 = (MR_Integer) 23;
    Var_26 = (MR_Integer) ((MR_Unsigned) Base_8 + (MR_Unsigned) Var_29);
    Var_27 = (MR_Integer) 1;
{
#define MR_PROC_LABEL mercury_drive__sh2_fault_4_p_0

	MR_Integer I;
	MR_Integer V;
	MR_Word IO0;
	MR_Word IO;

	I = Var_26 ;
	V = Var_27 ;
	IO0 = (MR_Word)(MR_Integer) 0 ;
		{
md_cells[(unsigned) I] = (unsigned) V; IO = IO0;

		;}
#undef MR_PROC_LABEL
}
    Var_30 = (MR_Integer) 18;
    Var_31 = (MR_Integer) 1;
{
#define MR_PROC_LABEL mercury_drive__sh2_fault_4_p_0

	MR_Integer I;
	MR_Integer V;
	MR_Word IO0;
	MR_Word IO;

	I = Var_30 ;
	V = Var_31 ;
	IO0 = (MR_Word)(MR_Integer) 0 ;
		{
md_cells[(unsigned) I] = (unsigned) V; IO = IO0;

		;}
#undef MR_PROC_LABEL
}
  }
}

static void MR_CALL 
mercury_drive__sh2_write_6_p_0(
  MR_Integer C_7,
  MR_Integer A0_8,
  MR_Integer S_9,
  MR_Integer V0_10)
{
  {
    MR_bool succeeded;
    MR_Integer A_12;
    MR_Integer V_13;
    MR_Integer Var_23 = (MR_Integer) 4294967295;
    MR_Integer Var_24;
    MR_Integer Var_25;

    A_12 = (A0_8 & Var_23);
    Var_24 = mercury_drive__mask_1_f_0(S_9);
    V_13 = (V0_10 & Var_24);
    Var_25 = (MR_Integer) 4294967040;
    succeeded = (A_12 >= Var_25);
    if (succeeded)
      mercury_drive__sh2_div_write_5_p_0(C_7, A_12, V_13);
    else
    {
      MR_Integer P_14;
      MR_Integer Var_27 = (MR_Integer) 268435455;
      MR_Integer Var_28;
      MR_Integer Var_29;

      P_14 = (A_12 & Var_27);
      Var_28 = (MR_Integer) 100663296;
      succeeded = (P_14 >= Var_28);
      if (succeeded)
      {
        Var_29 = (MR_Integer) 100925440;
        succeeded = (P_14 < Var_29);
      }
      if (succeeded)
      {
        MR_Integer Off_15;
        MR_Integer Var_30 = (MR_Integer) 262143;

        Off_15 = (P_14 & Var_30);
        succeeded = (S_9 == (MR_Integer) 1);
        if (succeeded)
        {
          MR_Integer Var_31;
          MR_Integer Var_33;

          Var_33 = mercury_drive__x32_sdram_0_f_0();
          Var_31 = (MR_Integer) ((MR_Unsigned) Var_33 + (MR_Unsigned) Off_15);
          mercury_drive__wr_4_p_0(Var_31, V_13);
        }
        else
        {
          succeeded = (S_9 == (MR_Integer) 2);
          if (succeeded)
          {
            MR_Integer Var_34;
            MR_Integer Var_35;
            MR_Integer Var_37;
            MR_Integer Var_38;
            MR_Integer Var_39;
            MR_Integer Var_40;
            MR_Integer Var_42;
            MR_Integer Var_43;
            MR_Integer Var_44;
            MR_Integer Var_45;
            MR_Integer Var_46;
            MR_Integer Var_47;

            Var_37 = mercury_drive__x32_sdram_0_f_0();
            Var_34 = (MR_Integer) ((MR_Unsigned) Var_37 + (MR_Unsigned) Off_15);
            Var_38 = (MR_Integer) 8;
            Var_35 = (V_13 >> Var_38);
            mercury_drive__wr_4_p_0(Var_34, Var_35);
            Var_42 = mercury_drive__x32_sdram_0_f_0();
            Var_45 = (MR_Integer) 1;
            Var_44 = (MR_Integer) ((MR_Unsigned) Off_15 + (MR_Unsigned) Var_45);
            Var_46 = (MR_Integer) 262143;
            Var_43 = (Var_44 & Var_46);
            Var_39 = (MR_Integer) ((MR_Unsigned) Var_42 + (MR_Unsigned) Var_43);
            Var_47 = (MR_Integer) 255;
            Var_40 = (V_13 & Var_47);
            mercury_drive__wr_4_p_0(Var_39, Var_40);
          }
          else
          {
            MR_Integer Var_48;
            MR_Integer Var_49;
            MR_Integer Var_51;
            MR_Integer Var_52;
            MR_Integer Var_53;
            MR_Integer Var_54;
            MR_Integer Var_55;
            MR_Integer Var_56;
            MR_Integer Var_58;
            MR_Integer Var_59;
            MR_Integer Var_60;
            MR_Integer Var_61;
            MR_Integer Var_62;
            MR_Integer Var_63;
            MR_Integer Var_64;
            MR_Integer Var_65;
            MR_Integer Var_66;
            MR_Integer Var_67;
            MR_Integer Var_69;
            MR_Integer Var_70;
            MR_Integer Var_71;
            MR_Integer Var_72;
            MR_Integer Var_73;
            MR_Integer Var_74;
            MR_Integer Var_75;
            MR_Integer Var_76;
            MR_Integer Var_77;
            MR_Integer Var_78;
            MR_Integer Var_80;
            MR_Integer Var_81;
            MR_Integer Var_82;
            MR_Integer Var_83;
            MR_Integer Var_84;
            MR_Integer Var_85;

            Var_51 = mercury_drive__x32_sdram_0_f_0();
            Var_48 = (MR_Integer) ((MR_Unsigned) Var_51 + (MR_Unsigned) Off_15);
            Var_53 = (MR_Integer) 24;
            Var_52 = (V_13 >> Var_53);
            Var_54 = (MR_Integer) 255;
            Var_49 = (Var_52 & Var_54);
            mercury_drive__wr_4_p_0(Var_48, Var_49);
            Var_58 = mercury_drive__x32_sdram_0_f_0();
            Var_61 = (MR_Integer) 1;
            Var_60 = (MR_Integer) ((MR_Unsigned) Off_15 + (MR_Unsigned) Var_61);
            Var_62 = (MR_Integer) 262143;
            Var_59 = (Var_60 & Var_62);
            Var_55 = (MR_Integer) ((MR_Unsigned) Var_58 + (MR_Unsigned) Var_59);
            Var_64 = (MR_Integer) 16;
            Var_63 = (V_13 >> Var_64);
            Var_65 = (MR_Integer) 255;
            Var_56 = (Var_63 & Var_65);
            mercury_drive__wr_4_p_0(Var_55, Var_56);
            Var_69 = mercury_drive__x32_sdram_0_f_0();
            Var_72 = (MR_Integer) 2;
            Var_71 = (MR_Integer) ((MR_Unsigned) Off_15 + (MR_Unsigned) Var_72);
            Var_73 = (MR_Integer) 262143;
            Var_70 = (Var_71 & Var_73);
            Var_66 = (MR_Integer) ((MR_Unsigned) Var_69 + (MR_Unsigned) Var_70);
            Var_75 = (MR_Integer) 8;
            Var_74 = (V_13 >> Var_75);
            Var_76 = (MR_Integer) 255;
            Var_67 = (Var_74 & Var_76);
            mercury_drive__wr_4_p_0(Var_66, Var_67);
            Var_80 = mercury_drive__x32_sdram_0_f_0();
            Var_83 = (MR_Integer) 3;
            Var_82 = (MR_Integer) ((MR_Unsigned) Off_15 + (MR_Unsigned) Var_83);
            Var_84 = (MR_Integer) 262143;
            Var_81 = (Var_82 & Var_84);
            Var_77 = (MR_Integer) ((MR_Unsigned) Var_80 + (MR_Unsigned) Var_81);
            Var_85 = (MR_Integer) 255;
            Var_78 = (V_13 & Var_85);
            mercury_drive__wr_4_p_0(Var_77, Var_78);
          }
        }
      }
      else
      {
        MR_Integer Var_86 = (MR_Integer) 67108864;
        MR_Integer Var_87;

        succeeded = (P_14 >= Var_86);
        if (succeeded)
        {
          Var_87 = (MR_Integer) 67371008;
          succeeded = (P_14 < Var_87);
        }
        if (succeeded)
        {
          MR_Integer FC_16;
          MR_Integer Over_17;
          MR_Integer Var_88;
          MR_Integer Var_90;
          MR_Integer Var_91;
          MR_Integer Var_93;
          MR_Integer Var_94;
          MR_Integer Var_96;
          MR_Integer Var_97;
          MR_Integer Var_98;
          MR_Integer Var_99;
          MR_Integer Var_92;

          Var_90 = mercury_drive__x32_0_f_0();
          Var_91 = (MR_Integer) 21;
          Var_88 = (MR_Integer) ((MR_Unsigned) Var_90 + (MR_Unsigned) Var_91);
          mercury_drive__rd_4_p_0(Var_88, &FC_16);
          Var_92 = (MR_Integer) 67239936;
          succeeded = (P_14 >= Var_92);
          if (succeeded)
            Over_17 = (MR_Integer) 1;
          else
            Over_17 = (MR_Integer) 0;
          Var_96 = (MR_Integer) 1;
          Var_98 = (MR_Integer) 1;
          Var_97 = (FC_16 & Var_98);
          Var_93 = (MR_Integer) ((MR_Unsigned) Var_96 - (MR_Unsigned) Var_97);
          Var_99 = (MR_Integer) 131071;
          Var_94 = (P_14 & Var_99);
          mercury_drive__x32_fb_write_7_p_0(Var_93, Over_17, Var_94, S_9, V_13);
        }
        else
        {
          MR_Integer Var_100 = (MR_Integer) 16384;
          MR_Integer Var_101;

          succeeded = (P_14 >= Var_100);
          if (succeeded)
          {
            Var_101 = (MR_Integer) 17408;
            succeeded = (P_14 < Var_101);
          }
          if (succeeded)
          {
            MR_Integer Var_102;
            MR_Integer Var_103 = (MR_Integer) 16384;
            MR_Integer Var_104;
            MR_Integer Off_135;

            Var_102 = (MR_Integer) ((MR_Unsigned) P_14 - (MR_Unsigned) Var_103);
            Var_104 = (MR_Integer) 1023;
            Off_135 = (Var_102 & Var_104);
            succeeded = (S_9 == (MR_Integer) 4);
            if (succeeded)
            {
              MR_Integer Var_105;
              MR_Integer Var_106;
              MR_Integer Var_108;
              MR_Integer Var_109 = (MR_Integer) 1020;
              MR_Integer Var_110;
              MR_Integer Var_111;
              MR_Integer Var_112;
              MR_Integer Var_114;
              MR_Integer Var_115;
              MR_Integer Var_116;
              MR_Integer Var_117;
              MR_Integer Var_118;

              Var_108 = (Off_135 & Var_109);
              Var_105 = mercury_drive__x32_sh_reg_off_1_f_0(Var_108);
              Var_110 = (MR_Integer) 16;
              Var_106 = (V_13 >> Var_110);
              mercury_drive__x32_reg_write16_5_p_0(C_7, Var_105, Var_106);
              Var_116 = (MR_Integer) 1020;
              Var_115 = (Off_135 & Var_116);
              Var_117 = (MR_Integer) 2;
              Var_114 = (MR_Integer) ((MR_Unsigned) Var_115 + (MR_Unsigned) Var_117);
              Var_111 = mercury_drive__x32_sh_reg_off_1_f_0(Var_114);
              Var_118 = (MR_Integer) 65535;
              Var_112 = (V_13 & Var_118);
              mercury_drive__x32_reg_write16_5_p_0(C_7, Var_111, Var_112);
            }
            else
            {
              succeeded = (S_9 == (MR_Integer) 2);
              if (succeeded)
              {
                MR_Integer Var_119;
                MR_Integer Var_121;
                MR_Integer Var_122 = (MR_Integer) 1022;

                Var_121 = (Off_135 & Var_122);
                Var_119 = mercury_drive__x32_sh_reg_off_1_f_0(Var_121);
                mercury_drive__x32_reg_write16_5_p_0(C_7, Var_119, V_13);
              }
              else
              {
                MR_Integer RO_18;
                MR_Integer Old_19;
                MR_Integer NW_20;
                MR_Integer Var_123;
                MR_Integer Var_124 = (MR_Integer) 1022;
                MR_Integer Var_126;
                MR_Integer Var_127;

                Var_123 = (Off_135 & Var_124);
                RO_18 = mercury_drive__x32_sh_reg_off_1_f_0(Var_123);
                mercury_drive__x32_sh_reg_read16_5_p_0(C_7, RO_18, &Old_19);
                Var_127 = (MR_Integer) 1;
                Var_126 = (Off_135 & Var_127);
                succeeded = (Var_126 == (MR_Integer) 0);
                if (succeeded)
                {
                  MR_Integer Var_128;
                  MR_Integer Var_129 = (MR_Integer) 255;
                  MR_Integer Var_130;
                  MR_Integer Var_131;

                  Var_128 = (Old_19 & Var_129);
                  Var_131 = (MR_Integer) 8;
                  Var_130 = (V_13 << Var_131);
                  NW_20 = (Var_128 | Var_130);
                }
                else
                {
                  MR_Integer Var_132;
                  MR_Integer Var_133 = (MR_Integer) 65280;

                  Var_132 = (Old_19 & Var_133);
                  NW_20 = (Var_132 | V_13);
                }
                mercury_drive__x32_reg_write16_5_p_0(C_7, RO_18, NW_20);
              }
            }
          }
        }
      }
    }
  }
}

static void MR_CALL 
mercury_drive__sh2_div_write_5_p_0(
  MR_Integer C_6,
  MR_Integer A_7,
  MR_Integer V_8)
{
  {
    MR_bool succeeded;
    MR_Integer Base_10;
    MR_Integer R_11;
    MR_Integer Var_22;
    MR_Integer Var_89 = (MR_Integer) 299264;
    MR_Integer Var_90;
    MR_Integer Var_91 = (MR_Integer) 64;

    Var_90 = (MR_Integer) ((MR_Unsigned) C_6 * (MR_Unsigned) Var_91);
    Base_10 = (MR_Integer) ((MR_Unsigned) Var_89 + (MR_Unsigned) Var_90);
    Var_22 = (MR_Integer) 28;
    R_11 = (A_7 & Var_22);
    succeeded = (R_11 == (MR_Integer) 0);
    if (succeeded)
    {
      MR_Integer Var_23;
      MR_Integer Var_24;
      MR_Integer Var_26 = (MR_Integer) 26;
      MR_Integer Var_27;

      Var_23 = (MR_Integer) ((MR_Unsigned) Base_10 + (MR_Unsigned) Var_26);
      Var_27 = (MR_Integer) 4294967295;
      Var_24 = (V_8 & Var_27);
{
#define MR_PROC_LABEL mercury_drive__sh2_div_write_5_p_0

	MR_Integer I;
	MR_Integer V;
	MR_Word IO0;
	MR_Word IO;

	I = Var_23 ;
	V = Var_24 ;
	IO0 = (MR_Word)(MR_Integer) 0 ;
		{
md_cells[(unsigned) I] = (unsigned) V; IO = IO0;

		;}
#undef MR_PROC_LABEL
}
    }
    else
    {
      succeeded = (R_11 == (MR_Integer) 4);
      if (succeeded)
      {
        MR_Integer Dvsr0_12;
        MR_Integer Dvsr_13;
        MR_Integer Dvd_14;
        MR_Integer Q_15;
        MR_Integer Rem_16;
        MR_Integer Var_28;
        MR_Integer Var_30 = (MR_Integer) 26;
        MR_Integer Var_31;
        MR_Integer Var_32;
        MR_Integer Var_37;
        MR_Integer Var_39;
        MR_Integer Var_40;
        MR_Integer Var_42;
        MR_Integer Var_43;
        MR_Integer Var_45;

        Var_28 = (MR_Integer) ((MR_Unsigned) Base_10 + (MR_Unsigned) Var_30);
{
#define MR_PROC_LABEL mercury_drive__sh2_div_write_5_p_0

	MR_Integer I;
	MR_Integer V;
	MR_Word IO0;
	MR_Word IO;

	I = Var_28 ;
	IO0 = (MR_Word)(MR_Integer) 0 ;
		{
V = md_cells[(unsigned) I]; IO = IO0;

		;}
#undef MR_PROC_LABEL
	 Dvsr0_12  = V;
}
        Var_31 = (MR_Integer) 4;
        Dvsr_13 = mercury_drive__signed_2_f_0(Dvsr0_12, Var_31);
        Var_32 = (MR_Integer) 4;
        Dvd_14 = mercury_drive__signed_2_f_0(V_8, Var_32);
        succeeded = (Dvsr_13 == (MR_Integer) 0);
        if (succeeded)
        {
          Q_15 = (MR_Integer) 2147483647;
          Rem_16 = (MR_Integer) 0;
        }
        else
        {
          MR_Integer Var_33;
          MR_Integer Var_34;
          MR_Integer Var_35;
          MR_Integer Var_36;

          Var_33 = mercury__int__f_47_47_2_f_0(Dvd_14, Dvsr_13);
          Var_34 = (MR_Integer) 4294967295;
          Q_15 = (Var_33 & Var_34);
          Var_35 = mercury__int__rem_2_f_0(Dvd_14, Dvsr_13);
          Var_36 = (MR_Integer) 4294967295;
          Rem_16 = (Var_35 & Var_36);
        }
        Var_39 = (MR_Integer) 29;
        Var_37 = (MR_Integer) ((MR_Unsigned) Base_10 + (MR_Unsigned) Var_39);
{
#define MR_PROC_LABEL mercury_drive__sh2_div_write_5_p_0

	MR_Integer I;
	MR_Integer V;
	MR_Word IO0;
	MR_Word IO;

	I = Var_37 ;
	V = Q_15 ;
	IO0 = (MR_Word)(MR_Integer) 0 ;
		{
md_cells[(unsigned) I] = (unsigned) V; IO = IO0;

		;}
#undef MR_PROC_LABEL
}
        Var_42 = (MR_Integer) 28;
        Var_40 = (MR_Integer) ((MR_Unsigned) Base_10 + (MR_Unsigned) Var_42);
{
#define MR_PROC_LABEL mercury_drive__sh2_div_write_5_p_0

	MR_Integer I;
	MR_Integer V;
	MR_Word IO0;
	MR_Word IO;

	I = Var_40 ;
	V = Rem_16 ;
	IO0 = (MR_Word)(MR_Integer) 0 ;
		{
md_cells[(unsigned) I] = (unsigned) V; IO = IO0;

		;}
#undef MR_PROC_LABEL
}
        Var_45 = (MR_Integer) 27;
        Var_43 = (MR_Integer) ((MR_Unsigned) Base_10 + (MR_Unsigned) Var_45);
{
#define MR_PROC_LABEL mercury_drive__sh2_div_write_5_p_0

	MR_Integer I;
	MR_Integer V;
	MR_Word IO0;
	MR_Word IO;

	I = Var_43 ;
	V = Q_15 ;
	IO0 = (MR_Word)(MR_Integer) 0 ;
		{
md_cells[(unsigned) I] = (unsigned) V; IO = IO0;

		;}
#undef MR_PROC_LABEL
}
      }
      else
      {
        switch (R_11) {
          default:
            succeeded = MR_FALSE;
            break;
          case (MR_Integer) 16:
            succeeded = MR_TRUE;
            break;
          case (MR_Integer) 24:
            succeeded = MR_TRUE;
            break;
        }
        if (succeeded)
        {
          MR_Integer Var_46;
          MR_Integer Var_47;
          MR_Integer Var_49 = (MR_Integer) 28;
          MR_Integer Var_50;

          Var_46 = (MR_Integer) ((MR_Unsigned) Base_10 + (MR_Unsigned) Var_49);
          Var_50 = (MR_Integer) 4294967295;
          Var_47 = (V_8 & Var_50);
{
#define MR_PROC_LABEL mercury_drive__sh2_div_write_5_p_0

	MR_Integer I;
	MR_Integer V;
	MR_Word IO0;
	MR_Word IO;

	I = Var_46 ;
	V = Var_47 ;
	IO0 = (MR_Word)(MR_Integer) 0 ;
		{
md_cells[(unsigned) I] = (unsigned) V; IO = IO0;

		;}
#undef MR_PROC_LABEL
}
        }
        else
        {
          switch (R_11) {
            default:
              succeeded = MR_FALSE;
              break;
            case (MR_Integer) 20:
              succeeded = MR_TRUE;
              break;
            case (MR_Integer) 28:
              succeeded = MR_TRUE;
              break;
          }
          if (succeeded)
          {
            MR_Integer Hi0_17;
            MR_Integer Hi_18;
            MR_Integer Num_19;
            MR_Integer Var_51;
            MR_Integer Var_53 = (MR_Integer) 26;
            MR_Integer Var_54;
            MR_Integer Var_56;
            MR_Integer Var_57;
            MR_Integer Var_58;
            MR_Integer Var_59;
            MR_Integer Var_60;
            MR_Integer Var_61;
            MR_Integer Var_62;
            MR_Integer Var_67;
            MR_Integer Var_69;
            MR_Integer Var_70;
            MR_Integer Var_72;
            MR_Integer Var_73;
            MR_Integer Var_75;
            MR_Integer Dvsr0_76;
            MR_Integer Dvsr_77;
            MR_Integer Q_78;
            MR_Integer Rem_79;

            Var_51 = (MR_Integer) ((MR_Unsigned) Base_10 + (MR_Unsigned) Var_53);
{
#define MR_PROC_LABEL mercury_drive__sh2_div_write_5_p_0

	MR_Integer I;
	MR_Integer V;
	MR_Word IO0;
	MR_Word IO;

	I = Var_51 ;
	IO0 = (MR_Word)(MR_Integer) 0 ;
		{
V = md_cells[(unsigned) I]; IO = IO0;

		;}
#undef MR_PROC_LABEL
	 Dvsr0_76  = V;
}
            Var_56 = (MR_Integer) 28;
            Var_54 = (MR_Integer) ((MR_Unsigned) Base_10 + (MR_Unsigned) Var_56);
{
#define MR_PROC_LABEL mercury_drive__sh2_div_write_5_p_0

	MR_Integer I;
	MR_Integer V;
	MR_Word IO0;
	MR_Word IO;

	I = Var_54 ;
	IO0 = (MR_Word)(MR_Integer) 0 ;
		{
V = md_cells[(unsigned) I]; IO = IO0;

		;}
#undef MR_PROC_LABEL
	 Hi0_17  = V;
}
            Var_57 = (MR_Integer) 4;
            Dvsr_77 = mercury_drive__signed_2_f_0(Dvsr0_76, Var_57);
            Var_58 = (MR_Integer) 4;
            Hi_18 = mercury_drive__signed_2_f_0(Hi0_17, Var_58);
            Var_60 = (MR_Integer) 32;
            Var_59 = (Hi_18 << Var_60);
            Var_62 = (MR_Integer) 4294967295;
            Var_61 = (V_8 & Var_62);
            Num_19 = (Var_59 | Var_61);
            succeeded = (Dvsr_77 == (MR_Integer) 0);
            if (succeeded)
            {
              Q_78 = (MR_Integer) 2147483647;
              Rem_79 = (MR_Integer) 0;
            }
            else
            {
              MR_Integer Var_63;
              MR_Integer Var_64;
              MR_Integer Var_65;
              MR_Integer Var_66;

              Var_63 = mercury__int__f_47_47_2_f_0(Num_19, Dvsr_77);
              Var_64 = (MR_Integer) 4294967295;
              Q_78 = (Var_63 & Var_64);
              Var_65 = mercury__int__rem_2_f_0(Num_19, Dvsr_77);
              Var_66 = (MR_Integer) 4294967295;
              Rem_79 = (Var_65 & Var_66);
            }
            Var_69 = (MR_Integer) 29;
            Var_67 = (MR_Integer) ((MR_Unsigned) Base_10 + (MR_Unsigned) Var_69);
{
#define MR_PROC_LABEL mercury_drive__sh2_div_write_5_p_0

	MR_Integer I;
	MR_Integer V;
	MR_Word IO0;
	MR_Word IO;

	I = Var_67 ;
	V = Q_78 ;
	IO0 = (MR_Word)(MR_Integer) 0 ;
		{
md_cells[(unsigned) I] = (unsigned) V; IO = IO0;

		;}
#undef MR_PROC_LABEL
}
            Var_72 = (MR_Integer) 28;
            Var_70 = (MR_Integer) ((MR_Unsigned) Base_10 + (MR_Unsigned) Var_72);
{
#define MR_PROC_LABEL mercury_drive__sh2_div_write_5_p_0

	MR_Integer I;
	MR_Integer V;
	MR_Word IO0;
	MR_Word IO;

	I = Var_70 ;
	V = Rem_79 ;
	IO0 = (MR_Word)(MR_Integer) 0 ;
		{
md_cells[(unsigned) I] = (unsigned) V; IO = IO0;

		;}
#undef MR_PROC_LABEL
}
            Var_75 = (MR_Integer) 27;
            Var_73 = (MR_Integer) ((MR_Unsigned) Base_10 + (MR_Unsigned) Var_75);
{
#define MR_PROC_LABEL mercury_drive__sh2_div_write_5_p_0

	MR_Integer I;
	MR_Integer V;
	MR_Word IO0;
	MR_Word IO;

	I = Var_73 ;
	V = Q_78 ;
	IO0 = (MR_Word)(MR_Integer) 0 ;
		{
md_cells[(unsigned) I] = (unsigned) V; IO = IO0;

		;}
#undef MR_PROC_LABEL
}
          }
        }
      }
    }
  }
}

static MR_Integer MR_CALL 
mercury_drive__signed12_1_f_0(
  MR_Integer V_3)
{
  {
    MR_Integer HeadVar__2_2;
    MR_Integer Var_4;
    MR_Integer Var_5;
    MR_Integer Var_6 = (MR_Integer) 4095;
    MR_Integer Var_7;
    MR_Integer Var_8;

    Var_5 = (V_3 & Var_6);
    Var_7 = (MR_Integer) 2048;
    Var_4 = (Var_5 ^ Var_7);
    Var_8 = (MR_Integer) 2048;
    HeadVar__2_2 = (MR_Integer) ((MR_Unsigned) Var_4 - (MR_Unsigned) Var_8);
    return HeadVar__2_2;
  }
}

static void MR_CALL 
mercury_drive__sh2_fetch16_4_p_0(
  MR_Integer C_5,
  MR_Integer * V_6)
{
  {
    MR_Integer Base_8;
    MR_Integer P_9;
    MR_Integer Var_12;
    MR_Integer Var_14;
    MR_Integer Var_15;
    MR_Integer Var_17;
    MR_Integer Var_18;
    MR_Integer Var_20;
    MR_Integer Var_21;
    MR_Integer Var_22;
    MR_Integer Var_23;
    MR_Integer Var_25 = (MR_Integer) 299264;
    MR_Integer Var_26;
    MR_Integer Var_27 = (MR_Integer) 64;

    Var_26 = (MR_Integer) ((MR_Unsigned) C_5 * (MR_Unsigned) Var_27);
    Base_8 = (MR_Integer) ((MR_Unsigned) Var_25 + (MR_Unsigned) Var_26);
    Var_14 = (MR_Integer) 16;
    Var_12 = (MR_Integer) ((MR_Unsigned) Base_8 + (MR_Unsigned) Var_14);
{
#define MR_PROC_LABEL mercury_drive__sh2_fetch16_4_p_0

	MR_Integer I;
	MR_Integer V;
	MR_Word IO0;
	MR_Word IO;

	I = Var_12 ;
	IO0 = (MR_Word)(MR_Integer) 0 ;
		{
V = md_cells[(unsigned) I]; IO = IO0;

		;}
#undef MR_PROC_LABEL
	 P_9  = V;
}
    Var_15 = (MR_Integer) 2;
    mercury_drive__sh2_read_6_p_0(C_5, P_9, Var_15, V_6);
    Var_20 = (MR_Integer) 16;
    Var_17 = (MR_Integer) ((MR_Unsigned) Base_8 + (MR_Unsigned) Var_20);
    Var_22 = (MR_Integer) 2;
    Var_21 = (MR_Integer) ((MR_Unsigned) P_9 + (MR_Unsigned) Var_22);
    Var_23 = (MR_Integer) 4294967295;
    Var_18 = (Var_21 & Var_23);
{
#define MR_PROC_LABEL mercury_drive__sh2_fetch16_4_p_0

	MR_Integer I;
	MR_Integer V;
	MR_Word IO0;
	MR_Word IO;

	I = Var_17 ;
	V = Var_18 ;
	IO0 = (MR_Word)(MR_Integer) 0 ;
		{
md_cells[(unsigned) I] = (unsigned) V; IO = IO0;

		;}
#undef MR_PROC_LABEL
}
  }
}

static void MR_CALL 
mercury_drive__sh2_read_6_p_0(
  MR_Integer C_7,
  MR_Integer A0_8,
  MR_Integer S_9,
  MR_Integer * V_10)
{
  {
    MR_bool succeeded;
    MR_Integer A_12;
    MR_Integer Var_25 = (MR_Integer) 4294967295;
    MR_Integer Var_26;

    A_12 = (A0_8 & Var_25);
    Var_26 = (MR_Integer) 4294967040;
    succeeded = (A_12 >= Var_26);
    if (succeeded)
      mercury_drive__sh2_div_read_5_p_0(C_7, A_12, V_10);
    else
    {
      MR_Integer P_13;
      MR_Integer Var_28 = (MR_Integer) 268435455;
      MR_Integer Var_29;
      MR_Integer Var_30;

      P_13 = (A_12 & Var_28);
      Var_29 = (MR_Integer) 100663296;
      succeeded = (P_13 >= Var_29);
      if (succeeded)
      {
        Var_30 = (MR_Integer) 100925440;
        succeeded = (P_13 < Var_30);
      }
      if (succeeded)
      {
        MR_Integer Off_14;
        MR_Integer Var_31 = (MR_Integer) 262143;

        Off_14 = (P_13 & Var_31);
        succeeded = (S_9 == (MR_Integer) 1);
        if (succeeded)
        {
          MR_Integer Var_32;
          MR_Integer Var_34;

          Var_34 = mercury_drive__x32_sdram_0_f_0();
          Var_32 = (MR_Integer) ((MR_Unsigned) Var_34 + (MR_Unsigned) Off_14);
          mercury_drive__rd_4_p_0(Var_32, V_10);
        }
        else
        {
          succeeded = (S_9 == (MR_Integer) 2);
          if (succeeded)
          {
            MR_Integer B0_15;
            MR_Integer B1_16;
            MR_Integer Var_35;
            MR_Integer Var_37;
            MR_Integer Var_38;
            MR_Integer Var_40;
            MR_Integer Var_41;
            MR_Integer Var_42;
            MR_Integer Var_43;
            MR_Integer Var_44;
            MR_Integer Var_45;
            MR_Integer Var_46;

            Var_37 = mercury_drive__x32_sdram_0_f_0();
            Var_35 = (MR_Integer) ((MR_Unsigned) Var_37 + (MR_Unsigned) Off_14);
            mercury_drive__rd_4_p_0(Var_35, &B0_15);
            Var_40 = mercury_drive__x32_sdram_0_f_0();
            Var_43 = (MR_Integer) 1;
            Var_42 = (MR_Integer) ((MR_Unsigned) Off_14 + (MR_Unsigned) Var_43);
            Var_44 = (MR_Integer) 262143;
            Var_41 = (Var_42 & Var_44);
            Var_38 = (MR_Integer) ((MR_Unsigned) Var_40 + (MR_Unsigned) Var_41);
            mercury_drive__rd_4_p_0(Var_38, &B1_16);
            Var_46 = (MR_Integer) 8;
            Var_45 = (B0_15 << Var_46);
            *V_10 = (Var_45 | B1_16);
          }
          else
          {
            MR_Integer B2_17;
            MR_Integer B3_18;
            MR_Integer Var_47;
            MR_Integer Var_49;
            MR_Integer Var_50;
            MR_Integer Var_52;
            MR_Integer Var_53;
            MR_Integer Var_54;
            MR_Integer Var_55;
            MR_Integer Var_56;
            MR_Integer Var_57;
            MR_Integer Var_59;
            MR_Integer Var_60;
            MR_Integer Var_61;
            MR_Integer Var_62;
            MR_Integer Var_63;
            MR_Integer Var_64;
            MR_Integer Var_66;
            MR_Integer Var_67;
            MR_Integer Var_68;
            MR_Integer Var_69;
            MR_Integer Var_70;
            MR_Integer Var_71;
            MR_Integer Var_72;
            MR_Integer Var_73;
            MR_Integer Var_74;
            MR_Integer Var_75;
            MR_Integer Var_76;
            MR_Integer Var_77;
            MR_Integer Var_78;
            MR_Integer B0_121;
            MR_Integer B1_122;

            Var_49 = mercury_drive__x32_sdram_0_f_0();
            Var_47 = (MR_Integer) ((MR_Unsigned) Var_49 + (MR_Unsigned) Off_14);
            mercury_drive__rd_4_p_0(Var_47, &B0_121);
            Var_52 = mercury_drive__x32_sdram_0_f_0();
            Var_55 = (MR_Integer) 1;
            Var_54 = (MR_Integer) ((MR_Unsigned) Off_14 + (MR_Unsigned) Var_55);
            Var_56 = (MR_Integer) 262143;
            Var_53 = (Var_54 & Var_56);
            Var_50 = (MR_Integer) ((MR_Unsigned) Var_52 + (MR_Unsigned) Var_53);
            mercury_drive__rd_4_p_0(Var_50, &B1_122);
            Var_59 = mercury_drive__x32_sdram_0_f_0();
            Var_62 = (MR_Integer) 2;
            Var_61 = (MR_Integer) ((MR_Unsigned) Off_14 + (MR_Unsigned) Var_62);
            Var_63 = (MR_Integer) 262143;
            Var_60 = (Var_61 & Var_63);
            Var_57 = (MR_Integer) ((MR_Unsigned) Var_59 + (MR_Unsigned) Var_60);
            mercury_drive__rd_4_p_0(Var_57, &B2_17);
            Var_66 = mercury_drive__x32_sdram_0_f_0();
            Var_69 = (MR_Integer) 3;
            Var_68 = (MR_Integer) ((MR_Unsigned) Off_14 + (MR_Unsigned) Var_69);
            Var_70 = (MR_Integer) 262143;
            Var_67 = (Var_68 & Var_70);
            Var_64 = (MR_Integer) ((MR_Unsigned) Var_66 + (MR_Unsigned) Var_67);
            mercury_drive__rd_4_p_0(Var_64, &B3_18);
            Var_74 = (MR_Integer) 24;
            Var_73 = (B0_121 << Var_74);
            Var_76 = (MR_Integer) 16;
            Var_75 = (B1_122 << Var_76);
            Var_72 = (Var_73 | Var_75);
            Var_78 = (MR_Integer) 8;
            Var_77 = (B2_17 << Var_78);
            Var_71 = (Var_72 | Var_77);
            *V_10 = (Var_71 | B3_18);
          }
        }
      }
      else
      {
        MR_Integer Var_79 = (MR_Integer) 67108864;
        MR_Integer Var_80;

        succeeded = (P_13 >= Var_79);
        if (succeeded)
        {
          Var_80 = (MR_Integer) 67371008;
          succeeded = (P_13 < Var_80);
        }
        if (succeeded)
        {
          MR_Integer FC_19;
          MR_Integer Var_81;
          MR_Integer Var_83;
          MR_Integer Var_84;
          MR_Integer Var_85;
          MR_Integer Var_86;
          MR_Integer Var_88;
          MR_Integer Var_89;
          MR_Integer Var_90;
          MR_Integer Var_91;

          Var_83 = mercury_drive__x32_0_f_0();
          Var_84 = (MR_Integer) 21;
          Var_81 = (MR_Integer) ((MR_Unsigned) Var_83 + (MR_Unsigned) Var_84);
          mercury_drive__rd_4_p_0(Var_81, &FC_19);
          Var_88 = (MR_Integer) 1;
          Var_90 = (MR_Integer) 1;
          Var_89 = (FC_19 & Var_90);
          Var_85 = (MR_Integer) ((MR_Unsigned) Var_88 - (MR_Unsigned) Var_89);
          Var_91 = (MR_Integer) 131071;
          Var_86 = (P_13 & Var_91);
          mercury_drive__x32_fb_read_6_p_0(Var_85, Var_86, S_9, V_10);
        }
        else
        {
          MR_Integer Var_92 = (MR_Integer) 33554432;
          MR_Integer Var_93;

          succeeded = (P_13 >= Var_92);
          if (succeeded)
          {
            Var_93 = (MR_Integer) 37748736;
            succeeded = (P_13 < Var_93);
          }
          if (succeeded)
          {
            MR_Integer Var_94 = (MR_Integer) 4194303;
            MR_Integer Off_123 = (P_13 & Var_94);

            succeeded = (S_9 == (MR_Integer) 1);
            if (succeeded)
              *V_10 = mercury_drive__cart_1_f_0(Off_123);
            else
            {
              succeeded = (S_9 == (MR_Integer) 2);
              if (succeeded)
                *V_10 = mercury_drive__cart16_1_f_0(Off_123);
              else
                *V_10 = mercury_drive__cart32_1_f_0(Off_123);
            }
          }
          else
          {
            MR_Integer Var_95 = (MR_Integer) 16384;
            MR_Integer Var_96;

            succeeded = (P_13 >= Var_95);
            if (succeeded)
            {
              Var_96 = (MR_Integer) 17408;
              succeeded = (P_13 < Var_96);
            }
            if (succeeded)
            {
              MR_Integer Var_97;
              MR_Integer Var_98 = (MR_Integer) 16384;
              MR_Integer Var_99;
              MR_Integer Off_124;

              Var_97 = (MR_Integer) ((MR_Unsigned) P_13 - (MR_Unsigned) Var_98);
              Var_99 = (MR_Integer) 1023;
              Off_124 = (Var_97 & Var_99);
              succeeded = (S_9 == (MR_Integer) 4);
              if (succeeded)
              {
                MR_Integer H_20;
                MR_Integer L_21;
                MR_Integer Var_100;
                MR_Integer Var_102;
                MR_Integer Var_103 = (MR_Integer) 1020;
                MR_Integer Var_104;
                MR_Integer Var_106;
                MR_Integer Var_107;
                MR_Integer Var_108;
                MR_Integer Var_109;
                MR_Integer Var_110;
                MR_Integer Var_111;

                Var_102 = (Off_124 & Var_103);
                Var_100 = mercury_drive__x32_sh_reg_off_1_f_0(Var_102);
                mercury_drive__x32_sh_reg_read16_5_p_0(C_7, Var_100, &H_20);
                Var_108 = (MR_Integer) 1020;
                Var_107 = (Off_124 & Var_108);
                Var_109 = (MR_Integer) 2;
                Var_106 = (MR_Integer) ((MR_Unsigned) Var_107 + (MR_Unsigned) Var_109);
                Var_104 = mercury_drive__x32_sh_reg_off_1_f_0(Var_106);
                mercury_drive__x32_sh_reg_read16_5_p_0(C_7, Var_104, &L_21);
                Var_111 = (MR_Integer) 16;
                Var_110 = (H_20 << Var_111);
                *V_10 = (Var_110 | L_21);
              }
              else
              {
                MR_Integer W_22;
                MR_Integer Var_112;
                MR_Integer Var_114;
                MR_Integer Var_115 = (MR_Integer) 1022;

                Var_114 = (Off_124 & Var_115);
                Var_112 = mercury_drive__x32_sh_reg_off_1_f_0(Var_114);
                mercury_drive__x32_sh_reg_read16_5_p_0(C_7, Var_112, &W_22);
                succeeded = (S_9 == (MR_Integer) 1);
                if (succeeded)
                {
                  MR_Integer Var_116;
                  MR_Integer Var_117 = (MR_Integer) 1;

                  Var_116 = (Off_124 & Var_117);
                  succeeded = (Var_116 == (MR_Integer) 0);
                  if (succeeded)
                  {
                    MR_Integer Var_118 = (MR_Integer) 8;

                    *V_10 = (W_22 >> Var_118);
                  }
                  else
                  {
                    MR_Integer Var_119 = (MR_Integer) 255;

                    *V_10 = (W_22 & Var_119);
                  }
                }
                else
                  *V_10 = W_22;
              }
            }
            else
            {
              MR_Integer Var_120 = (MR_Integer) 4194304;

              succeeded = (P_13 < Var_120);
              if (succeeded)
              {
                succeeded = (S_9 == (MR_Integer) 1);
                if (succeeded)
                  *V_10 = mercury_drive__cart_1_f_0(P_13);
                else
                {
                  succeeded = (S_9 == (MR_Integer) 2);
                  if (succeeded)
                    *V_10 = mercury_drive__cart16_1_f_0(P_13);
                  else
                    *V_10 = mercury_drive__cart32_1_f_0(P_13);
                }
              }
              else
                *V_10 = (MR_Integer) 0;
            }
          }
        }
      }
    }
  }
}

static void MR_CALL 
mercury_drive__sh2_div_read_5_p_0(
  MR_Integer C_6,
  MR_Integer A_7,
  MR_Integer * V_8)
{
  {
    MR_bool succeeded;
    MR_Integer Base_10;
    MR_Integer R_11;
    MR_Integer Var_14;
    MR_Integer Var_25 = (MR_Integer) 299264;
    MR_Integer Var_26;
    MR_Integer Var_27 = (MR_Integer) 64;

    Var_26 = (MR_Integer) ((MR_Unsigned) C_6 * (MR_Unsigned) Var_27);
    Base_10 = (MR_Integer) ((MR_Unsigned) Var_25 + (MR_Unsigned) Var_26);
    Var_14 = (MR_Integer) 28;
    R_11 = (A_7 & Var_14);
    succeeded = (R_11 == (MR_Integer) 0);
    if (succeeded)
    {
      MR_Integer Var_15;
      MR_Integer Var_17 = (MR_Integer) 26;

      Var_15 = (MR_Integer) ((MR_Unsigned) Base_10 + (MR_Unsigned) Var_17);
{
#define MR_PROC_LABEL mercury_drive__sh2_div_read_5_p_0

	MR_Integer I;
	MR_Integer V;
	MR_Word IO0;
	MR_Word IO;

	I = Var_15 ;
	IO0 = (MR_Word)(MR_Integer) 0 ;
		{
V = md_cells[(unsigned) I]; IO = IO0;

		;}
#undef MR_PROC_LABEL
	 *V_8  = V;
}
    }
    else
    {
      switch (R_11) {
        default:
          succeeded = MR_FALSE;
          break;
        case (MR_Integer) 4:
          succeeded = MR_TRUE;
          break;
        case (MR_Integer) 20:
          succeeded = MR_TRUE;
          break;
        case (MR_Integer) 28:
          succeeded = MR_TRUE;
          break;
      }
      if (succeeded)
      {
        MR_Integer Var_18;
        MR_Integer Var_20 = (MR_Integer) 29;

        Var_18 = (MR_Integer) ((MR_Unsigned) Base_10 + (MR_Unsigned) Var_20);
{
#define MR_PROC_LABEL mercury_drive__sh2_div_read_5_p_0

	MR_Integer I;
	MR_Integer V;
	MR_Word IO0;
	MR_Word IO;

	I = Var_18 ;
	IO0 = (MR_Word)(MR_Integer) 0 ;
		{
V = md_cells[(unsigned) I]; IO = IO0;

		;}
#undef MR_PROC_LABEL
	 *V_8  = V;
}
      }
      else
      {
        switch (R_11) {
          default:
            succeeded = MR_FALSE;
            break;
          case (MR_Integer) 16:
            succeeded = MR_TRUE;
            break;
          case (MR_Integer) 24:
            succeeded = MR_TRUE;
            break;
        }
        if (succeeded)
        {
          MR_Integer Var_21;
          MR_Integer Var_23 = (MR_Integer) 28;

          Var_21 = (MR_Integer) ((MR_Unsigned) Base_10 + (MR_Unsigned) Var_23);
{
#define MR_PROC_LABEL mercury_drive__sh2_div_read_5_p_0

	MR_Integer I;
	MR_Integer V;
	MR_Word IO0;
	MR_Word IO;

	I = Var_21 ;
	IO0 = (MR_Word)(MR_Integer) 0 ;
		{
V = md_cells[(unsigned) I]; IO = IO0;

		;}
#undef MR_PROC_LABEL
	 *V_8  = V;
}
        }
        else
          *V_8 = (MR_Integer) 0;
      }
    }
  }
}

static void MR_CALL 
mercury_drive__x32_sh_reg_read16_5_p_0(
  MR_Integer C_6,
  MR_Integer Off_7,
  MR_Integer * V_8)
{
  {
    MR_bool succeeded = (Off_7 == (MR_Integer) 256);

    if (succeeded)
    {
      MR_Integer Ad_10;
      MR_Integer M_11;
      MR_Integer Var_14;
      MR_Integer Var_16 = (MR_Integer) 299392;
      MR_Integer Var_17 = (MR_Integer) 0;
      MR_Integer Var_18;
      MR_Integer Var_20;
      MR_Integer Var_21;
      MR_Integer Var_22;
      MR_Integer Var_23;
      MR_Integer Var_24;
      MR_Integer Var_25;
      MR_Integer Var_26;
      MR_Integer Var_27;
      MR_Integer Var_28;
      MR_Integer Var_29;
      MR_Integer Var_30;
      MR_Integer Var_31;

      Var_14 = (MR_Integer) ((MR_Unsigned) Var_16 + (MR_Unsigned) Var_17);
{
#define MR_PROC_LABEL mercury_drive__x32_sh_reg_read16_5_p_0

	MR_Integer I;
	MR_Integer V;
	MR_Word IO0;
	MR_Word IO;

	I = Var_14 ;
	IO0 = (MR_Word)(MR_Integer) 0 ;
		{
V = md_cells[(unsigned) I]; IO = IO0;

		;}
#undef MR_PROC_LABEL
	 Ad_10  = V;
}
      Var_21 = (MR_Integer) 299392;
      Var_22 = (MR_Integer) 3;
      Var_20 = (MR_Integer) ((MR_Unsigned) Var_21 + (MR_Unsigned) Var_22);
      Var_18 = (MR_Integer) ((MR_Unsigned) Var_20 + (MR_Unsigned) C_6);
{
#define MR_PROC_LABEL mercury_drive__x32_sh_reg_read16_5_p_0

	MR_Integer I;
	MR_Integer V;
	MR_Word IO0;
	MR_Word IO;

	I = Var_18 ;
	IO0 = (MR_Word)(MR_Integer) 0 ;
		{
V = md_cells[(unsigned) I]; IO = IO0;

		;}
#undef MR_PROC_LABEL
	 M_11  = V;
}
      Var_25 = (MR_Integer) 32768;
      Var_24 = (Ad_10 & Var_25);
      Var_28 = (MR_Integer) 1;
      Var_27 = (Ad_10 & Var_28);
      Var_29 = (MR_Integer) 9;
      Var_26 = (Var_27 << Var_29);
      Var_23 = (Var_24 | Var_26);
      Var_31 = (MR_Integer) 15;
      Var_30 = (M_11 & Var_31);
      *V_8 = (Var_23 | Var_30);
    }
    else
      mercury_drive__x32_reg_read16_4_p_0(Off_7, V_8);
  }
}

static MR_Integer MR_CALL 
mercury_drive__x32_sh_reg_off_1_f_0(
  MR_Integer Off_3)
{
  {
    MR_bool succeeded;
    MR_Integer HeadVar__2_2;
    MR_Integer Var_4 = (MR_Integer) 256;

    succeeded = (Off_3 < Var_4);
    if (succeeded)
    {
      MR_Integer Var_5 = (MR_Integer) 256;

      HeadVar__2_2 = (MR_Integer) ((MR_Unsigned) Off_3 + (MR_Unsigned) Var_5);
    }
    else
    {
      MR_Integer Var_6 = (MR_Integer) 512;

      succeeded = (Off_3 < Var_6);
      if (succeeded)
      {
        MR_Integer Var_7 = (MR_Integer) 128;

        HeadVar__2_2 = (MR_Integer) ((MR_Unsigned) Off_3 + (MR_Unsigned) Var_7);
      }
      else
        HeadVar__2_2 = Off_3;
    }
    return HeadVar__2_2;
  }
}

static void MR_CALL 
mercury_drive__x32_fb_read_6_p_0(
  MR_Integer FB_7,
  MR_Integer Off_8,
  MR_Integer S_9,
  MR_Integer * V_10)
{
  {
    MR_bool succeeded = (S_9 == (MR_Integer) 4);

    if (succeeded)
    {
      MR_Integer H_12;
      MR_Integer L_13;
      MR_Integer Var_17 = (MR_Integer) 2;
      MR_Integer Var_19;
      MR_Integer Var_20;
      MR_Integer Var_22;
      MR_Integer Var_23;
      MR_Integer Var_24;

      mercury_drive__x32_fb_read_6_p_0(FB_7, Off_8, Var_17, &H_12);
      Var_22 = (MR_Integer) 2;
      Var_19 = (MR_Integer) ((MR_Unsigned) Off_8 + (MR_Unsigned) Var_22);
      Var_20 = (MR_Integer) 2;
      mercury_drive__x32_fb_read_6_p_0(FB_7, Var_19, Var_20, &L_13);
      Var_24 = (MR_Integer) 16;
      Var_23 = (H_12 << Var_24);
      *V_10 = (Var_23 | L_13);
    }
    else
    {
      MR_Integer W_14;
      MR_Integer Var_25;
      MR_Integer Var_27;
      MR_Integer Var_28;
      MR_Integer Var_29;
      MR_Integer Var_30;
      MR_Integer Var_31;

      succeeded = (FB_7 == (MR_Integer) 0);
      if (succeeded)
        Var_27 = (MR_Integer) 565248;
      else
        Var_27 = (MR_Integer) 630784;
      Var_30 = (MR_Integer) 131071;
      Var_29 = (Off_8 & Var_30);
      Var_31 = (MR_Integer) 1;
      Var_28 = (Var_29 >> Var_31);
      Var_25 = (MR_Integer) ((MR_Unsigned) Var_27 + (MR_Unsigned) Var_28);
{
#define MR_PROC_LABEL mercury_drive__x32_fb_read_6_p_0

	MR_Integer I;
	MR_Integer V;
	MR_Word IO0;
	MR_Word IO;

	I = Var_25 ;
	IO0 = (MR_Word)(MR_Integer) 0 ;
		{
V = md_cells[(unsigned) I]; IO = IO0;

		;}
#undef MR_PROC_LABEL
	 W_14  = V;
}
      succeeded = (S_9 == (MR_Integer) 1);
      if (succeeded)
      {
        MR_Integer Var_32;
        MR_Integer Var_33 = (MR_Integer) 1;

        Var_32 = (Off_8 & Var_33);
        succeeded = (Var_32 == (MR_Integer) 0);
        if (succeeded)
        {
          MR_Integer Var_34 = (MR_Integer) 8;

          *V_10 = (W_14 >> Var_34);
        }
        else
        {
          MR_Integer Var_35 = (MR_Integer) 255;

          *V_10 = (W_14 & Var_35);
        }
      }
      else
        *V_10 = W_14;
    }
  }
}

static MR_Integer MR_CALL 
mercury_drive__x32_sdram_0_f_0(void)
{
  {
    MR_Integer HeadVar__1_1 = (MR_Integer) 303104;

    return HeadVar__1_1;
  }
}

static void MR_CALL 
mercury_drive__x32_draw_line_3_p_0(
  MR_Integer Y_4)
{
  {
    MR_bool succeeded;
    MR_Integer ModeReg_6;
    MR_Integer M_7;
    MR_Integer Var_17;
    MR_Integer Var_19 = (MR_Integer) 299392;
    MR_Integer Var_20 = (MR_Integer) 16;
    MR_Integer Var_21;

    Var_17 = (MR_Integer) ((MR_Unsigned) Var_19 + (MR_Unsigned) Var_20);
{
#define MR_PROC_LABEL mercury_drive__x32_draw_line_3_p_0

	MR_Integer I;
	MR_Integer V;
	MR_Word IO0;
	MR_Word IO;

	I = Var_17 ;
	IO0 = (MR_Word)(MR_Integer) 0 ;
		{
V = md_cells[(unsigned) I]; IO = IO0;

		;}
#undef MR_PROC_LABEL
	 ModeReg_6  = V;
}
    Var_21 = (MR_Integer) 3;
    M_7 = (ModeReg_6 & Var_21);
    succeeded = (M_7 == (MR_Integer) 0);
    if (!(succeeded))
    {
      MR_Integer PRI_8;
      MR_Integer FC_9;
      MR_Integer DispFB_10;
      MR_Integer Shift_11;
      MR_Integer MDMode_12;
      MR_Integer W_13;
      MR_Integer LineOff_14;
      MR_Integer Var_22;
      MR_Integer Var_23 = (MR_Integer) 7;
      MR_Integer Var_24;
      MR_Integer Var_25;
      MR_Integer Var_27;
      MR_Integer Var_28;
      MR_Integer Var_29;
      MR_Integer Var_30;
      MR_Integer Var_32;
      MR_Integer Var_33;
      MR_Integer Var_34;
      MR_Integer Var_36;
      MR_Integer Var_37;
      MR_Integer Var_40;
      MR_Integer Var_42;
      MR_Integer Var_38;
      MR_Integer Var_39;

      Var_22 = (ModeReg_6 >> Var_23);
      Var_24 = (MR_Integer) 1;
      PRI_8 = (Var_22 & Var_24);
      Var_27 = (MR_Integer) 299392;
      Var_28 = (MR_Integer) 21;
      Var_25 = (MR_Integer) ((MR_Unsigned) Var_27 + (MR_Unsigned) Var_28);
{
#define MR_PROC_LABEL mercury_drive__x32_draw_line_3_p_0

	MR_Integer I;
	MR_Integer V;
	MR_Word IO0;
	MR_Word IO;

	I = Var_25 ;
	IO0 = (MR_Word)(MR_Integer) 0 ;
		{
V = md_cells[(unsigned) I]; IO = IO0;

		;}
#undef MR_PROC_LABEL
	 FC_9  = V;
}
      Var_29 = (MR_Integer) 1;
      DispFB_10 = (FC_9 & Var_29);
      Var_32 = (MR_Integer) 299392;
      Var_33 = (MR_Integer) 17;
      Var_30 = (MR_Integer) ((MR_Unsigned) Var_32 + (MR_Unsigned) Var_33);
{
#define MR_PROC_LABEL mercury_drive__x32_draw_line_3_p_0

	MR_Integer I;
	MR_Integer V;
	MR_Word IO0;
	MR_Word IO;

	I = Var_30 ;
	IO0 = (MR_Word)(MR_Integer) 0 ;
		{
V = md_cells[(unsigned) I]; IO = IO0;

		;}
#undef MR_PROC_LABEL
	 Shift_11  = V;
}
      Var_36 = (MR_Integer) 131712;
      Var_37 = (MR_Integer) 12;
      Var_34 = (MR_Integer) ((MR_Unsigned) Var_36 + (MR_Unsigned) Var_37);
{
#define MR_PROC_LABEL mercury_drive__x32_draw_line_3_p_0

	MR_Integer I;
	MR_Integer V;
	MR_Word IO0;
	MR_Word IO;

	I = Var_34 ;
	IO0 = (MR_Word)(MR_Integer) 0 ;
		{
V = md_cells[(unsigned) I]; IO = IO0;

		;}
#undef MR_PROC_LABEL
	 MDMode_12  = V;
}
      Var_39 = (MR_Integer) 1;
      Var_38 = (MDMode_12 & Var_39);
      succeeded = (Var_38 == (MR_Integer) 1);
      if (succeeded)
        W_13 = (MR_Integer) 320;
      else
        W_13 = (MR_Integer) 256;
      succeeded = (DispFB_10 == (MR_Integer) 0);
      if (succeeded)
        Var_42 = (MR_Integer) 565248;
      else
        Var_42 = (MR_Integer) 630784;
      Var_40 = (MR_Integer) ((MR_Unsigned) Var_42 + (MR_Unsigned) Y_4);
{
#define MR_PROC_LABEL mercury_drive__x32_draw_line_3_p_0

	MR_Integer I;
	MR_Integer V;
	MR_Word IO0;
	MR_Word IO;

	I = Var_40 ;
	IO0 = (MR_Word)(MR_Integer) 0 ;
		{
V = md_cells[(unsigned) I]; IO = IO0;

		;}
#undef MR_PROC_LABEL
	 LineOff_14  = V;
}
      succeeded = (M_7 == (MR_Integer) 1);
      if (succeeded)
      {
        MR_Integer Var_43 = (MR_Integer) 0;
        MR_Integer Var_44;
        MR_Integer Var_45;
        MR_Integer Var_47 = (MR_Integer) 320;
        MR_Integer Var_48;

        Var_44 = (MR_Integer) ((MR_Unsigned) Y_4 * (MR_Unsigned) Var_47);
        Var_48 = (MR_Integer) 1;
        Var_45 = (Shift_11 & Var_48);
        mercury_drive__x32_line_packed_9_p_0(Var_43, W_13, Var_44, DispFB_10, LineOff_14, Var_45, PRI_8);
      }
      else
      {
        succeeded = (M_7 == (MR_Integer) 2);
        if (succeeded)
        {
          MR_Integer Var_49 = (MR_Integer) 0;
          MR_Integer Var_50;
          MR_Integer Var_52 = (MR_Integer) 320;

          Var_50 = (MR_Integer) ((MR_Unsigned) Y_4 * (MR_Unsigned) Var_52);
          mercury_drive__x32_line_direct_8_p_0(Var_49, W_13, Var_50, DispFB_10, LineOff_14, PRI_8);
        }
        else
        {
          MR_Integer Var_53 = (MR_Integer) 0;
          MR_Integer Var_54;
          MR_Integer Var_56 = (MR_Integer) 320;

          Var_54 = (MR_Integer) ((MR_Unsigned) Y_4 * (MR_Unsigned) Var_56);
          mercury_drive__x32_line_rle_8_p_0(Var_53, W_13, Var_54, DispFB_10, LineOff_14, PRI_8);
        }
      }
    }
  }
}

static void MR_CALL 
mercury_drive__x32_line_rle_8_p_0(
  MR_Integer X_9,
  MR_Integer W_10,
  MR_Integer Row_11,
  MR_Integer FB_12,
  MR_Integer WPtr_13,
  MR_Integer PRI_14)
{
  while (MR_TRUE)
  {
    MR_bool succeeded = (X_9 < W_10);

    // setup for model_det tailcalls optimized into a loop
    ;
    if (succeeded)
    {
      MR_Integer RW_16;
      MR_Integer RunLen_17;
      MR_Integer Idx_18;
      MR_Integer CW_19;
      MR_Integer RGBA_20;
      MR_Integer XEnd_21;
      MR_Integer Var_24;
      MR_Integer Var_26;
      MR_Integer Var_27;
      MR_Integer Var_28;
      MR_Integer Var_29;
      MR_Integer Var_30;
      MR_Integer Var_31;
      MR_Integer Var_32;
      MR_Integer Var_33;
      MR_Integer Var_34;
      MR_Integer Var_35;
      MR_Integer Var_37;
      MR_Integer Var_38;
      MR_Integer Var_40;
      MR_Integer Var_41;
      MR_Integer Var_42;
      MR_Integer Var_43;
      MR_Integer Var_45;
      MR_Integer Var_46;
      MR_Integer Var_47;
      MR_Integer Var_48;
      MR_Integer Var_50;
      MR_Integer next_value_of_X_9;
      MR_Integer next_value_of_WPtr_13;

      succeeded = (FB_12 == (MR_Integer) 0);
      if (succeeded)
        Var_26 = (MR_Integer) 565248;
      else
        Var_26 = (MR_Integer) 630784;
      Var_28 = (MR_Integer) 65535;
      Var_27 = (WPtr_13 & Var_28);
      Var_24 = (MR_Integer) ((MR_Unsigned) Var_26 + (MR_Unsigned) Var_27);
{
#define MR_PROC_LABEL mercury_drive__x32_line_rle_8_p_0

	MR_Integer I;
	MR_Integer V;
	MR_Word IO0;
	MR_Word IO;

	I = Var_24 ;
	IO0 = (MR_Word)(MR_Integer) 0 ;
		{
V = md_cells[(unsigned) I]; IO = IO0;

		;}
#undef MR_PROC_LABEL
	 RW_16  = V;
}
      Var_31 = (MR_Integer) 8;
      Var_30 = (RW_16 >> Var_31);
      Var_32 = (MR_Integer) 255;
      Var_29 = (Var_30 & Var_32);
      Var_33 = (MR_Integer) 1;
      RunLen_17 = (MR_Integer) ((MR_Unsigned) Var_29 + (MR_Unsigned) Var_33);
      Var_34 = (MR_Integer) 255;
      Idx_18 = (RW_16 & Var_34);
      Var_37 = (MR_Integer) 299520;
      Var_35 = (MR_Integer) ((MR_Unsigned) Var_37 + (MR_Unsigned) Idx_18);
{
#define MR_PROC_LABEL mercury_drive__x32_line_rle_8_p_0

	MR_Integer I;
	MR_Integer V;
	MR_Word IO0;
	MR_Word IO;

	I = Var_35 ;
	IO0 = (MR_Word)(MR_Integer) 0 ;
		{
V = md_cells[(unsigned) I]; IO = IO0;

		;}
#undef MR_PROC_LABEL
	 CW_19  = V;
}
      Var_40 = (MR_Integer) 299776;
      Var_38 = (MR_Integer) ((MR_Unsigned) Var_40 + (MR_Unsigned) Idx_18);
{
#define MR_PROC_LABEL mercury_drive__x32_line_rle_8_p_0

	MR_Integer I;
	MR_Integer V;
	MR_Word IO0;
	MR_Word IO;

	I = Var_38 ;
	IO0 = (MR_Word)(MR_Integer) 0 ;
		{
V = md_cells[(unsigned) I]; IO = IO0;

		;}
#undef MR_PROC_LABEL
	 RGBA_20  = V;
}
      Var_41 = (MR_Integer) ((MR_Unsigned) X_9 + (MR_Unsigned) RunLen_17);
      XEnd_21 = mercury__int__min_2_f_0(W_10, Var_41);
      Var_46 = (MR_Integer) 15;
      Var_45 = (CW_19 >> Var_46);
      Var_47 = (MR_Integer) 1;
      Var_42 = (Var_45 & Var_47);
      succeeded = (Idx_18 == (MR_Integer) 0);
      if (succeeded)
        Var_43 = (MR_Integer) 1;
      else
        Var_43 = (MR_Integer) 0;
      mercury_drive__x32_rle_span_9_p_0(X_9, XEnd_21, Row_11, RGBA_20, Var_42, PRI_14, Var_43);
      Var_50 = (MR_Integer) 1;
      Var_48 = (MR_Integer) ((MR_Unsigned) WPtr_13 + (MR_Unsigned) Var_50);
      // direct tailcall eliminated
      ;
      next_value_of_X_9 = XEnd_21;
      next_value_of_WPtr_13 = Var_48;
      X_9 = next_value_of_X_9;
      WPtr_13 = next_value_of_WPtr_13;
      continue;
    }
    break;
  }
}

static void MR_CALL 
mercury_drive__x32_rle_span_9_p_0(
  MR_Integer X_10,
  MR_Integer XEnd_11,
  MR_Integer Row_12,
  MR_Integer RGBA_13,
  MR_Integer Prio_14,
  MR_Integer PRI_15,
  MR_Integer Trans_16)
{
  while (MR_TRUE)
  {
    MR_bool succeeded = (X_10 < XEnd_11);

    // setup for model_det tailcalls optimized into a loop
    ;
    if (succeeded)
    {
      MR_Integer Var_20 = (MR_Integer) ((MR_Unsigned) Row_12 + (MR_Unsigned) X_10);
      MR_Integer Var_22;
      MR_Integer Var_24;
      MR_Integer next_value_of_X_10;

      mercury_drive__x32_mix_pixel_7_p_0(Var_20, RGBA_13, Prio_14, PRI_15, Trans_16);
      Var_24 = (MR_Integer) 1;
      Var_22 = (MR_Integer) ((MR_Unsigned) X_10 + (MR_Unsigned) Var_24);
      // direct tailcall eliminated
      ;
      next_value_of_X_10 = Var_22;
      X_10 = next_value_of_X_10;
      continue;
    }
    break;
  }
}

static void MR_CALL 
mercury_drive__x32_line_direct_8_p_0(
  MR_Integer X_9,
  MR_Integer W_10,
  MR_Integer Row_11,
  MR_Integer FB_12,
  MR_Integer LOff_13,
  MR_Integer PRI_14)
{
  while (MR_TRUE)
  {
    MR_bool succeeded = (X_9 < W_10);

    // setup for model_det tailcalls optimized into a loop
    ;
    if (succeeded)
    {
      MR_Integer CW_16;
      MR_Integer Var_19;
      MR_Integer Var_21;
      MR_Integer Var_22;
      MR_Integer Var_23;
      MR_Integer Var_24;
      MR_Integer Var_25;
      MR_Integer Var_26;
      MR_Integer Var_27;
      MR_Integer Var_28;
      MR_Integer Var_30;
      MR_Integer Var_31;
      MR_Integer Var_32;
      MR_Integer Var_33;
      MR_Integer Var_35;
      MR_Integer Var_38;
      MR_Integer Var_39;
      MR_Integer Var_40;
      MR_Integer Var_41;
      MR_Integer Var_42;
      MR_Integer Var_43;
      MR_Integer Var_44;
      MR_Integer Var_45;
      MR_Integer Var_46;
      MR_Integer Var_47;
      MR_Integer Var_48;
      MR_Integer Var_49;
      MR_Integer Var_50;
      MR_Integer Var_51;
      MR_Integer Var_52;
      MR_Integer Var_53;
      MR_Integer Var_54;
      MR_Integer Var_55;
      MR_Integer Var_56;
      MR_Integer Var_57;
      MR_Integer Var_58;
      MR_Integer Var_59;
      MR_Integer Var_60;
      MR_Integer Var_61;
      MR_Integer Var_62;
      MR_Integer Var_63;
      MR_Integer Var_64;
      MR_Integer Var_65;
      MR_Integer Var_66;
      MR_Integer next_value_of_X_9;

      succeeded = (FB_12 == (MR_Integer) 0);
      if (succeeded)
        Var_21 = (MR_Integer) 565248;
      else
        Var_21 = (MR_Integer) 630784;
      Var_23 = (MR_Integer) ((MR_Unsigned) LOff_13 + (MR_Unsigned) X_9);
      Var_24 = (MR_Integer) 65535;
      Var_22 = (Var_23 & Var_24);
      Var_19 = (MR_Integer) ((MR_Unsigned) Var_21 + (MR_Unsigned) Var_22);
{
#define MR_PROC_LABEL mercury_drive__x32_line_direct_8_p_0

	MR_Integer I;
	MR_Integer V;
	MR_Word IO0;
	MR_Word IO;

	I = Var_19 ;
	IO0 = (MR_Word)(MR_Integer) 0 ;
		{
V = md_cells[(unsigned) I]; IO = IO0;

		;}
#undef MR_PROC_LABEL
	 CW_16  = V;
}
      Var_25 = (MR_Integer) ((MR_Unsigned) Row_11 + (MR_Unsigned) X_9);
      Var_40 = (MR_Integer) 4278190080;
      Var_46 = (MR_Integer) 10;
      Var_45 = (CW_16 >> Var_46);
      Var_47 = (MR_Integer) 31;
      Var_44 = (Var_45 & Var_47);
      Var_48 = (MR_Integer) 255;
      Var_43 = (MR_Integer) ((MR_Unsigned) Var_44 * (MR_Unsigned) Var_48);
      Var_49 = (MR_Integer) 31;
      Var_42 = (Var_43 / Var_49);
      Var_50 = (MR_Integer) 16;
      Var_41 = (Var_42 << Var_50);
      Var_39 = (Var_40 | Var_41);
      Var_56 = (MR_Integer) 5;
      Var_55 = (CW_16 >> Var_56);
      Var_57 = (MR_Integer) 31;
      Var_54 = (Var_55 & Var_57);
      Var_58 = (MR_Integer) 255;
      Var_53 = (MR_Integer) ((MR_Unsigned) Var_54 * (MR_Unsigned) Var_58);
      Var_59 = (MR_Integer) 31;
      Var_52 = (Var_53 / Var_59);
      Var_60 = (MR_Integer) 8;
      Var_51 = (Var_52 << Var_60);
      Var_38 = (Var_39 | Var_51);
      Var_64 = (MR_Integer) 31;
      Var_63 = (CW_16 & Var_64);
      Var_65 = (MR_Integer) 255;
      Var_62 = (MR_Integer) ((MR_Unsigned) Var_63 * (MR_Unsigned) Var_65);
      Var_66 = (MR_Integer) 31;
      Var_61 = (Var_62 / Var_66);
      Var_26 = (Var_38 | Var_61);
      Var_31 = (MR_Integer) 15;
      Var_30 = (CW_16 >> Var_31);
      Var_32 = (MR_Integer) 1;
      Var_27 = (Var_30 & Var_32);
      Var_28 = (MR_Integer) 0;
      mercury_drive__x32_mix_pixel_7_p_0(Var_25, Var_26, Var_27, PRI_14, Var_28);
      Var_35 = (MR_Integer) 1;
      Var_33 = (MR_Integer) ((MR_Unsigned) X_9 + (MR_Unsigned) Var_35);
      // direct tailcall eliminated
      ;
      next_value_of_X_9 = Var_33;
      X_9 = next_value_of_X_9;
      continue;
    }
    break;
  }
}

static void MR_CALL 
mercury_drive__x32_line_packed_9_p_0(
  MR_Integer X_10,
  MR_Integer W_11,
  MR_Integer Row_12,
  MR_Integer FB_13,
  MR_Integer LOff_14,
  MR_Integer Shift_15,
  MR_Integer PRI_16)
{
  while (MR_TRUE)
  {
    MR_bool succeeded = (X_10 < W_11);

    // setup for model_det tailcalls optimized into a loop
    ;
    if (succeeded)
    {
      MR_Integer BPos_18 = (MR_Integer) ((MR_Unsigned) X_10 + (MR_Unsigned) Shift_15);
      MR_Integer WAddr_19;
      MR_Integer Word_20;
      MR_Integer Idx_21;
      MR_Integer CW_22;
      MR_Integer RGBA_23;
      MR_Integer Var_26;
      MR_Integer Var_27;
      MR_Integer Var_28 = (MR_Integer) 1;
      MR_Integer Var_29;
      MR_Integer Var_30;
      MR_Integer Var_32;
      MR_Integer Var_39;
      MR_Integer Var_41;
      MR_Integer Var_42;
      MR_Integer Var_44;
      MR_Integer Var_45;
      MR_Integer Var_46;
      MR_Integer Var_47;
      MR_Integer Var_49;
      MR_Integer Var_50;
      MR_Integer Var_51;
      MR_Integer Var_52;
      MR_Integer Var_54;
      MR_Integer Var_33;
      MR_Integer Var_34;
      MR_Integer next_value_of_X_10;

      Var_27 = (BPos_18 >> Var_28);
      Var_26 = (MR_Integer) ((MR_Unsigned) LOff_14 + (MR_Unsigned) Var_27);
      Var_29 = (MR_Integer) 65535;
      WAddr_19 = (Var_26 & Var_29);
      succeeded = (FB_13 == (MR_Integer) 0);
      if (succeeded)
        Var_32 = (MR_Integer) 565248;
      else
        Var_32 = (MR_Integer) 630784;
      Var_30 = (MR_Integer) ((MR_Unsigned) Var_32 + (MR_Unsigned) WAddr_19);
{
#define MR_PROC_LABEL mercury_drive__x32_line_packed_9_p_0

	MR_Integer I;
	MR_Integer V;
	MR_Word IO0;
	MR_Word IO;

	I = Var_30 ;
	IO0 = (MR_Word)(MR_Integer) 0 ;
		{
V = md_cells[(unsigned) I]; IO = IO0;

		;}
#undef MR_PROC_LABEL
	 Word_20  = V;
}
      Var_34 = (MR_Integer) 1;
      Var_33 = (BPos_18 & Var_34);
      succeeded = (Var_33 == (MR_Integer) 0);
      if (succeeded)
      {
        MR_Integer Var_35;
        MR_Integer Var_36 = (MR_Integer) 8;
        MR_Integer Var_37;

        Var_35 = (Word_20 >> Var_36);
        Var_37 = (MR_Integer) 255;
        Idx_21 = (Var_35 & Var_37);
      }
      else
      {
        MR_Integer Var_38 = (MR_Integer) 255;

        Idx_21 = (Word_20 & Var_38);
      }
      Var_41 = (MR_Integer) 299520;
      Var_39 = (MR_Integer) ((MR_Unsigned) Var_41 + (MR_Unsigned) Idx_21);
{
#define MR_PROC_LABEL mercury_drive__x32_line_packed_9_p_0

	MR_Integer I;
	MR_Integer V;
	MR_Word IO0;
	MR_Word IO;

	I = Var_39 ;
	IO0 = (MR_Word)(MR_Integer) 0 ;
		{
V = md_cells[(unsigned) I]; IO = IO0;

		;}
#undef MR_PROC_LABEL
	 CW_22  = V;
}
      Var_44 = (MR_Integer) 299776;
      Var_42 = (MR_Integer) ((MR_Unsigned) Var_44 + (MR_Unsigned) Idx_21);
{
#define MR_PROC_LABEL mercury_drive__x32_line_packed_9_p_0

	MR_Integer I;
	MR_Integer V;
	MR_Word IO0;
	MR_Word IO;

	I = Var_42 ;
	IO0 = (MR_Word)(MR_Integer) 0 ;
		{
V = md_cells[(unsigned) I]; IO = IO0;

		;}
#undef MR_PROC_LABEL
	 RGBA_23  = V;
}
      Var_45 = (MR_Integer) ((MR_Unsigned) Row_12 + (MR_Unsigned) X_10);
      Var_50 = (MR_Integer) 15;
      Var_49 = (CW_22 >> Var_50);
      Var_51 = (MR_Integer) 1;
      Var_46 = (Var_49 & Var_51);
      succeeded = (Idx_21 == (MR_Integer) 0);
      if (succeeded)
        Var_47 = (MR_Integer) 1;
      else
        Var_47 = (MR_Integer) 0;
      mercury_drive__x32_mix_pixel_7_p_0(Var_45, RGBA_23, Var_46, PRI_16, Var_47);
      Var_54 = (MR_Integer) 1;
      Var_52 = (MR_Integer) ((MR_Unsigned) X_10 + (MR_Unsigned) Var_54);
      // direct tailcall eliminated
      ;
      next_value_of_X_10 = Var_52;
      X_10 = next_value_of_X_10;
      continue;
    }
    break;
  }
}

static void MR_CALL 
mercury_drive__x32_mix_pixel_7_p_0(
  MR_Integer P_8,
  MR_Integer RGBA_9,
  MR_Integer Prio_10,
  MR_Integer PRI_11,
  MR_Integer Trans_12)
{
  {
    MR_bool succeeded;
    MR_Integer GenL_14;
    MR_Integer Front_15;
    MR_Integer Var_18;
    MR_Integer Var_20 = (MR_Integer) 221184;

    Var_18 = (MR_Integer) ((MR_Unsigned) Var_20 + (MR_Unsigned) P_8);
{
#define MR_PROC_LABEL mercury_drive__x32_mix_pixel_7_p_0

	MR_Integer I;
	MR_Integer V;
	MR_Word IO0;
	MR_Word IO;

	I = Var_18 ;
	IO0 = (MR_Word)(MR_Integer) 0 ;
		{
V = md_cells[(unsigned) I]; IO = IO0;

		;}
#undef MR_PROC_LABEL
	 GenL_14  = V;
}
    Front_15 = (Prio_10 ^ PRI_11);
    succeeded = (Trans_12 == (MR_Integer) 1);
    if (succeeded)
      succeeded = (Front_15 == (MR_Integer) 0);
    if (!(succeeded))
    {
      succeeded = (GenL_14 == (MR_Integer) 0);
      if (!(succeeded))
        succeeded = (Front_15 == (MR_Integer) 1);
      if (succeeded)
      {
        MR_Integer Var_21;
        MR_Integer Var_23 = (MR_Integer) 147456;

        Var_21 = (MR_Integer) ((MR_Unsigned) Var_23 + (MR_Unsigned) P_8);
{
#define MR_PROC_LABEL mercury_drive__x32_mix_pixel_7_p_0

	MR_Integer I;
	MR_Integer V;
	MR_Word IO0;
	MR_Word IO;

	I = Var_21 ;
	V = RGBA_9 ;
	IO0 = (MR_Word)(MR_Integer) 0 ;
		{
md_cells[(unsigned) I] = (unsigned) V; IO = IO0;

		;}
#undef MR_PROC_LABEL
}
      }
    }
  }
}

static void MR_CALL 
mercury_drive__cd_step_line_3_p_0(
  MR_Integer Y_4)
{
  {
    MR_bool succeeded;
    MR_Integer SW_6;
    MR_Integer TRel_7;
    MR_Integer RB_9;
    MR_Integer Var_12;
    MR_Integer Var_14 = (MR_Integer) 299008;
    MR_Integer Var_15 = (MR_Integer) 83;
    MR_Integer Var_16;
    MR_Integer Var_17;
    MR_Integer Var_19;
    MR_Integer Var_20;
    MR_Integer Var_21;
    MR_Integer Var_22;
    MR_Integer Var_23;
    MR_Integer Var_26;
    MR_Integer Var_28;
    MR_Integer Var_29;
    MR_Integer Var_48;
    MR_Integer Var_50;
    MR_Integer Var_51;
    MR_Integer Var_30;
    MR_Integer Var_52;
    MR_Integer Var_53;

    Var_12 = (MR_Integer) ((MR_Unsigned) Var_14 + (MR_Unsigned) Var_15);
{
#define MR_PROC_LABEL mercury_drive__cd_step_line_3_p_0

	MR_Integer I;
	MR_Integer V;
	MR_Word IO0;
	MR_Word IO;

	I = Var_12 ;
	IO0 = (MR_Word)(MR_Integer) 0 ;
		{
V = md_cells[(unsigned) I]; IO = IO0;

		;}
#undef MR_PROC_LABEL
	 SW_6  = V;
}
    Var_19 = (MR_Integer) 299008;
    Var_20 = (MR_Integer) 83;
    Var_16 = (MR_Integer) ((MR_Unsigned) Var_19 + (MR_Unsigned) Var_20);
    Var_22 = (MR_Integer) 1;
    Var_21 = (MR_Integer) ((MR_Unsigned) SW_6 + (MR_Unsigned) Var_22);
    Var_23 = (MR_Integer) 4095;
    Var_17 = (Var_21 & Var_23);
{
#define MR_PROC_LABEL mercury_drive__cd_step_line_3_p_0

	MR_Integer I;
	MR_Integer V;
	MR_Word IO0;
	MR_Word IO;

	I = Var_16 ;
	V = Var_17 ;
	IO0 = (MR_Word)(MR_Integer) 0 ;
		{
md_cells[(unsigned) I] = (unsigned) V; IO = IO0;

		;}
#undef MR_PROC_LABEL
}
    succeeded = (Y_4 == (MR_Integer) 224);
    if (succeeded)
    {
      MR_Integer Var_24 = (MR_Integer) 2;

      mercury_drive__cd_raise_irq_3_p_0(Var_24);
    }
    Var_28 = (MR_Integer) 299008;
    Var_29 = (MR_Integer) 80;
    Var_26 = (MR_Integer) ((MR_Unsigned) Var_28 + (MR_Unsigned) Var_29);
{
#define MR_PROC_LABEL mercury_drive__cd_step_line_3_p_0

	MR_Integer I;
	MR_Integer V;
	MR_Word IO0;
	MR_Word IO;

	I = Var_26 ;
	IO0 = (MR_Word)(MR_Integer) 0 ;
		{
V = md_cells[(unsigned) I]; IO = IO0;

		;}
#undef MR_PROC_LABEL
	 TRel_7  = V;
}
    Var_30 = (MR_Integer) 0;
    succeeded = (TRel_7 > Var_30);
    if (succeeded)
    {
      MR_Integer TCur_8;
      MR_Integer Var_31;
      MR_Integer Var_33 = (MR_Integer) 299008;
      MR_Integer Var_34 = (MR_Integer) 81;
      MR_Integer Var_35;

      Var_31 = (MR_Integer) ((MR_Unsigned) Var_33 + (MR_Unsigned) Var_34);
{
#define MR_PROC_LABEL mercury_drive__cd_step_line_3_p_0

	MR_Integer I;
	MR_Integer V;
	MR_Word IO0;
	MR_Word IO;

	I = Var_31 ;
	IO0 = (MR_Word)(MR_Integer) 0 ;
		{
V = md_cells[(unsigned) I]; IO = IO0;

		;}
#undef MR_PROC_LABEL
	 TCur_8  = V;
}
      Var_35 = (MR_Integer) 1;
      succeeded = (TCur_8 <= Var_35);
      if (succeeded)
      {
        MR_Integer Var_36;
        MR_Integer Var_38 = (MR_Integer) 299008;
        MR_Integer Var_39 = (MR_Integer) 81;
        MR_Integer Var_40;

        Var_36 = (MR_Integer) ((MR_Unsigned) Var_38 + (MR_Unsigned) Var_39);
{
#define MR_PROC_LABEL mercury_drive__cd_step_line_3_p_0

	MR_Integer I;
	MR_Integer V;
	MR_Word IO0;
	MR_Word IO;

	I = Var_36 ;
	V = TRel_7 ;
	IO0 = (MR_Word)(MR_Integer) 0 ;
		{
md_cells[(unsigned) I] = (unsigned) V; IO = IO0;

		;}
#undef MR_PROC_LABEL
}
        Var_40 = (MR_Integer) 3;
        mercury_drive__cd_raise_irq_3_p_0(Var_40);
      }
      else
      {
        MR_Integer Var_42;
        MR_Integer Var_43;
        MR_Integer Var_45 = (MR_Integer) 299008;
        MR_Integer Var_46 = (MR_Integer) 81;
        MR_Integer Var_47;

        Var_42 = (MR_Integer) ((MR_Unsigned) Var_45 + (MR_Unsigned) Var_46);
        Var_47 = (MR_Integer) 1;
        Var_43 = (MR_Integer) ((MR_Unsigned) TCur_8 - (MR_Unsigned) Var_47);
{
#define MR_PROC_LABEL mercury_drive__cd_step_line_3_p_0

	MR_Integer I;
	MR_Integer V;
	MR_Word IO0;
	MR_Word IO;

	I = Var_42 ;
	V = Var_43 ;
	IO0 = (MR_Word)(MR_Integer) 0 ;
		{
md_cells[(unsigned) I] = (unsigned) V; IO = IO0;

		;}
#undef MR_PROC_LABEL
}
      }
    }
    Var_50 = (MR_Integer) 299008;
    Var_51 = (MR_Integer) 60;
    Var_48 = (MR_Integer) ((MR_Unsigned) Var_50 + (MR_Unsigned) Var_51);
{
#define MR_PROC_LABEL mercury_drive__cd_step_line_3_p_0

	MR_Integer I;
	MR_Integer V;
	MR_Word IO0;
	MR_Word IO;

	I = Var_48 ;
	IO0 = (MR_Word)(MR_Integer) 0 ;
		{
V = md_cells[(unsigned) I]; IO = IO0;

		;}
#undef MR_PROC_LABEL
	 RB_9  = V;
}
    Var_53 = (MR_Integer) 3;
    Var_52 = (RB_9 & Var_53);
    succeeded = (Var_52 == (MR_Integer) 1);
    if (succeeded)
    {
      MR_Integer Var_55;
      MR_Integer Var_56;

      mercury_drive__cd_dispatch_irqs_2_p_0();
      Var_55 = (MR_Integer) 1;
      Var_56 = (MR_Integer) 90;
      mercury_drive__cpu_budget_4_p_0(Var_55, Var_56);
    }
  }
}

static void MR_CALL 
mercury_drive__cd_dispatch_irqs_2_p_0(void)
{
  {
    MR_bool succeeded;
    MR_Integer Pend_4;
    MR_Integer Var_7;
    MR_Integer Var_9 = (MR_Integer) 299008;
    MR_Integer Var_10 = (MR_Integer) 98;
    MR_Integer Var_11;
    MR_Integer Var_12;

    Var_7 = (MR_Integer) ((MR_Unsigned) Var_9 + (MR_Unsigned) Var_10);
{
#define MR_PROC_LABEL mercury_drive__cd_dispatch_irqs_2_p_0

	MR_Integer I;
	MR_Integer V;
	MR_Word IO0;
	MR_Word IO;

	I = Var_7 ;
	IO0 = (MR_Word)(MR_Integer) 0 ;
		{
V = md_cells[(unsigned) I]; IO = IO0;

		;}
#undef MR_PROC_LABEL
	 Pend_4  = V;
}
    Var_12 = (MR_Integer) 8;
    Var_11 = (Pend_4 & Var_12);
    succeeded = (Var_11 != (MR_Integer) 0);
    if (succeeded)
    {
      MR_Integer Var_13;
      MR_Integer Var_14;
      MR_Integer Var_16 = (MR_Integer) 299008;
      MR_Integer Var_17 = (MR_Integer) 98;
      MR_Integer Var_18;
      MR_Integer Var_19;
      MR_Integer Var_20;
      MR_Integer Var_21;

      Var_13 = (MR_Integer) ((MR_Unsigned) Var_16 + (MR_Unsigned) Var_17);
      Var_19 = (MR_Integer) 8;
      Var_18 = ~(Var_19);
      Var_14 = (Pend_4 & Var_18);
{
#define MR_PROC_LABEL mercury_drive__cd_dispatch_irqs_2_p_0

	MR_Integer I;
	MR_Integer V;
	MR_Word IO0;
	MR_Word IO;

	I = Var_13 ;
	V = Var_14 ;
	IO0 = (MR_Word)(MR_Integer) 0 ;
		{
md_cells[(unsigned) I] = (unsigned) V; IO = IO0;

		;}
#undef MR_PROC_LABEL
}
      Var_20 = (MR_Integer) 1;
      Var_21 = (MR_Integer) 3;
      mercury_drive__interrupt_4_p_0(Var_20, Var_21);
    }
    else
    {
      MR_Integer Var_23;
      MR_Integer Var_24 = (MR_Integer) 4;

      Var_23 = (Pend_4 & Var_24);
      succeeded = (Var_23 != (MR_Integer) 0);
      if (succeeded)
      {
        MR_Integer Var_25;
        MR_Integer Var_26;
        MR_Integer Var_28 = (MR_Integer) 299008;
        MR_Integer Var_29 = (MR_Integer) 98;
        MR_Integer Var_30;
        MR_Integer Var_31;
        MR_Integer Var_32;
        MR_Integer Var_33;

        Var_25 = (MR_Integer) ((MR_Unsigned) Var_28 + (MR_Unsigned) Var_29);
        Var_31 = (MR_Integer) 4;
        Var_30 = ~(Var_31);
        Var_26 = (Pend_4 & Var_30);
{
#define MR_PROC_LABEL mercury_drive__cd_dispatch_irqs_2_p_0

	MR_Integer I;
	MR_Integer V;
	MR_Word IO0;
	MR_Word IO;

	I = Var_25 ;
	V = Var_26 ;
	IO0 = (MR_Word)(MR_Integer) 0 ;
		{
md_cells[(unsigned) I] = (unsigned) V; IO = IO0;

		;}
#undef MR_PROC_LABEL
}
        Var_32 = (MR_Integer) 1;
        Var_33 = (MR_Integer) 2;
        mercury_drive__interrupt_4_p_0(Var_32, Var_33);
      }
      else
      {
        MR_Integer Var_35;
        MR_Integer Var_36 = (MR_Integer) 2;

        Var_35 = (Pend_4 & Var_36);
        succeeded = (Var_35 != (MR_Integer) 0);
        if (succeeded)
        {
          MR_Integer Var_37;
          MR_Integer Var_38;
          MR_Integer Var_40 = (MR_Integer) 299008;
          MR_Integer Var_41 = (MR_Integer) 98;
          MR_Integer Var_42;
          MR_Integer Var_43;
          MR_Integer Var_44;
          MR_Integer Var_45;

          Var_37 = (MR_Integer) ((MR_Unsigned) Var_40 + (MR_Unsigned) Var_41);
          Var_43 = (MR_Integer) 2;
          Var_42 = ~(Var_43);
          Var_38 = (Pend_4 & Var_42);
{
#define MR_PROC_LABEL mercury_drive__cd_dispatch_irqs_2_p_0

	MR_Integer I;
	MR_Integer V;
	MR_Word IO0;
	MR_Word IO;

	I = Var_37 ;
	V = Var_38 ;
	IO0 = (MR_Word)(MR_Integer) 0 ;
		{
md_cells[(unsigned) I] = (unsigned) V; IO = IO0;

		;}
#undef MR_PROC_LABEL
}
          Var_44 = (MR_Integer) 1;
          Var_45 = (MR_Integer) 1;
          mercury_drive__interrupt_4_p_0(Var_44, Var_45);
        }
      }
    }
  }
}

static void MR_CALL 
mercury_drive__zbudget_3_p_0(
  MR_Integer N_4)
{
  while (MR_TRUE)
  {
    MR_bool succeeded;
    MR_Integer Var_10 = (MR_Integer) 0;

    // setup for model_det tailcalls optimized into a loop
    ;
    succeeded = (N_4 > Var_10);
    if (succeeded)
    {
      MR_Integer Stop_6;
      MR_Integer Var_11;
      MR_Integer Var_13 = (MR_Integer) 133376;
      MR_Integer Var_14 = (MR_Integer) 11;

      Var_11 = (MR_Integer) ((MR_Unsigned) Var_13 + (MR_Unsigned) Var_14);
{
#define MR_PROC_LABEL mercury_drive__zbudget_3_p_0

	MR_Integer I;
	MR_Integer V;
	MR_Word IO0;
	MR_Word IO;

	I = Var_11 ;
	IO0 = (MR_Word)(MR_Integer) 0 ;
		{
V = md_cells[(unsigned) I]; IO = IO0;

		;}
#undef MR_PROC_LABEL
	 Stop_6  = V;
}
      succeeded = (Stop_6 == (MR_Integer) 0);
      if (succeeded)
      {
        MR_Integer O_7;
        MR_Integer Var_17;
        MR_Integer Var_19;
        MR_Integer next_value_of_N_4;

        mercury_drive__zfetch_3_p_0(&O_7);
        mercury_drive__zstep_3_p_0(O_7);
        Var_19 = (MR_Integer) 1;
        Var_17 = (MR_Integer) ((MR_Unsigned) N_4 - (MR_Unsigned) Var_19);
        // direct tailcall eliminated
        ;
        next_value_of_N_4 = Var_17;
        N_4 = next_value_of_N_4;
        continue;
      }
    }
    break;
  }
}

static void MR_CALL 
mercury_drive__zstep_3_p_0(
  MR_Integer O_4)
{
  {
    MR_bool succeeded;
    MR_Integer X_6;
    MR_Integer Y_7;
    MR_Integer K_8;
    MR_Integer P_9;
    MR_Integer Q_10;
    MR_Integer Var_32 = (MR_Integer) 6;
    MR_Integer Var_33;
    MR_Integer Var_34;
    MR_Integer Var_35;
    MR_Integer Var_36;
    MR_Integer Var_37;
    MR_Integer Var_38;

    X_6 = (O_4 >> Var_32);
    Var_34 = (MR_Integer) 3;
    Var_33 = (O_4 >> Var_34);
    Var_35 = (MR_Integer) 7;
    Y_7 = (Var_33 & Var_35);
    Var_36 = (MR_Integer) 7;
    K_8 = (O_4 & Var_36);
    Var_37 = (MR_Integer) 1;
    P_9 = (Y_7 >> Var_37);
    Var_38 = (MR_Integer) 1;
    Q_10 = (Y_7 & Var_38);
    succeeded = (X_6 == (MR_Integer) 1);
    if (succeeded)
    {
      succeeded = (O_4 == (MR_Integer) 118);
      if (succeeded)
      {
        MR_Integer Var_39;
        MR_Integer Var_40;
        MR_Integer Var_42;
        MR_Integer Var_43;

        Var_42 = mercury_drive__z_0_f_0();
        Var_43 = (MR_Integer) 11;
        Var_39 = (MR_Integer) ((MR_Unsigned) Var_42 + (MR_Unsigned) Var_43);
        Var_40 = (MR_Integer) 1;
        mercury_drive__wr_4_p_0(Var_39, Var_40);
      }
      else
      {
        MR_Integer V_11;

        mercury_drive__zr_4_p_0(K_8, &V_11);
        mercury_drive__zrw_4_p_0(Y_7, V_11);
      }
    }
    else
    {
      succeeded = (X_6 == (MR_Integer) 2);
      if (succeeded)
      {
        MR_Integer V_283;

        mercury_drive__zr_4_p_0(K_8, &V_283);
        mercury_drive__zalu_4_p_0(Y_7, V_283);
      }
      else
      {
        succeeded = (X_6 == (MR_Integer) 0);
        if (succeeded)
        {
          succeeded = (K_8 == (MR_Integer) 0);
          if (succeeded)
          {
            succeeded = (Y_7 == (MR_Integer) 0);
            if (!(succeeded))
            {
              succeeded = (Y_7 == (MR_Integer) 1);
              if (succeeded)
              {
                MR_Integer Var_48 = (MR_Integer) 7;
                MR_Integer Var_49 = (MR_Integer) 2;

                mercury_drive__zswap_4_p_0(Var_48, Var_49);
              }
              else
              {
                MR_Integer D_12;
                MR_Integer PC_13;
                MR_Integer T_16;
                MR_Integer Var_52;
                MR_Integer Var_54;
                MR_Integer Var_55;

                mercury_drive__zfetch_3_p_0(&D_12);
                Var_54 = mercury_drive__z_0_f_0();
                Var_55 = (MR_Integer) 9;
                Var_52 = (MR_Integer) ((MR_Unsigned) Var_54 + (MR_Unsigned) Var_55);
                mercury_drive__rd_4_p_0(Var_52, &PC_13);
                succeeded = (Y_7 == (MR_Integer) 2);
                if (succeeded)
                {
                  MR_Integer B_14;
                  MR_Integer N_15;
                  MR_Integer Var_56;
                  MR_Integer Var_58;
                  MR_Integer Var_59;
                  MR_Integer Var_60;
                  MR_Integer Var_61;

                  Var_56 = mercury_drive__z_0_f_0();
                  mercury_drive__rd_4_p_0(Var_56, &B_14);
                  Var_59 = (MR_Integer) 1;
                  Var_58 = (MR_Integer) ((MR_Unsigned) B_14 - (MR_Unsigned) Var_59);
                  Var_60 = (MR_Integer) 255;
                  N_15 = (Var_58 & Var_60);
                  Var_61 = mercury_drive__z_0_f_0();
                  mercury_drive__wr_4_p_0(Var_61, N_15);
                  succeeded = (N_15 == (MR_Integer) 0);
                  if (succeeded)
                    T_16 = (MR_Integer) 0;
                  else
                    T_16 = (MR_Integer) 1;
                }
                else
                {
                  succeeded = (Y_7 == (MR_Integer) 3);
                  if (succeeded)
                    T_16 = (MR_Integer) 1;
                  else
                  {
                    MR_Integer Var_63;
                    MR_Integer Var_65 = (MR_Integer) 4;

                    Var_63 = (MR_Integer) ((MR_Unsigned) Y_7 - (MR_Unsigned) Var_65);
                    mercury_drive__zcond_4_p_0(Var_63, &T_16);
                  }
                }
                succeeded = (T_16 == (MR_Integer) 1);
                if (succeeded)
                {
                  MR_Integer Var_66;
                  MR_Integer Var_67;
                  MR_Integer Var_69;
                  MR_Integer Var_70;
                  MR_Integer Var_71;
                  MR_Integer Var_72;
                  MR_Integer Var_73;
                  MR_Integer Var_74;

                  Var_69 = mercury_drive__z_0_f_0();
                  Var_70 = (MR_Integer) 9;
                  Var_66 = (MR_Integer) ((MR_Unsigned) Var_69 + (MR_Unsigned) Var_70);
                  Var_73 = (MR_Integer) 1;
                  Var_72 = mercury_drive__signed_2_f_0(D_12, Var_73);
                  Var_71 = (MR_Integer) ((MR_Unsigned) PC_13 + (MR_Unsigned) Var_72);
                  Var_74 = (MR_Integer) 65535;
                  Var_67 = (Var_71 & Var_74);
                  mercury_drive__wr_4_p_0(Var_66, Var_67);
                }
              }
            }
          }
          else
          {
            succeeded = (K_8 == (MR_Integer) 1);
            if (succeeded)
            {
              succeeded = (Q_10 == (MR_Integer) 0);
              if (succeeded)
              {
                MR_Integer V_284;

                mercury_drive__zwfetch_3_p_0(&V_284);
                mercury_drive__zpw_4_p_0(P_9, V_284);
              }
              else
              {
                MR_Integer A_17;
                MR_Integer S_18;
                MR_Integer F_19;
                MR_Integer Var_78;
                MR_Integer Var_80;
                MR_Integer Var_82;
                MR_Integer Var_83;
                MR_Integer Var_84;
                MR_Integer Var_85;
                MR_Integer Var_87;
                MR_Integer Var_88;
                MR_Integer Var_89;
                MR_Integer Var_90;
                MR_Integer Var_91;
                MR_Integer Var_92;
                MR_Integer Var_93;
                MR_Integer Var_94;
                MR_Integer Var_95;
                MR_Integer Var_96;
                MR_Integer Var_97;
                MR_Integer Var_98;
                MR_Integer Var_99;
                MR_Integer Var_100;
                MR_Integer Var_101;
                MR_Integer Var_102;
                MR_Integer Var_103;
                MR_Integer Var_104;
                MR_Integer Var_105;
                MR_Integer B_285;

                mercury_drive__zp_4_p_0(P_9, &B_285);
                Var_78 = (MR_Integer) 2;
                mercury_drive__zp_4_p_0(Var_78, &A_17);
                S_18 = (MR_Integer) ((MR_Unsigned) A_17 + (MR_Unsigned) B_285);
                Var_82 = mercury_drive__z_0_f_0();
                Var_83 = (MR_Integer) 8;
                Var_80 = (MR_Integer) ((MR_Unsigned) Var_82 + (MR_Unsigned) Var_83);
                mercury_drive__rd_4_p_0(Var_80, &F_19);
                Var_87 = mercury_drive__z_0_f_0();
                Var_88 = (MR_Integer) 8;
                Var_84 = (MR_Integer) ((MR_Unsigned) Var_87 + (MR_Unsigned) Var_88);
                Var_92 = (MR_Integer) 196;
                Var_91 = (F_19 & Var_92);
                Var_95 = (MR_Integer) 8;
                Var_94 = (S_18 >> Var_95);
                Var_96 = (MR_Integer) 40;
                Var_93 = (Var_94 & Var_96);
                Var_90 = (Var_91 | Var_93);
                Var_100 = (A_17 ^ B_285);
                Var_99 = (Var_100 ^ S_18);
                Var_101 = (MR_Integer) 8;
                Var_98 = (Var_99 >> Var_101);
                Var_102 = (MR_Integer) 16;
                Var_97 = (Var_98 & Var_102);
                Var_89 = (Var_90 | Var_97);
                Var_104 = (MR_Integer) 16;
                Var_103 = (S_18 >> Var_104);
                Var_85 = (Var_89 | Var_103);
                mercury_drive__wr_4_p_0(Var_84, Var_85);
                Var_105 = (MR_Integer) 2;
                mercury_drive__zpw_4_p_0(Var_105, S_18);
              }
            }
            else
            {
              succeeded = (K_8 == (MR_Integer) 2);
              if (succeeded)
              {
                MR_Integer A_296;
                MR_Integer Var_107 = (MR_Integer) 2;

                succeeded = (P_9 < Var_107);
                if (succeeded)
                  mercury_drive__zp_4_p_0(P_9, &A_296);
                else
                  mercury_drive__zwfetch_3_p_0(&A_296);
                succeeded = (P_9 == (MR_Integer) 2);
                if (succeeded)
                {
                  succeeded = (Q_10 == (MR_Integer) 0);
                  if (succeeded)
                  {
                    MR_Integer Var_110 = (MR_Integer) 2;
                    MR_Integer V_288;

                    mercury_drive__zp_4_p_0(Var_110, &V_288);
                    mercury_drive__zwwrite_4_p_0(A_296, V_288);
                  }
                  else
                  {
                    MR_Integer Var_114;
                    MR_Integer V_289;

                    mercury_drive__zwread_4_p_0(A_296, &V_289);
                    Var_114 = (MR_Integer) 2;
                    mercury_drive__zpw_4_p_0(Var_114, V_289);
                  }
                }
                else
                {
                  succeeded = (Q_10 == (MR_Integer) 0);
                  if (succeeded)
                  {
                    MR_Integer Var_116;
                    MR_Integer Var_118;
                    MR_Integer Var_119;
                    MR_Integer V_291;

                    Var_118 = mercury_drive__z_0_f_0();
                    Var_119 = (MR_Integer) 7;
                    Var_116 = (MR_Integer) ((MR_Unsigned) Var_118 + (MR_Unsigned) Var_119);
                    mercury_drive__rd_4_p_0(Var_116, &V_291);
                    mercury_drive__zwrite_4_p_0(A_296, V_291);
                  }
                  else
                  {
                    MR_Integer Var_122;
                    MR_Integer Var_124;
                    MR_Integer Var_125;
                    MR_Integer V_292;

                    mercury_drive__zread_4_p_0(A_296, &V_292);
                    Var_124 = mercury_drive__z_0_f_0();
                    Var_125 = (MR_Integer) 7;
                    Var_122 = (MR_Integer) ((MR_Unsigned) Var_124 + (MR_Unsigned) Var_125);
                    mercury_drive__wr_4_p_0(Var_122, V_292);
                  }
                }
              }
              else
              {
                succeeded = (K_8 == (MR_Integer) 3);
                if (succeeded)
                {
                  MR_Integer Var_127;
                  MR_Integer Var_129;
                  MR_Integer V_297;

                  mercury_drive__zp_4_p_0(P_9, &V_297);
                  succeeded = (Q_10 == (MR_Integer) 0);
                  if (succeeded)
                    Var_129 = (MR_Integer) 1;
                  else
                    Var_129 = (MR_Integer) -1;
                  Var_127 = (MR_Integer) ((MR_Unsigned) V_297 + (MR_Unsigned) Var_129);
                  mercury_drive__zpw_4_p_0(P_9, Var_127);
                }
                else
                {
                  switch (K_8) {
                    default:
                      succeeded = MR_FALSE;
                      break;
                    case (MR_Integer) 4:
                      succeeded = MR_TRUE;
                      break;
                    case (MR_Integer) 5:
                      succeeded = MR_TRUE;
                      break;
                  }
                  if (succeeded)
                  {
                    MR_Integer PV_20;
                    MR_Integer Var_131;
                    MR_Integer Var_132;
                    MR_Integer Var_133;
                    MR_Integer Var_135;
                    MR_Integer Var_136;
                    MR_Integer Var_137;
                    MR_Integer Var_138;
                    MR_Integer Var_140;
                    MR_Integer Var_141;
                    MR_Integer Var_142;
                    MR_Integer Var_143;
                    MR_Integer Var_144;
                    MR_Integer Var_145;
                    MR_Integer Var_146;
                    MR_Integer Var_147;
                    MR_Integer Var_148;
                    MR_Integer Var_149;
                    MR_Integer Var_150;
                    MR_Integer Var_151;
                    MR_Integer V_298;
                    MR_Integer D_299;
                    MR_Integer A_300;
                    MR_Integer F_301;

                    mercury_drive__zr_4_p_0(Y_7, &A_300);
                    succeeded = (K_8 == (MR_Integer) 4);
                    if (succeeded)
                      D_299 = (MR_Integer) 1;
                    else
                      D_299 = (MR_Integer) -1;
                    Var_131 = (MR_Integer) ((MR_Unsigned) A_300 + (MR_Unsigned) D_299);
                    Var_132 = (MR_Integer) 255;
                    V_298 = (Var_131 & Var_132);
                    Var_135 = mercury_drive__z_0_f_0();
                    Var_136 = (MR_Integer) 8;
                    Var_133 = (MR_Integer) ((MR_Unsigned) Var_135 + (MR_Unsigned) Var_136);
                    mercury_drive__rd_4_p_0(Var_133, &F_301);
                    switch (K_8) {
                      default: /*NOTREACHED*/ MR_assert(0);
                      case (MR_Integer) 4:
                        succeeded = (A_300 == (MR_Integer) 127);
                        break;
                      case (MR_Integer) 5:
                        succeeded = (A_300 == (MR_Integer) 128);
                        break;
                    }
                    if (succeeded)
                      PV_20 = (MR_Integer) 4;
                    else
                      PV_20 = (MR_Integer) 0;
                    Var_140 = mercury_drive__z_0_f_0();
                    Var_141 = (MR_Integer) 8;
                    Var_137 = (MR_Integer) ((MR_Unsigned) Var_140 + (MR_Unsigned) Var_141);
                    Var_146 = (MR_Integer) 1;
                    Var_145 = (F_301 & Var_146);
                    Var_147 = mercury_drive__zs_1_f_0(V_298);
                    Var_144 = (Var_145 | Var_147);
                    Var_149 = (A_300 ^ V_298);
                    Var_150 = (MR_Integer) 16;
                    Var_148 = (Var_149 & Var_150);
                    Var_143 = (Var_144 | Var_148);
                    Var_142 = (Var_143 | PV_20);
                    succeeded = (K_8 == (MR_Integer) 5);
                    if (succeeded)
                      Var_151 = (MR_Integer) 2;
                    else
                      Var_151 = (MR_Integer) 0;
                    Var_138 = (Var_142 | Var_151);
                    mercury_drive__wr_4_p_0(Var_137, Var_138);
                    mercury_drive__zrw_4_p_0(Y_7, V_298);
                  }
                  else
                  {
                    succeeded = (K_8 == (MR_Integer) 6);
                    if (succeeded)
                    {
                      MR_Integer V_302;

                      mercury_drive__zfetch_3_p_0(&V_302);
                      mercury_drive__zrw_4_p_0(Y_7, V_302);
                    }
                    else
                      mercury_drive__zacc_3_p_0(Y_7);
                  }
                }
              }
            }
          }
        }
        else
        {
          succeeded = (K_8 == (MR_Integer) 0);
          if (succeeded)
          {
            MR_Integer T_323;

            mercury_drive__zcond_4_p_0(Y_7, &T_323);
            succeeded = (T_323 == (MR_Integer) 1);
            if (succeeded)
            {
              MR_Integer Var_158;
              MR_Integer Var_160;
              MR_Integer Var_161;
              MR_Integer PC_320;

              mercury_drive__zpop_3_p_0(&PC_320);
              Var_160 = mercury_drive__z_0_f_0();
              Var_161 = (MR_Integer) 9;
              Var_158 = (MR_Integer) ((MR_Unsigned) Var_160 + (MR_Unsigned) Var_161);
              mercury_drive__wr_4_p_0(Var_158, PC_320);
            }
          }
          else
          {
            succeeded = (K_8 == (MR_Integer) 1);
            if (succeeded)
            {
              succeeded = (Q_10 == (MR_Integer) 0);
              if (succeeded)
              {
                MR_Integer V_324;

                mercury_drive__zpop_3_p_0(&V_324);
                succeeded = (P_9 == (MR_Integer) 3);
                if (succeeded)
                {
                  MR_Integer Var_163;
                  MR_Integer Var_164;
                  MR_Integer Var_166;
                  MR_Integer Var_167;
                  MR_Integer Var_168;
                  MR_Integer Var_169;
                  MR_Integer Var_170;
                  MR_Integer Var_172;
                  MR_Integer Var_173;
                  MR_Integer Var_174;

                  Var_166 = mercury_drive__z_0_f_0();
                  Var_167 = (MR_Integer) 7;
                  Var_163 = (MR_Integer) ((MR_Unsigned) Var_166 + (MR_Unsigned) Var_167);
                  Var_168 = (MR_Integer) 8;
                  Var_164 = (V_324 >> Var_168);
                  mercury_drive__wr_4_p_0(Var_163, Var_164);
                  Var_172 = mercury_drive__z_0_f_0();
                  Var_173 = (MR_Integer) 8;
                  Var_169 = (MR_Integer) ((MR_Unsigned) Var_172 + (MR_Unsigned) Var_173);
                  Var_174 = (MR_Integer) 255;
                  Var_170 = (V_324 & Var_174);
                  mercury_drive__wr_4_p_0(Var_169, Var_170);
                }
                else
                  mercury_drive__zpw_4_p_0(P_9, V_324);
              }
              else
              {
                succeeded = (P_9 == (MR_Integer) 0);
                if (succeeded)
                {
                  MR_Integer Var_177;
                  MR_Integer Var_179;
                  MR_Integer Var_180;
                  MR_Integer PC_325;

                  mercury_drive__zpop_3_p_0(&PC_325);
                  Var_179 = mercury_drive__z_0_f_0();
                  Var_180 = (MR_Integer) 9;
                  Var_177 = (MR_Integer) ((MR_Unsigned) Var_179 + (MR_Unsigned) Var_180);
                  mercury_drive__wr_4_p_0(Var_177, PC_325);
                }
                else
                {
                  succeeded = (P_9 == (MR_Integer) 1);
                  if (succeeded)
                  {
                    MR_Integer Var_181 = (MR_Integer) 0;
                    MR_Integer Var_182 = (MR_Integer) 6;

                    mercury_drive__zswap_4_p_0(Var_181, Var_182);
                  }
                  else
                  {
                    succeeded = (P_9 == (MR_Integer) 2);
                    if (succeeded)
                    {
                      MR_Integer Var_184 = (MR_Integer) 2;
                      MR_Integer Var_186;
                      MR_Integer Var_188;
                      MR_Integer Var_189;
                      MR_Integer PC_326;

                      mercury_drive__zp_4_p_0(Var_184, &PC_326);
                      Var_188 = mercury_drive__z_0_f_0();
                      Var_189 = (MR_Integer) 9;
                      Var_186 = (MR_Integer) ((MR_Unsigned) Var_188 + (MR_Unsigned) Var_189);
                      mercury_drive__wr_4_p_0(Var_186, PC_326);
                    }
                    else
                    {
                      MR_Integer SP_21;
                      MR_Integer Var_190 = (MR_Integer) 2;
                      MR_Integer Var_192;
                      MR_Integer Var_194;
                      MR_Integer Var_195;

                      mercury_drive__zp_4_p_0(Var_190, &SP_21);
                      Var_194 = mercury_drive__z_0_f_0();
                      Var_195 = (MR_Integer) 10;
                      Var_192 = (MR_Integer) ((MR_Unsigned) Var_194 + (MR_Unsigned) Var_195);
                      mercury_drive__wr_4_p_0(Var_192, SP_21);
                    }
                  }
                }
              }
            }
            else
            {
              switch (K_8) {
                default:
                  succeeded = MR_FALSE;
                  break;
                case (MR_Integer) 2:
                  succeeded = MR_TRUE;
                  break;
                case (MR_Integer) 4:
                  succeeded = MR_TRUE;
                  break;
              }
              if (succeeded)
              {
                MR_Integer Target_22;
                MR_Integer T_337;

                mercury_drive__zwfetch_3_p_0(&Target_22);
                mercury_drive__zcond_4_p_0(Y_7, &T_337);
                succeeded = (T_337 == (MR_Integer) 1);
                if (succeeded)
                {
                  MR_Integer Var_203;
                  MR_Integer Var_205;
                  MR_Integer Var_206;

                  succeeded = (K_8 == (MR_Integer) 4);
                  if (succeeded)
                  {
                    MR_Integer Var_198;
                    MR_Integer Var_200;
                    MR_Integer Var_201;
                    MR_Integer PC_332;

                    Var_200 = mercury_drive__z_0_f_0();
                    Var_201 = (MR_Integer) 9;
                    Var_198 = (MR_Integer) ((MR_Unsigned) Var_200 + (MR_Unsigned) Var_201);
                    mercury_drive__rd_4_p_0(Var_198, &PC_332);
                    mercury_drive__zpush_3_p_0(PC_332);
                  }
                  Var_205 = mercury_drive__z_0_f_0();
                  Var_206 = (MR_Integer) 9;
                  Var_203 = (MR_Integer) ((MR_Unsigned) Var_205 + (MR_Unsigned) Var_206);
                  mercury_drive__wr_4_p_0(Var_203, Target_22);
                }
              }
              else
              {
                succeeded = (K_8 == (MR_Integer) 3);
                if (succeeded)
                {
                  succeeded = (Y_7 == (MR_Integer) 0);
                  if (succeeded)
                  {
                    MR_Integer Var_208;
                    MR_Integer Var_210;
                    MR_Integer Var_211;
                    MR_Integer PC_338;

                    mercury_drive__zwfetch_3_p_0(&PC_338);
                    Var_210 = mercury_drive__z_0_f_0();
                    Var_211 = (MR_Integer) 9;
                    Var_208 = (MR_Integer) ((MR_Unsigned) Var_210 + (MR_Unsigned) Var_211);
                    mercury_drive__wr_4_p_0(Var_208, PC_338);
                  }
                  else
                  {
                    succeeded = (Y_7 == (MR_Integer) 1);
                    if (succeeded)
                    {
                      MR_Integer CB_23;

                      mercury_drive__zfetch_3_p_0(&CB_23);
                      mercury_drive__zcb_3_p_0(CB_23);
                    }
                    else
                    {
                      switch (Y_7) {
                        default:
                          succeeded = MR_FALSE;
                          break;
                        case (MR_Integer) 2:
                          succeeded = MR_TRUE;
                          break;
                        case (MR_Integer) 3:
                          succeeded = MR_TRUE;
                          break;
                      }
                      if (succeeded)
                      {
                        MR_Integer Var_24;

                        mercury_drive__zfetch_3_p_0(&Var_24);
                        succeeded = (Y_7 == (MR_Integer) 3);
                        if (succeeded)
                        {
                          MR_Integer Var_215;
                          MR_Integer Var_216;
                          MR_Integer Var_218;
                          MR_Integer Var_219;

                          Var_218 = mercury_drive__z_0_f_0();
                          Var_219 = (MR_Integer) 7;
                          Var_215 = (MR_Integer) ((MR_Unsigned) Var_218 + (MR_Unsigned) Var_219);
                          Var_216 = (MR_Integer) 255;
                          mercury_drive__wr_4_p_0(Var_215, Var_216);
                        }
                      }
                      else
                      {
                        succeeded = (Y_7 == (MR_Integer) 4);
                        if (succeeded)
                        {
                          MR_Integer W_25;
                          MR_Integer HL_26;
                          MR_Integer Var_220;
                          MR_Integer Var_222;
                          MR_Integer Var_223;
                          MR_Integer Var_225;
                          MR_Integer Var_228;
                          MR_Integer SP_339;

                          Var_222 = mercury_drive__z_0_f_0();
                          Var_223 = (MR_Integer) 10;
                          Var_220 = (MR_Integer) ((MR_Unsigned) Var_222 + (MR_Unsigned) Var_223);
                          mercury_drive__rd_4_p_0(Var_220, &SP_339);
                          mercury_drive__zwread_4_p_0(SP_339, &W_25);
                          Var_225 = (MR_Integer) 2;
                          mercury_drive__zp_4_p_0(Var_225, &HL_26);
                          mercury_drive__zwwrite_4_p_0(SP_339, HL_26);
                          Var_228 = (MR_Integer) 2;
                          mercury_drive__zpw_4_p_0(Var_228, W_25);
                        }
                        else
                        {
                          succeeded = (Y_7 == (MR_Integer) 5);
                          if (succeeded)
                          {
                            MR_Integer DE_27;
                            MR_Integer Var_230 = (MR_Integer) 2;
                            MR_Integer Var_232;
                            MR_Integer Var_234;
                            MR_Integer Var_236;
                            MR_Integer HL_340;

                            mercury_drive__zp_4_p_0(Var_230, &HL_340);
                            Var_232 = (MR_Integer) 1;
                            mercury_drive__zp_4_p_0(Var_232, &DE_27);
                            Var_234 = (MR_Integer) 2;
                            mercury_drive__zpw_4_p_0(Var_234, DE_27);
                            Var_236 = (MR_Integer) 1;
                            mercury_drive__zpw_4_p_0(Var_236, HL_340);
                          }
                          else
                          {
                            MR_Integer Var_238;
                            MR_Integer Var_239;
                            MR_Integer Var_241;
                            MR_Integer Var_242;
                            MR_Integer Var_243;

                            Var_241 = mercury_drive__z_0_f_0();
                            Var_242 = (MR_Integer) 12;
                            Var_238 = (MR_Integer) ((MR_Unsigned) Var_241 + (MR_Unsigned) Var_242);
                            Var_243 = (MR_Integer) 1;
                            Var_239 = (Y_7 & Var_243);
                            mercury_drive__wr_4_p_0(Var_238, Var_239);
                          }
                        }
                      }
                    }
                  }
                }
                else
                {
                  succeeded = (K_8 == (MR_Integer) 5);
                  if (succeeded)
                  {
                    succeeded = (Q_10 == (MR_Integer) 0);
                    if (succeeded)
                    {
                      MR_Integer V_351;

                      succeeded = (P_9 == (MR_Integer) 3);
                      if (succeeded)
                      {
                        MR_Integer Var_244;
                        MR_Integer Var_246;
                        MR_Integer Var_247;
                        MR_Integer Var_248;
                        MR_Integer Var_250;
                        MR_Integer Var_251;
                        MR_Integer Var_252;
                        MR_Integer Var_253;
                        MR_Integer A_347;
                        MR_Integer F_348;

                        Var_246 = mercury_drive__z_0_f_0();
                        Var_247 = (MR_Integer) 7;
                        Var_244 = (MR_Integer) ((MR_Unsigned) Var_246 + (MR_Unsigned) Var_247);
                        mercury_drive__rd_4_p_0(Var_244, &A_347);
                        Var_250 = mercury_drive__z_0_f_0();
                        Var_251 = (MR_Integer) 8;
                        Var_248 = (MR_Integer) ((MR_Unsigned) Var_250 + (MR_Unsigned) Var_251);
                        mercury_drive__rd_4_p_0(Var_248, &F_348);
                        Var_253 = (MR_Integer) 8;
                        Var_252 = (A_347 << Var_253);
                        V_351 = (Var_252 | F_348);
                      }
                      else
                        mercury_drive__zp_4_p_0(P_9, &V_351);
                      mercury_drive__zpush_3_p_0(V_351);
                    }
                    else
                    {
                      succeeded = (P_9 == (MR_Integer) 0);
                      if (succeeded)
                      {
                        MR_Integer Ret_28;
                        MR_Integer Var_257;
                        MR_Integer Var_259;
                        MR_Integer Var_260;
                        MR_Integer Var_262;
                        MR_Integer Var_264;
                        MR_Integer Var_265;
                        MR_Integer PC_354;

                        mercury_drive__zwfetch_3_p_0(&PC_354);
                        Var_259 = mercury_drive__z_0_f_0();
                        Var_260 = (MR_Integer) 9;
                        Var_257 = (MR_Integer) ((MR_Unsigned) Var_259 + (MR_Unsigned) Var_260);
                        mercury_drive__rd_4_p_0(Var_257, &Ret_28);
                        mercury_drive__zpush_3_p_0(Ret_28);
                        Var_264 = mercury_drive__z_0_f_0();
                        Var_265 = (MR_Integer) 9;
                        Var_262 = (MR_Integer) ((MR_Unsigned) Var_264 + (MR_Unsigned) Var_265);
                        mercury_drive__wr_4_p_0(Var_262, PC_354);
                      }
                      else
                      {
                        succeeded = (P_9 == (MR_Integer) 2);
                        if (succeeded)
                        {
                          MR_Integer E_29;

                          mercury_drive__zfetch_3_p_0(&E_29);
                          mercury_drive__zed_3_p_0(E_29);
                        }
                        else
                        {
                          MR_Integer E_355;

                          mercury_drive__zfetch_3_p_0(&E_355);
                          mercury_drive__zindex_4_p_0(P_9, E_355);
                        }
                      }
                    }
                  }
                  else
                  {
                    succeeded = (K_8 == (MR_Integer) 6);
                    if (succeeded)
                    {
                      MR_Integer V_361;

                      mercury_drive__zfetch_3_p_0(&V_361);
                      mercury_drive__zalu_4_p_0(Y_7, V_361);
                    }
                    else
                    {
                      MR_Integer Var_272;
                      MR_Integer Var_274;
                      MR_Integer Var_275;
                      MR_Integer Var_277;
                      MR_Integer Var_278;
                      MR_Integer Var_280;
                      MR_Integer Var_281;
                      MR_Integer Var_282;
                      MR_Integer PC_362;

                      Var_274 = mercury_drive__z_0_f_0();
                      Var_275 = (MR_Integer) 9;
                      Var_272 = (MR_Integer) ((MR_Unsigned) Var_274 + (MR_Unsigned) Var_275);
                      mercury_drive__rd_4_p_0(Var_272, &PC_362);
                      mercury_drive__zpush_3_p_0(PC_362);
                      Var_280 = mercury_drive__z_0_f_0();
                      Var_281 = (MR_Integer) 9;
                      Var_277 = (MR_Integer) ((MR_Unsigned) Var_280 + (MR_Unsigned) Var_281);
                      Var_282 = (MR_Integer) 8;
                      Var_278 = (MR_Integer) ((MR_Unsigned) Var_282 * (MR_Unsigned) Y_7);
                      mercury_drive__wr_4_p_0(Var_277, Var_278);
                    }
                  }
                }
              }
            }
          }
        }
      }
    }
  }
}

static void MR_CALL 
mercury_drive__zindex_4_p_0(
  MR_Integer P_5,
  MR_Integer O_6)
{
  {
    MR_bool succeeded;
    MR_Integer Reg_8;
    MR_Integer I_9;
    MR_Integer Var_15;
    MR_Integer Var_16;

    Var_15 = mercury_drive__z_0_f_0();
    succeeded = (P_5 == (MR_Integer) 1);
    if (succeeded)
      Var_16 = (MR_Integer) 15;
    else
      Var_16 = (MR_Integer) 16;
    Reg_8 = (MR_Integer) ((MR_Unsigned) Var_15 + (MR_Unsigned) Var_16);
    mercury_drive__rd_4_p_0(Reg_8, &I_9);
    succeeded = (O_6 == (MR_Integer) 33);
    if (succeeded)
    {
      MR_Integer V_10;

      mercury_drive__zwfetch_3_p_0(&V_10);
      mercury_drive__wr_4_p_0(Reg_8, V_10);
    }
    else
    {
      succeeded = (O_6 == (MR_Integer) 34);
      if (succeeded)
      {
        MR_Integer A_11;

        mercury_drive__zwfetch_3_p_0(&A_11);
        mercury_drive__zwwrite_4_p_0(A_11, I_9);
      }
      else
      {
        succeeded = (O_6 == (MR_Integer) 42);
        if (succeeded)
        {
          MR_Integer V_82;
          MR_Integer A_83;

          mercury_drive__zwfetch_3_p_0(&A_83);
          mercury_drive__zwread_4_p_0(A_83, &V_82);
          mercury_drive__wr_4_p_0(Reg_8, V_82);
        }
        else
        {
          switch (O_6) {
            default:
              succeeded = MR_FALSE;
              break;
            case (MR_Integer) 35:
              succeeded = MR_TRUE;
              break;
            case (MR_Integer) 43:
              succeeded = MR_TRUE;
              break;
          }
          if (succeeded)
          {
            MR_Integer Var_25;
            MR_Integer Var_27;
            MR_Integer Var_28;
            MR_Integer Var_29;

            succeeded = (O_6 == (MR_Integer) 35);
            if (succeeded)
              Var_28 = (MR_Integer) 1;
            else
              Var_28 = (MR_Integer) -1;
            Var_27 = (MR_Integer) ((MR_Unsigned) I_9 + (MR_Unsigned) Var_28);
            Var_29 = (MR_Integer) 65535;
            Var_25 = (Var_27 & Var_29);
            mercury_drive__wr_4_p_0(Reg_8, Var_25);
          }
          else
          {
            succeeded = (O_6 == (MR_Integer) 229);
            if (succeeded)
              mercury_drive__zpush_3_p_0(I_9);
            else
            {
              succeeded = (O_6 == (MR_Integer) 225);
              if (succeeded)
              {
                MR_Integer V_84;

                mercury_drive__zpop_3_p_0(&V_84);
                mercury_drive__wr_4_p_0(Reg_8, V_84);
              }
              else
              {
                succeeded = (O_6 == (MR_Integer) 233);
                if (succeeded)
                {
                  MR_Integer Var_33;
                  MR_Integer Var_35;
                  MR_Integer Var_36;

                  Var_35 = mercury_drive__z_0_f_0();
                  Var_36 = (MR_Integer) 9;
                  Var_33 = (MR_Integer) ((MR_Unsigned) Var_35 + (MR_Unsigned) Var_36);
                  mercury_drive__wr_4_p_0(Var_33, I_9);
                }
                else
                {
                  succeeded = (O_6 == (MR_Integer) 249);
                  if (succeeded)
                  {
                    MR_Integer Var_37;
                    MR_Integer Var_39;
                    MR_Integer Var_40;

                    Var_39 = mercury_drive__z_0_f_0();
                    Var_40 = (MR_Integer) 10;
                    Var_37 = (MR_Integer) ((MR_Unsigned) Var_39 + (MR_Unsigned) Var_40);
                    mercury_drive__wr_4_p_0(Var_37, I_9);
                  }
                  else
                  {
                    succeeded = (O_6 == (MR_Integer) 54);
                    if (succeeded)
                    {
                      MR_Integer D_12;
                      MR_Integer Var_43;
                      MR_Integer Var_45;
                      MR_Integer Var_46;
                      MR_Integer V_85;

                      mercury_drive__zfetch_3_p_0(&D_12);
                      mercury_drive__zfetch_3_p_0(&V_85);
                      Var_46 = (MR_Integer) 1;
                      Var_45 = mercury_drive__signed_2_f_0(D_12, Var_46);
                      Var_43 = (MR_Integer) ((MR_Unsigned) I_9 + (MR_Unsigned) Var_45);
                      mercury_drive__zwrite_4_p_0(Var_43, V_85);
                    }
                    else
                    {
                      MR_Integer Var_47;
                      MR_Integer Var_48 = (MR_Integer) 199;

                      Var_47 = (O_6 & Var_48);
                      succeeded = (Var_47 == (MR_Integer) 70);
                      if (succeeded)
                      {
                        MR_Integer Var_50;
                        MR_Integer Var_52;
                        MR_Integer Var_53;
                        MR_Integer Var_54;
                        MR_Integer Var_56;
                        MR_Integer Var_57;
                        MR_Integer Var_58;
                        MR_Integer V_86;
                        MR_Integer D_87;

                        mercury_drive__zfetch_3_p_0(&D_87);
                        Var_53 = (MR_Integer) 1;
                        Var_52 = mercury_drive__signed_2_f_0(D_87, Var_53);
                        Var_50 = (MR_Integer) ((MR_Unsigned) I_9 + (MR_Unsigned) Var_52);
                        mercury_drive__zread_4_p_0(Var_50, &V_86);
                        Var_57 = (MR_Integer) 3;
                        Var_56 = (O_6 >> Var_57);
                        Var_58 = (MR_Integer) 7;
                        Var_54 = (Var_56 & Var_58);
                        mercury_drive__zrw_4_p_0(Var_54, V_86);
                      }
                      else
                      {
                        MR_Integer Var_59;
                        MR_Integer Var_60 = (MR_Integer) 248;

                        Var_59 = (O_6 & Var_60);
                        succeeded = (Var_59 == (MR_Integer) 112);
                        if (succeeded)
                        {
                          MR_Integer Var_62;
                          MR_Integer Var_64;
                          MR_Integer Var_65;
                          MR_Integer Var_67;
                          MR_Integer Var_68;
                          MR_Integer V_88;
                          MR_Integer D_89;

                          mercury_drive__zfetch_3_p_0(&D_89);
                          Var_64 = (MR_Integer) 7;
                          Var_62 = (O_6 & Var_64);
                          mercury_drive__zr_4_p_0(Var_62, &V_88);
                          Var_68 = (MR_Integer) 1;
                          Var_67 = mercury_drive__signed_2_f_0(D_89, Var_68);
                          Var_65 = (MR_Integer) ((MR_Unsigned) I_9 + (MR_Unsigned) Var_67);
                          mercury_drive__zwrite_4_p_0(Var_65, V_88);
                        }
                        else
                        {
                          MR_Integer Var_69;
                          MR_Integer Var_70 = (MR_Integer) 199;

                          Var_69 = (O_6 & Var_70);
                          succeeded = (Var_69 == (MR_Integer) 134);
                          if (succeeded)
                          {
                            MR_Integer Var_72;
                            MR_Integer Var_74;
                            MR_Integer Var_75;
                            MR_Integer Var_76;
                            MR_Integer Var_78;
                            MR_Integer Var_79;
                            MR_Integer Var_80;
                            MR_Integer V_90;
                            MR_Integer D_91;

                            mercury_drive__zfetch_3_p_0(&D_91);
                            Var_75 = (MR_Integer) 1;
                            Var_74 = mercury_drive__signed_2_f_0(D_91, Var_75);
                            Var_72 = (MR_Integer) ((MR_Unsigned) I_9 + (MR_Unsigned) Var_74);
                            mercury_drive__zread_4_p_0(Var_72, &V_90);
                            Var_79 = (MR_Integer) 3;
                            Var_78 = (O_6 >> Var_79);
                            Var_80 = (MR_Integer) 7;
                            Var_76 = (Var_78 & Var_80);
                            mercury_drive__zalu_4_p_0(Var_76, V_90);
                          }
                          else
                            mercury_drive__zfail_3_p_0(O_6);
                        }
                      }
                    }
                  }
                }
              }
            }
          }
        }
      }
    }
  }
}

static void MR_CALL 
mercury_drive__zed_3_p_0(
  MR_Integer O_4)
{
  {
    MR_bool succeeded;
    MR_Integer P_6;
    MR_Integer Var_17;
    MR_Integer Var_18 = (MR_Integer) 4;
    MR_Integer Var_19;
    MR_Integer Var_20;
    MR_Integer Var_21;

    Var_17 = (O_4 >> Var_18);
    Var_19 = (MR_Integer) 3;
    P_6 = (Var_17 & Var_19);
    Var_21 = (MR_Integer) 207;
    Var_20 = (O_4 & Var_21);
    succeeded = (Var_20 == (MR_Integer) 67);
    if (succeeded)
    {
      MR_Integer A_7;
      MR_Integer V_8;

      mercury_drive__zwfetch_3_p_0(&A_7);
      mercury_drive__zp_4_p_0(P_6, &V_8);
      mercury_drive__zwwrite_4_p_0(A_7, V_8);
    }
    else
    {
      MR_Integer Var_25;
      MR_Integer Var_26 = (MR_Integer) 207;

      Var_25 = (O_4 & Var_26);
      succeeded = (Var_25 == (MR_Integer) 75);
      if (succeeded)
      {
        MR_Integer A_120;
        MR_Integer V_121;

        mercury_drive__zwfetch_3_p_0(&A_120);
        mercury_drive__zwread_4_p_0(A_120, &V_121);
        mercury_drive__zpw_4_p_0(P_6, V_121);
      }
      else
      {
        MR_Integer Var_30;
        MR_Integer Var_31 = (MR_Integer) 199;

        Var_30 = (O_4 & Var_31);
        succeeded = (Var_30 == (MR_Integer) 68);
        if (succeeded)
        {
          MR_Integer Var_32;
          MR_Integer Var_34;
          MR_Integer Var_35;
          MR_Integer Var_36;
          MR_Integer Var_37;
          MR_Integer Var_39;
          MR_Integer Var_40;
          MR_Integer Var_41;
          MR_Integer A_122;

          Var_34 = mercury_drive__z_0_f_0();
          Var_35 = (MR_Integer) 7;
          Var_32 = (MR_Integer) ((MR_Unsigned) Var_34 + (MR_Unsigned) Var_35);
          mercury_drive__rd_4_p_0(Var_32, &A_122);
          Var_39 = mercury_drive__z_0_f_0();
          Var_40 = (MR_Integer) 7;
          Var_36 = (MR_Integer) ((MR_Unsigned) Var_39 + (MR_Unsigned) Var_40);
          Var_37 = (MR_Integer) 0;
          mercury_drive__wr_4_p_0(Var_36, Var_37);
          Var_41 = (MR_Integer) 2;
          mercury_drive__zalu_4_p_0(Var_41, A_122);
        }
        else
        {
          MR_Integer Var_43;
          MR_Integer Var_44 = (MR_Integer) 199;

          Var_43 = (O_4 & Var_44);
          succeeded = (Var_43 == (MR_Integer) 69);
          if (succeeded)
          {
            MR_Integer Var_46;
            MR_Integer Var_48;
            MR_Integer Var_49;
            MR_Integer A_123;

            mercury_drive__zpop_3_p_0(&A_123);
            Var_48 = mercury_drive__z_0_f_0();
            Var_49 = (MR_Integer) 9;
            Var_46 = (MR_Integer) ((MR_Unsigned) Var_48 + (MR_Unsigned) Var_49);
            mercury_drive__wr_4_p_0(Var_46, A_123);
          }
          else
          {
            succeeded = (O_4 == (MR_Integer) 71);
            if (succeeded)
            {
              MR_Integer Var_50;
              MR_Integer Var_52;
              MR_Integer Var_53;
              MR_Integer Var_54;
              MR_Integer Var_56;
              MR_Integer Var_57;
              MR_Integer A_124;

              Var_52 = mercury_drive__z_0_f_0();
              Var_53 = (MR_Integer) 7;
              Var_50 = (MR_Integer) ((MR_Unsigned) Var_52 + (MR_Unsigned) Var_53);
              mercury_drive__rd_4_p_0(Var_50, &A_124);
              Var_56 = mercury_drive__z_0_f_0();
              Var_57 = (MR_Integer) 13;
              Var_54 = (MR_Integer) ((MR_Unsigned) Var_56 + (MR_Unsigned) Var_57);
              mercury_drive__wr_4_p_0(Var_54, A_124);
            }
            else
            {
              succeeded = (O_4 == (MR_Integer) 87);
              if (succeeded)
              {
                MR_Integer Var_58;
                MR_Integer Var_60;
                MR_Integer Var_61;
                MR_Integer Var_62;
                MR_Integer Var_64;
                MR_Integer Var_65;
                MR_Integer A_125;

                Var_60 = mercury_drive__z_0_f_0();
                Var_61 = (MR_Integer) 13;
                Var_58 = (MR_Integer) ((MR_Unsigned) Var_60 + (MR_Unsigned) Var_61);
                mercury_drive__rd_4_p_0(Var_58, &A_125);
                Var_64 = mercury_drive__z_0_f_0();
                Var_65 = (MR_Integer) 7;
                Var_62 = (MR_Integer) ((MR_Unsigned) Var_64 + (MR_Unsigned) Var_65);
                mercury_drive__wr_4_p_0(Var_62, A_125);
              }
              else
              {
                MR_Integer Var_66;
                MR_Integer Var_67 = (MR_Integer) 231;

                Var_66 = (O_4 & Var_67);
                succeeded = (Var_66 == (MR_Integer) 160);
                if (succeeded)
                {
                  MR_Integer HL_9;
                  MR_Integer DE_10;
                  MR_Integer BC_11;
                  MR_Integer D_12;
                  MR_Integer F_13;
                  MR_Integer Var_68 = (MR_Integer) 2;
                  MR_Integer Var_70;
                  MR_Integer Var_72;
                  MR_Integer Var_78;
                  MR_Integer Var_79;
                  MR_Integer Var_81;
                  MR_Integer Var_82;
                  MR_Integer Var_84;
                  MR_Integer Var_85;
                  MR_Integer Var_87;
                  MR_Integer Var_88;
                  MR_Integer Var_90;
                  MR_Integer Var_91;
                  MR_Integer Var_92;
                  MR_Integer Var_93;
                  MR_Integer Var_95;
                  MR_Integer Var_96;
                  MR_Integer Var_97;
                  MR_Integer Var_98;
                  MR_Integer Var_99;
                  MR_Integer V_126;
                  MR_Integer Var_76;
                  MR_Integer Var_77;
                  MR_Integer Var_100;
                  MR_Integer Var_101;

                  mercury_drive__zp_4_p_0(Var_68, &HL_9);
                  Var_70 = (MR_Integer) 1;
                  mercury_drive__zp_4_p_0(Var_70, &DE_10);
                  Var_72 = (MR_Integer) 0;
                  mercury_drive__zp_4_p_0(Var_72, &BC_11);
                  mercury_drive__zread_4_p_0(HL_9, &V_126);
                  mercury_drive__zwrite_4_p_0(DE_10, V_126);
                  Var_77 = (MR_Integer) 8;
                  Var_76 = (O_4 & Var_77);
                  succeeded = (Var_76 == (MR_Integer) 0);
                  if (succeeded)
                    D_12 = (MR_Integer) 1;
                  else
                    D_12 = (MR_Integer) -1;
                  Var_78 = (MR_Integer) 2;
                  Var_79 = (MR_Integer) ((MR_Unsigned) HL_9 + (MR_Unsigned) D_12);
                  mercury_drive__zpw_4_p_0(Var_78, Var_79);
                  Var_81 = (MR_Integer) 1;
                  Var_82 = (MR_Integer) ((MR_Unsigned) DE_10 + (MR_Unsigned) D_12);
                  mercury_drive__zpw_4_p_0(Var_81, Var_82);
                  Var_84 = (MR_Integer) 0;
                  Var_87 = (MR_Integer) 1;
                  Var_85 = (MR_Integer) ((MR_Unsigned) BC_11 - (MR_Unsigned) Var_87);
                  mercury_drive__zpw_4_p_0(Var_84, Var_85);
                  Var_90 = mercury_drive__z_0_f_0();
                  Var_91 = (MR_Integer) 8;
                  Var_88 = (MR_Integer) ((MR_Unsigned) Var_90 + (MR_Unsigned) Var_91);
                  mercury_drive__rd_4_p_0(Var_88, &F_13);
                  Var_95 = mercury_drive__z_0_f_0();
                  Var_96 = (MR_Integer) 8;
                  Var_92 = (MR_Integer) ((MR_Unsigned) Var_95 + (MR_Unsigned) Var_96);
                  Var_98 = (MR_Integer) 193;
                  Var_97 = (F_13 & Var_98);
                  succeeded = (BC_11 == (MR_Integer) 1);
                  if (succeeded)
                    Var_99 = (MR_Integer) 0;
                  else
                    Var_99 = (MR_Integer) 4;
                  Var_93 = (Var_97 | Var_99);
                  mercury_drive__wr_4_p_0(Var_92, Var_93);
                  Var_101 = (MR_Integer) 16;
                  Var_100 = (O_4 & Var_101);
                  succeeded = (Var_100 != (MR_Integer) 0);
                  if (succeeded)
                    succeeded = (BC_11 != (MR_Integer) 1);
                  if (succeeded)
                  {
                    MR_Integer PC_14;
                    MR_Integer Var_102;
                    MR_Integer Var_104;
                    MR_Integer Var_105;
                    MR_Integer Var_106;
                    MR_Integer Var_107;
                    MR_Integer Var_109;
                    MR_Integer Var_110;
                    MR_Integer Var_111;
                    MR_Integer Var_112;
                    MR_Integer Var_113;

                    Var_104 = mercury_drive__z_0_f_0();
                    Var_105 = (MR_Integer) 9;
                    Var_102 = (MR_Integer) ((MR_Unsigned) Var_104 + (MR_Unsigned) Var_105);
                    mercury_drive__rd_4_p_0(Var_102, &PC_14);
                    Var_109 = mercury_drive__z_0_f_0();
                    Var_110 = (MR_Integer) 9;
                    Var_106 = (MR_Integer) ((MR_Unsigned) Var_109 + (MR_Unsigned) Var_110);
                    Var_112 = (MR_Integer) 2;
                    Var_111 = (MR_Integer) ((MR_Unsigned) PC_14 - (MR_Unsigned) Var_112);
                    Var_113 = (MR_Integer) 65535;
                    Var_107 = (Var_111 & Var_113);
                    mercury_drive__wr_4_p_0(Var_106, Var_107);
                  }
                }
                else
                {
                  switch (O_4) {
                    default:
                      succeeded = MR_FALSE;
                      break;
                    case (MR_Integer) 70:
                      succeeded = MR_TRUE;
                      break;
                    case (MR_Integer) 86:
                      succeeded = MR_TRUE;
                      break;
                    case (MR_Integer) 94:
                      succeeded = MR_TRUE;
                      break;
                  }
                  if (succeeded)
                  {
                    MR_Integer Var_114;
                    MR_Integer Var_115;
                    MR_Integer Var_117;
                    MR_Integer Var_118;

                    Var_117 = mercury_drive__z_0_f_0();
                    Var_118 = (MR_Integer) 14;
                    Var_114 = (MR_Integer) ((MR_Unsigned) Var_117 + (MR_Unsigned) Var_118);
                    succeeded = (O_4 == (MR_Integer) 94);
                    if (succeeded)
                      Var_115 = (MR_Integer) 2;
                    else
                    {
                      succeeded = (O_4 == (MR_Integer) 86);
                      if (succeeded)
                        Var_115 = (MR_Integer) 1;
                      else
                        Var_115 = (MR_Integer) 0;
                    }
                    mercury_drive__wr_4_p_0(Var_114, Var_115);
                  }
                  else
                    mercury_drive__zfail_3_p_0(O_4);
                }
              }
            }
          }
        }
      }
    }
  }
}

static void MR_CALL 
mercury_drive__zfail_3_p_0(
  MR_Integer O_4)
{
  {
    MR_Integer PC_6;
    MR_Integer Var_9 = (MR_Integer) 19;
    MR_Integer Var_10;
    MR_Integer Var_12;
    MR_Integer Var_13 = (MR_Integer) 65536;
    MR_Integer Var_14;
    MR_Integer Var_15;
    MR_Integer Var_17;
    MR_Integer Var_18;
    MR_Integer Var_19;
    MR_Integer Var_20;
    MR_Integer Var_22;
    MR_Integer Var_23;
    MR_Integer Var_24;
    MR_Integer Var_25;
    MR_Integer Var_26;
    MR_Integer Var_28;
    MR_Integer Var_29;
    MR_Integer Var_30;
    MR_Integer Var_31;

    Var_12 = (MR_Integer) ((MR_Unsigned) Var_13 + (MR_Unsigned) O_4);
    Var_14 = (MR_Integer) 1;
    Var_10 = (MR_Integer) ((MR_Unsigned) Var_12 + (MR_Unsigned) Var_14);
{
#define MR_PROC_LABEL mercury_drive__zfail_3_p_0

	MR_Integer I;
	MR_Integer V;
	MR_Word IO0;
	MR_Word IO;

	I = Var_9 ;
	V = Var_10 ;
	IO0 = (MR_Word)(MR_Integer) 0 ;
		{
md_cells[(unsigned) I] = (unsigned) V; IO = IO0;

		;}
#undef MR_PROC_LABEL
}
    Var_17 = (MR_Integer) 133376;
    Var_18 = (MR_Integer) 9;
    Var_15 = (MR_Integer) ((MR_Unsigned) Var_17 + (MR_Unsigned) Var_18);
{
#define MR_PROC_LABEL mercury_drive__zfail_3_p_0

	MR_Integer I;
	MR_Integer V;
	MR_Word IO0;
	MR_Word IO;

	I = Var_15 ;
	IO0 = (MR_Word)(MR_Integer) 0 ;
		{
V = md_cells[(unsigned) I]; IO = IO0;

		;}
#undef MR_PROC_LABEL
	 PC_6  = V;
}
    Var_19 = (MR_Integer) 20;
    Var_23 = (MR_Integer) 1;
    Var_22 = (MR_Integer) ((MR_Unsigned) PC_6 - (MR_Unsigned) Var_23);
    Var_24 = (MR_Integer) 65535;
    Var_20 = (Var_22 & Var_24);
{
#define MR_PROC_LABEL mercury_drive__zfail_3_p_0

	MR_Integer I;
	MR_Integer V;
	MR_Word IO0;
	MR_Word IO;

	I = Var_19 ;
	V = Var_20 ;
	IO0 = (MR_Word)(MR_Integer) 0 ;
		{
md_cells[(unsigned) I] = (unsigned) V; IO = IO0;

		;}
#undef MR_PROC_LABEL
}
    Var_28 = (MR_Integer) 133376;
    Var_29 = (MR_Integer) 11;
    Var_25 = (MR_Integer) ((MR_Unsigned) Var_28 + (MR_Unsigned) Var_29);
    Var_26 = (MR_Integer) 1;
{
#define MR_PROC_LABEL mercury_drive__zfail_3_p_0

	MR_Integer I;
	MR_Integer V;
	MR_Word IO0;
	MR_Word IO;

	I = Var_25 ;
	V = Var_26 ;
	IO0 = (MR_Word)(MR_Integer) 0 ;
		{
md_cells[(unsigned) I] = (unsigned) V; IO = IO0;

		;}
#undef MR_PROC_LABEL
}
    Var_30 = (MR_Integer) 18;
    Var_31 = (MR_Integer) 1;
{
#define MR_PROC_LABEL mercury_drive__zfail_3_p_0

	MR_Integer I;
	MR_Integer V;
	MR_Word IO0;
	MR_Word IO;

	I = Var_30 ;
	V = Var_31 ;
	IO0 = (MR_Word)(MR_Integer) 0 ;
		{
md_cells[(unsigned) I] = (unsigned) V; IO = IO0;

		;}
#undef MR_PROC_LABEL
}
  }
}

static void MR_CALL 
mercury_drive__zcb_3_p_0(
  MR_Integer O_4)
{
  {
    MR_bool succeeded;
    MR_Integer R_6;
    MR_Integer Y_7;
    MR_Integer X_8;
    MR_Integer A_9;
    MR_Integer F_10;
    MR_Integer Var_16 = (MR_Integer) 7;
    MR_Integer Var_17;
    MR_Integer Var_18;
    MR_Integer Var_19;
    MR_Integer Var_20;
    MR_Integer Var_22;
    MR_Integer Var_24;
    MR_Integer Var_25;

    R_6 = (O_4 & Var_16);
    Var_18 = (MR_Integer) 3;
    Var_17 = (O_4 >> Var_18);
    Var_19 = (MR_Integer) 7;
    Y_7 = (Var_17 & Var_19);
    Var_20 = (MR_Integer) 6;
    X_8 = (O_4 >> Var_20);
    mercury_drive__zr_4_p_0(R_6, &A_9);
    Var_24 = (MR_Integer) 133376;
    Var_25 = (MR_Integer) 8;
    Var_22 = (MR_Integer) ((MR_Unsigned) Var_24 + (MR_Unsigned) Var_25);
{
#define MR_PROC_LABEL mercury_drive__zcb_3_p_0

	MR_Integer I;
	MR_Integer V;
	MR_Word IO0;
	MR_Word IO;

	I = Var_22 ;
	IO0 = (MR_Word)(MR_Integer) 0 ;
		{
V = md_cells[(unsigned) I]; IO = IO0;

		;}
#undef MR_PROC_LABEL
	 F_10  = V;
}
    succeeded = (X_8 == (MR_Integer) 0);
    if (succeeded)
    {
      MR_Integer V_11;
      MR_Integer C_12;
      MR_Integer Var_27;
      MR_Integer Var_28;
      MR_Integer Var_30;
      MR_Integer Var_31;
      MR_Integer Var_32;
      MR_Integer Var_33;
      MR_Integer Var_34;

      mercury_drive__rot_5_p_0(Y_7, A_9, F_10, &V_11, &C_12);
      mercury_drive__zrw_4_p_0(R_6, V_11);
      Var_30 = (MR_Integer) 133376;
      Var_31 = (MR_Integer) 8;
      Var_27 = (MR_Integer) ((MR_Unsigned) Var_30 + (MR_Unsigned) Var_31);
      Var_33 = mercury_drive__zs_1_f_0(V_11);
      Var_34 = mercury_drive__parbit_1_f_0(V_11);
      Var_32 = (Var_33 | Var_34);
      Var_28 = (Var_32 | C_12);
{
#define MR_PROC_LABEL mercury_drive__zcb_3_p_0

	MR_Integer I;
	MR_Integer V;
	MR_Word IO0;
	MR_Word IO;

	I = Var_27 ;
	V = Var_28 ;
	IO0 = (MR_Word)(MR_Integer) 0 ;
		{
md_cells[(unsigned) I] = (unsigned) V; IO = IO0;

		;}
#undef MR_PROC_LABEL
}
    }
    else
    {
      succeeded = (X_8 == (MR_Integer) 1);
      if (succeeded)
      {
        MR_Integer Zero_13;
        MR_Integer Var_38;
        MR_Integer Var_39;
        MR_Integer Var_41;
        MR_Integer Var_42;
        MR_Integer Var_43;
        MR_Integer Var_44;
        MR_Integer Var_45;
        MR_Integer Var_46;
        MR_Integer Var_47;
        MR_Integer Var_48;
        MR_Integer Var_49;
        MR_Integer Var_50;
        MR_Integer Var_51;
        MR_Integer Var_35;
        MR_Integer Var_36;
        MR_Integer Var_37 = (MR_Integer) 1;

        Var_36 = mercury__int__f_60_60_2_f_0(Var_37, Y_7);
        Var_35 = (A_9 & Var_36);
        succeeded = (Var_35 == (MR_Integer) 0);
        if (succeeded)
          Zero_13 = (MR_Integer) 68;
        else
          Zero_13 = (MR_Integer) 0;
        Var_41 = (MR_Integer) 133376;
        Var_42 = (MR_Integer) 8;
        Var_38 = (MR_Integer) ((MR_Unsigned) Var_41 + (MR_Unsigned) Var_42);
        Var_47 = (MR_Integer) 1;
        Var_46 = (F_10 & Var_47);
        Var_48 = (MR_Integer) 16;
        Var_45 = (Var_46 | Var_48);
        Var_50 = (MR_Integer) 40;
        Var_49 = (A_9 & Var_50);
        Var_44 = (Var_45 | Var_49);
        Var_43 = (Var_44 | Zero_13);
        succeeded = (Y_7 == (MR_Integer) 7);
        if (succeeded)
        {
          MR_Integer Var_52 = (MR_Integer) 128;

          Var_51 = (A_9 & Var_52);
        }
        else
          Var_51 = (MR_Integer) 0;
        Var_39 = (Var_43 | Var_51);
{
#define MR_PROC_LABEL mercury_drive__zcb_3_p_0

	MR_Integer I;
	MR_Integer V;
	MR_Word IO0;
	MR_Word IO;

	I = Var_38 ;
	V = Var_39 ;
	IO0 = (MR_Word)(MR_Integer) 0 ;
		{
md_cells[(unsigned) I] = (unsigned) V; IO = IO0;

		;}
#undef MR_PROC_LABEL
}
      }
      else
      {
        MR_Integer Var_53;

        succeeded = (X_8 == (MR_Integer) 2);
        if (succeeded)
        {
          MR_Integer Var_55;
          MR_Integer Var_56;
          MR_Integer Var_57 = (MR_Integer) 1;

          Var_56 = mercury__int__f_60_60_2_f_0(Var_57, Y_7);
          Var_55 = ~(Var_56);
          Var_53 = (A_9 & Var_55);
        }
        else
        {
          MR_Integer Var_58;
          MR_Integer Var_59 = (MR_Integer) 1;

          Var_58 = mercury__int__f_60_60_2_f_0(Var_59, Y_7);
          Var_53 = (A_9 | Var_58);
        }
        mercury_drive__zrw_4_p_0(R_6, Var_53);
      }
    }
  }
}

static void MR_CALL 
mercury_drive__zacc_3_p_0(
  MR_Integer Y_4)
{
  {
    MR_bool succeeded;
    MR_Integer A_6;
    MR_Integer F_7;
    MR_Integer V_8;
    MR_Integer Flags_10;
    MR_Integer Var_15;
    MR_Integer Var_17 = (MR_Integer) 133376;
    MR_Integer Var_18 = (MR_Integer) 7;
    MR_Integer Var_19;
    MR_Integer Var_21;
    MR_Integer Var_22;
    MR_Integer Var_73;
    MR_Integer Var_75;
    MR_Integer Var_76;
    MR_Integer Var_77;
    MR_Integer Var_79;
    MR_Integer Var_80;
    MR_Integer Var_23;

    Var_15 = (MR_Integer) ((MR_Unsigned) Var_17 + (MR_Unsigned) Var_18);
{
#define MR_PROC_LABEL mercury_drive__zacc_3_p_0

	MR_Integer I;
	MR_Integer V;
	MR_Word IO0;
	MR_Word IO;

	I = Var_15 ;
	IO0 = (MR_Word)(MR_Integer) 0 ;
		{
V = md_cells[(unsigned) I]; IO = IO0;

		;}
#undef MR_PROC_LABEL
	 A_6  = V;
}
    Var_21 = (MR_Integer) 133376;
    Var_22 = (MR_Integer) 8;
    Var_19 = (MR_Integer) ((MR_Unsigned) Var_21 + (MR_Unsigned) Var_22);
{
#define MR_PROC_LABEL mercury_drive__zacc_3_p_0

	MR_Integer I;
	MR_Integer V;
	MR_Word IO0;
	MR_Word IO;

	I = Var_19 ;
	IO0 = (MR_Word)(MR_Integer) 0 ;
		{
V = md_cells[(unsigned) I]; IO = IO0;

		;}
#undef MR_PROC_LABEL
	 F_7  = V;
}
    Var_23 = (MR_Integer) 4;
    succeeded = (Y_4 < Var_23);
    if (succeeded)
    {
      MR_Integer C_9;
      MR_Integer Var_24;
      MR_Integer Var_25;
      MR_Integer Var_26;
      MR_Integer Var_27;
      MR_Integer Var_28;

      mercury_drive__rot_5_p_0(Y_4, A_6, F_7, &V_8, &C_9);
      Var_26 = (MR_Integer) 196;
      Var_25 = (F_7 & Var_26);
      Var_28 = (MR_Integer) 40;
      Var_27 = (V_8 & Var_28);
      Var_24 = (Var_25 | Var_27);
      Flags_10 = (Var_24 | C_9);
    }
    else
    {
      succeeded = (Y_4 == (MR_Integer) 4);
      if (succeeded)
      {
        MR_Integer Hi_11;
        MR_Integer Lo_12;
        MR_Integer Var_41;
        MR_Integer Var_46;
        MR_Integer Var_47;
        MR_Integer Var_48;
        MR_Integer Var_49;
        MR_Integer Var_50;
        MR_Integer Var_51;
        MR_Integer Var_52;
        MR_Integer Var_53;
        MR_Integer Var_54;
        MR_Integer Var_55;
        MR_Integer Var_56;
        MR_Integer Var_57;
        MR_Integer Var_42;
        MR_Integer Var_43;

        {
          MR_Integer Var_32;
          MR_Integer Var_33 = (MR_Integer) 1;

          Var_32 = (F_7 & Var_33);
          succeeded = (Var_32 != (MR_Integer) 0);
        }
        if (!(succeeded))
        {
          MR_Integer Var_29;
          MR_Integer Var_30 = (MR_Integer) 2;
          MR_Integer Var_31;

          Var_29 = (F_7 & Var_30);
          succeeded = (Var_29 == (MR_Integer) 0);
          if (succeeded)
          {
            Var_31 = (MR_Integer) 153;
            succeeded = (A_6 > Var_31);
          }
        }
        if (succeeded)
          Hi_11 = (MR_Integer) 96;
        else
          Hi_11 = (MR_Integer) 0;
        {
          MR_Integer Var_39;
          MR_Integer Var_40 = (MR_Integer) 16;

          Var_39 = (F_7 & Var_40);
          succeeded = (Var_39 != (MR_Integer) 0);
        }
        if (!(succeeded))
        {
          MR_Integer Var_34;
          MR_Integer Var_35 = (MR_Integer) 2;
          MR_Integer Var_36;
          MR_Integer Var_37;
          MR_Integer Var_38;

          Var_34 = (F_7 & Var_35);
          succeeded = (Var_34 == (MR_Integer) 0);
          if (succeeded)
          {
            Var_38 = (MR_Integer) 15;
            Var_36 = (A_6 & Var_38);
            Var_37 = (MR_Integer) 9;
            succeeded = (Var_36 > Var_37);
          }
        }
        if (succeeded)
          Lo_12 = (MR_Integer) 6;
        else
          Lo_12 = (MR_Integer) 0;
        Var_43 = (MR_Integer) 2;
        Var_42 = (F_7 & Var_43);
        succeeded = (Var_42 == (MR_Integer) 0);
        if (succeeded)
        {
          MR_Integer Var_44 = (MR_Integer) ((MR_Unsigned) A_6 + (MR_Unsigned) Hi_11);

          Var_41 = (MR_Integer) ((MR_Unsigned) Var_44 + (MR_Unsigned) Lo_12);
        }
        else
        {
          MR_Integer Var_45 = (MR_Integer) ((MR_Unsigned) A_6 - (MR_Unsigned) Hi_11);

          Var_41 = (MR_Integer) ((MR_Unsigned) Var_45 - (MR_Unsigned) Lo_12);
        }
        Var_46 = (MR_Integer) 255;
        V_8 = (Var_41 & Var_46);
        Var_50 = mercury_drive__zs_1_f_0(V_8);
        Var_51 = mercury_drive__parbit_1_f_0(V_8);
        Var_49 = (Var_50 | Var_51);
        Var_53 = (A_6 ^ V_8);
        Var_54 = (MR_Integer) 16;
        Var_52 = (Var_53 & Var_54);
        Var_48 = (Var_49 | Var_52);
        Var_56 = (MR_Integer) 2;
        Var_55 = (F_7 & Var_56);
        Var_47 = (Var_48 | Var_55);
        succeeded = (Hi_11 == (MR_Integer) 0);
        if (succeeded)
          Var_57 = (MR_Integer) 0;
        else
          Var_57 = (MR_Integer) 1;
        Flags_10 = (Var_47 | Var_57);
      }
      else
      {
        succeeded = (Y_4 == (MR_Integer) 5);
        if (succeeded)
        {
          MR_Integer Var_58 = (MR_Integer) 255;
          MR_Integer Var_59;
          MR_Integer Var_60;
          MR_Integer Var_61;
          MR_Integer Var_62;
          MR_Integer Var_63;
          MR_Integer Var_64;

          V_8 = (A_6 ^ Var_58);
          Var_61 = (MR_Integer) 197;
          Var_60 = (F_7 & Var_61);
          Var_63 = (MR_Integer) 40;
          Var_62 = (V_8 & Var_63);
          Var_59 = (Var_60 | Var_62);
          Var_64 = (MR_Integer) 18;
          Flags_10 = (Var_59 | Var_64);
        }
        else
        {
          MR_Integer Var_65;
          MR_Integer Var_66;
          MR_Integer Var_67;
          MR_Integer Var_68;
          MR_Integer Var_69;
          MR_Integer Var_70;

          V_8 = A_6;
          Var_67 = (MR_Integer) 196;
          Var_66 = (F_7 & Var_67);
          Var_69 = (MR_Integer) 40;
          Var_68 = (A_6 & Var_69);
          Var_65 = (Var_66 | Var_68);
          succeeded = (Y_4 == (MR_Integer) 6);
          if (succeeded)
            Var_70 = (MR_Integer) 1;
          else
          {
            MR_Integer Var_71;
            MR_Integer Var_72 = (MR_Integer) 1;

            Var_71 = (F_7 & Var_72);
            succeeded = (Var_71 == (MR_Integer) 0);
            if (succeeded)
              Var_70 = (MR_Integer) 1;
            else
              Var_70 = (MR_Integer) 16;
          }
          Flags_10 = (Var_65 | Var_70);
        }
      }
    }
    Var_75 = (MR_Integer) 133376;
    Var_76 = (MR_Integer) 7;
    Var_73 = (MR_Integer) ((MR_Unsigned) Var_75 + (MR_Unsigned) Var_76);
{
#define MR_PROC_LABEL mercury_drive__zacc_3_p_0

	MR_Integer I;
	MR_Integer V;
	MR_Word IO0;
	MR_Word IO;

	I = Var_73 ;
	V = V_8 ;
	IO0 = (MR_Word)(MR_Integer) 0 ;
		{
md_cells[(unsigned) I] = (unsigned) V; IO = IO0;

		;}
#undef MR_PROC_LABEL
}
    Var_79 = (MR_Integer) 133376;
    Var_80 = (MR_Integer) 8;
    Var_77 = (MR_Integer) ((MR_Unsigned) Var_79 + (MR_Unsigned) Var_80);
{
#define MR_PROC_LABEL mercury_drive__zacc_3_p_0

	MR_Integer I;
	MR_Integer V;
	MR_Word IO0;
	MR_Word IO;

	I = Var_77 ;
	V = Flags_10 ;
	IO0 = (MR_Word)(MR_Integer) 0 ;
		{
md_cells[(unsigned) I] = (unsigned) V; IO = IO0;

		;}
#undef MR_PROC_LABEL
}
  }
}

static void MR_CALL 
mercury_drive__rot_5_p_0(
  MR_Integer Y_6,
  MR_Integer A_7,
  MR_Integer F_8,
  MR_Integer * V_9,
  MR_Integer * C_10)
{
  {
    MR_bool succeeded;

    if ((((MR_Unsigned) Y_6) <= ((MR_Unsigned) 6)))
      if (((MR_Unsigned) 85U & (((MR_Integer) 1 << Y_6))))
        succeeded = MR_TRUE;
      else
        succeeded = MR_FALSE;
    else
      succeeded = MR_FALSE;
    if (succeeded)
    {
      MR_Integer Var_11 = (MR_Integer) 7;
      MR_Integer Var_12;
      MR_Integer Var_13;
      MR_Integer Var_14;
      MR_Integer Var_15;
      MR_Integer Var_16;

      *C_10 = (A_7 >> Var_11);
      Var_14 = (MR_Integer) 1;
      Var_13 = (A_7 << Var_14);
      Var_15 = (MR_Integer) 255;
      Var_12 = (Var_13 & Var_15);
      succeeded = (Y_6 == (MR_Integer) 0);
      if (succeeded)
        Var_16 = *C_10;
      else
      {
        succeeded = (Y_6 == (MR_Integer) 2);
        if (succeeded)
        {
          MR_Integer Var_17 = (MR_Integer) 1;

          Var_16 = (F_8 & Var_17);
        }
        else
        {
          succeeded = (Y_6 == (MR_Integer) 6);
          if (succeeded)
            Var_16 = (MR_Integer) 1;
          else
            Var_16 = (MR_Integer) 0;
        }
      }
      *V_9 = (Var_12 | Var_16);
    }
    else
    {
      MR_Integer Var_18 = (MR_Integer) 1;
      MR_Integer Var_19;
      MR_Integer Var_20;
      MR_Integer Var_21;

      *C_10 = (A_7 & Var_18);
      Var_20 = (MR_Integer) 1;
      Var_19 = (A_7 >> Var_20);
      succeeded = (Y_6 == (MR_Integer) 1);
      if (succeeded)
      {
        MR_Integer Var_22 = (MR_Integer) 7;

        Var_21 = (*C_10 << Var_22);
      }
      else
      {
        succeeded = (Y_6 == (MR_Integer) 3);
        if (succeeded)
        {
          MR_Integer Var_23;
          MR_Integer Var_24 = (MR_Integer) 1;
          MR_Integer Var_25;

          Var_23 = (F_8 & Var_24);
          Var_25 = (MR_Integer) 7;
          Var_21 = (Var_23 << Var_25);
        }
        else
        {
          succeeded = (Y_6 == (MR_Integer) 5);
          if (succeeded)
          {
            MR_Integer Var_26 = (MR_Integer) 128;

            Var_21 = (A_7 & Var_26);
          }
          else
            Var_21 = (MR_Integer) 0;
        }
      }
      *V_9 = (Var_19 | Var_21);
    }
  }
}

static void MR_CALL 
mercury_drive__zswap_4_p_0(
  MR_Integer R_5,
  MR_Integer N_6)
{
  while (MR_TRUE)
  {
    MR_bool succeeded;
    MR_Integer Var_12 = (MR_Integer) 0;

    // setup for model_det tailcalls optimized into a loop
    ;
    succeeded = (N_6 > Var_12);
    if (succeeded)
    {
      MR_Integer A_8;
      MR_Integer B_9;
      MR_Integer Var_13;
      MR_Integer Var_15 = (MR_Integer) 133376;
      MR_Integer Var_16;
      MR_Integer Var_18;
      MR_Integer Var_19;
      MR_Integer Var_20;
      MR_Integer Var_21;
      MR_Integer Var_23;
      MR_Integer Var_24;
      MR_Integer Var_26;
      MR_Integer Var_27;
      MR_Integer Var_28;
      MR_Integer Var_29;
      MR_Integer Var_30;
      MR_Integer Var_32;
      MR_Integer Var_33;
      MR_Integer next_value_of_R_5;
      MR_Integer next_value_of_N_6;

      Var_13 = (MR_Integer) ((MR_Unsigned) Var_15 + (MR_Unsigned) R_5);
{
#define MR_PROC_LABEL mercury_drive__zswap_4_p_0

	MR_Integer I;
	MR_Integer V;
	MR_Word IO0;
	MR_Word IO;

	I = Var_13 ;
	IO0 = (MR_Word)(MR_Integer) 0 ;
		{
V = md_cells[(unsigned) I]; IO = IO0;

		;}
#undef MR_PROC_LABEL
	 A_8  = V;
}
      Var_19 = (MR_Integer) 133376;
      Var_20 = (MR_Integer) 32;
      Var_18 = (MR_Integer) ((MR_Unsigned) Var_19 + (MR_Unsigned) Var_20);
      Var_16 = (MR_Integer) ((MR_Unsigned) Var_18 + (MR_Unsigned) R_5);
{
#define MR_PROC_LABEL mercury_drive__zswap_4_p_0

	MR_Integer I;
	MR_Integer V;
	MR_Word IO0;
	MR_Word IO;

	I = Var_16 ;
	IO0 = (MR_Word)(MR_Integer) 0 ;
		{
V = md_cells[(unsigned) I]; IO = IO0;

		;}
#undef MR_PROC_LABEL
	 B_9  = V;
}
      Var_23 = (MR_Integer) 133376;
      Var_21 = (MR_Integer) ((MR_Unsigned) Var_23 + (MR_Unsigned) R_5);
{
#define MR_PROC_LABEL mercury_drive__zswap_4_p_0

	MR_Integer I;
	MR_Integer V;
	MR_Word IO0;
	MR_Word IO;

	I = Var_21 ;
	V = B_9 ;
	IO0 = (MR_Word)(MR_Integer) 0 ;
		{
md_cells[(unsigned) I] = (unsigned) V; IO = IO0;

		;}
#undef MR_PROC_LABEL
}
      Var_27 = (MR_Integer) 133376;
      Var_28 = (MR_Integer) 32;
      Var_26 = (MR_Integer) ((MR_Unsigned) Var_27 + (MR_Unsigned) Var_28);
      Var_24 = (MR_Integer) ((MR_Unsigned) Var_26 + (MR_Unsigned) R_5);
{
#define MR_PROC_LABEL mercury_drive__zswap_4_p_0

	MR_Integer I;
	MR_Integer V;
	MR_Word IO0;
	MR_Word IO;

	I = Var_24 ;
	V = A_8 ;
	IO0 = (MR_Word)(MR_Integer) 0 ;
		{
md_cells[(unsigned) I] = (unsigned) V; IO = IO0;

		;}
#undef MR_PROC_LABEL
}
      Var_32 = (MR_Integer) 1;
      Var_29 = (MR_Integer) ((MR_Unsigned) R_5 + (MR_Unsigned) Var_32);
      Var_33 = (MR_Integer) 1;
      Var_30 = (MR_Integer) ((MR_Unsigned) N_6 - (MR_Unsigned) Var_33);
      // direct tailcall eliminated
      ;
      next_value_of_R_5 = Var_29;
      next_value_of_N_6 = Var_30;
      R_5 = next_value_of_R_5;
      N_6 = next_value_of_N_6;
      continue;
    }
    break;
  }
}

static void MR_CALL 
mercury_drive__zalu_4_p_0(
  MR_Integer Y_5,
  MR_Integer B_6)
{
  {
    MR_bool succeeded;
    MR_Integer A_8;
    MR_Integer F_9;
    MR_Integer Var_18;
    MR_Integer Var_20 = (MR_Integer) 133376;
    MR_Integer Var_21 = (MR_Integer) 7;
    MR_Integer Var_22;
    MR_Integer Var_24;
    MR_Integer Var_25;

    Var_18 = (MR_Integer) ((MR_Unsigned) Var_20 + (MR_Unsigned) Var_21);
{
#define MR_PROC_LABEL mercury_drive__zalu_4_p_0

	MR_Integer I;
	MR_Integer V;
	MR_Word IO0;
	MR_Word IO;

	I = Var_18 ;
	IO0 = (MR_Word)(MR_Integer) 0 ;
		{
V = md_cells[(unsigned) I]; IO = IO0;

		;}
#undef MR_PROC_LABEL
	 A_8  = V;
}
    Var_24 = (MR_Integer) 133376;
    Var_25 = (MR_Integer) 8;
    Var_22 = (MR_Integer) ((MR_Unsigned) Var_24 + (MR_Unsigned) Var_25);
{
#define MR_PROC_LABEL mercury_drive__zalu_4_p_0

	MR_Integer I;
	MR_Integer V;
	MR_Word IO0;
	MR_Word IO;

	I = Var_22 ;
	IO0 = (MR_Word)(MR_Integer) 0 ;
		{
V = md_cells[(unsigned) I]; IO = IO0;

		;}
#undef MR_PROC_LABEL
	 F_9  = V;
}
    {
      MR_Integer Var_26 = (MR_Integer) 4;

      succeeded = (Y_5 < Var_26);
    }
    if (!(succeeded))
      succeeded = (Y_5 == (MR_Integer) 7);
    if (succeeded)
    {
      MR_Integer Carry_10;
      MR_Integer Sub_11;
      MR_Integer V_12;
      MR_Integer H_13;
      MR_Integer Ov_14;
      MR_Integer Flags_15;
      MR_Integer Var_30;
      MR_Integer Var_31;
      MR_Integer Var_32;
      MR_Integer Var_38;
      MR_Integer Var_39;
      MR_Integer Var_40;
      MR_Integer Var_41;
      MR_Integer Var_42;
      MR_Integer Var_43;
      MR_Integer Var_44;
      MR_Integer Var_45;
      MR_Integer Var_46;
      MR_Integer Var_47;
      MR_Integer Var_48;
      MR_Integer Var_57;
      MR_Integer Var_59;
      MR_Integer Var_60;

      switch (Y_5) {
        default:
          succeeded = MR_FALSE;
          break;
        case (MR_Integer) 1:
          succeeded = MR_TRUE;
          break;
        case (MR_Integer) 3:
          succeeded = MR_TRUE;
          break;
      }
      if (succeeded)
      {
        MR_Integer Var_27 = (MR_Integer) 1;

        Carry_10 = (F_9 & Var_27);
      }
      else
        Carry_10 = (MR_Integer) 0;
      switch (Y_5) {
        default:
          succeeded = MR_FALSE;
          break;
        case (MR_Integer) 2:
          succeeded = MR_TRUE;
          break;
        case (MR_Integer) 3:
          succeeded = MR_TRUE;
          break;
        case (MR_Integer) 7:
          succeeded = MR_TRUE;
          break;
      }
      if (succeeded)
        Sub_11 = (MR_Integer) 1;
      else
        Sub_11 = (MR_Integer) 0;
      succeeded = (Sub_11 == (MR_Integer) 1);
      if (succeeded)
      {
        MR_Integer Var_28 = (MR_Integer) ((MR_Unsigned) A_8 - (MR_Unsigned) B_6);

        V_12 = (MR_Integer) ((MR_Unsigned) Var_28 - (MR_Unsigned) Carry_10);
      }
      else
      {
        MR_Integer Var_29 = (MR_Integer) ((MR_Unsigned) A_8 + (MR_Unsigned) B_6);

        V_12 = (MR_Integer) ((MR_Unsigned) Var_29 + (MR_Unsigned) Carry_10);
      }
      Var_31 = (A_8 ^ B_6);
      Var_30 = (Var_31 ^ V_12);
      Var_32 = (MR_Integer) 16;
      H_13 = (Var_30 & Var_32);
      succeeded = (Sub_11 == (MR_Integer) 1);
      if (succeeded)
      {
        MR_Integer Var_33 = (A_8 ^ B_6);
        MR_Integer Var_34 = (A_8 ^ V_12);

        Ov_14 = (Var_33 & Var_34);
      }
      else
      {
        MR_Integer Var_35;
        MR_Integer Var_36 = (A_8 ^ B_6);
        MR_Integer Var_37;

        Var_35 = ~(Var_36);
        Var_37 = (A_8 ^ V_12);
        Ov_14 = (Var_35 & Var_37);
      }
      Var_41 = mercury_drive__zs_1_f_0(V_12);
      Var_40 = (Var_41 | H_13);
      Var_44 = (MR_Integer) 5;
      Var_43 = (Ov_14 >> Var_44);
      Var_45 = (MR_Integer) 4;
      Var_42 = (Var_43 & Var_45);
      Var_39 = (Var_40 | Var_42);
      Var_47 = (MR_Integer) 1;
      Var_46 = (Sub_11 << Var_47);
      Var_38 = (Var_39 | Var_46);
      {
        MR_Integer Var_50 = (MR_Integer) 0;

        succeeded = (V_12 < Var_50);
      }
      if (!(succeeded))
      {
        MR_Integer Var_49 = (MR_Integer) 255;

        succeeded = (V_12 > Var_49);
      }
      if (succeeded)
        Var_48 = (MR_Integer) 1;
      else
        Var_48 = (MR_Integer) 0;
      Flags_15 = (Var_38 | Var_48);
      succeeded = (Y_5 == (MR_Integer) 7);
      if (!(succeeded))
      {
        MR_Integer Var_51;
        MR_Integer Var_52;
        MR_Integer Var_54 = (MR_Integer) 133376;
        MR_Integer Var_55 = (MR_Integer) 7;
        MR_Integer Var_56;

        Var_51 = (MR_Integer) ((MR_Unsigned) Var_54 + (MR_Unsigned) Var_55);
        Var_56 = (MR_Integer) 255;
        Var_52 = (V_12 & Var_56);
{
#define MR_PROC_LABEL mercury_drive__zalu_4_p_0

	MR_Integer I;
	MR_Integer V;
	MR_Word IO0;
	MR_Word IO;

	I = Var_51 ;
	V = Var_52 ;
	IO0 = (MR_Word)(MR_Integer) 0 ;
		{
md_cells[(unsigned) I] = (unsigned) V; IO = IO0;

		;}
#undef MR_PROC_LABEL
}
      }
      Var_59 = (MR_Integer) 133376;
      Var_60 = (MR_Integer) 8;
      Var_57 = (MR_Integer) ((MR_Unsigned) Var_59 + (MR_Unsigned) Var_60);
{
#define MR_PROC_LABEL mercury_drive__zalu_4_p_0

	MR_Integer I;
	MR_Integer V;
	MR_Word IO0;
	MR_Word IO;

	I = Var_57 ;
	V = Flags_15 ;
	IO0 = (MR_Word)(MR_Integer) 0 ;
		{
md_cells[(unsigned) I] = (unsigned) V; IO = IO0;

		;}
#undef MR_PROC_LABEL
}
    }
    else
    {
      MR_Integer Var_61;
      MR_Integer Var_63;
      MR_Integer Var_64;
      MR_Integer Var_65;
      MR_Integer Var_66;
      MR_Integer Var_68;
      MR_Integer Var_69;
      MR_Integer Var_70;
      MR_Integer Var_71;
      MR_Integer Var_72;
      MR_Integer Var_73;
      MR_Integer V_74;

      succeeded = (Y_5 == (MR_Integer) 4);
      if (succeeded)
        V_74 = (A_8 & B_6);
      else
      {
        succeeded = (Y_5 == (MR_Integer) 5);
        if (succeeded)
          V_74 = (A_8 ^ B_6);
        else
          V_74 = (A_8 | B_6);
      }
      Var_63 = (MR_Integer) 133376;
      Var_64 = (MR_Integer) 7;
      Var_61 = (MR_Integer) ((MR_Unsigned) Var_63 + (MR_Unsigned) Var_64);
{
#define MR_PROC_LABEL mercury_drive__zalu_4_p_0

	MR_Integer I;
	MR_Integer V;
	MR_Word IO0;
	MR_Word IO;

	I = Var_61 ;
	V = V_74 ;
	IO0 = (MR_Word)(MR_Integer) 0 ;
		{
md_cells[(unsigned) I] = (unsigned) V; IO = IO0;

		;}
#undef MR_PROC_LABEL
}
      Var_68 = (MR_Integer) 133376;
      Var_69 = (MR_Integer) 8;
      Var_65 = (MR_Integer) ((MR_Unsigned) Var_68 + (MR_Unsigned) Var_69);
      Var_71 = mercury_drive__zs_1_f_0(V_74);
      Var_72 = mercury_drive__parbit_1_f_0(V_74);
      Var_70 = (Var_71 | Var_72);
      succeeded = (Y_5 == (MR_Integer) 4);
      if (succeeded)
        Var_73 = (MR_Integer) 16;
      else
        Var_73 = (MR_Integer) 0;
      Var_66 = (Var_70 | Var_73);
{
#define MR_PROC_LABEL mercury_drive__zalu_4_p_0

	MR_Integer I;
	MR_Integer V;
	MR_Word IO0;
	MR_Word IO;

	I = Var_65 ;
	V = Var_66 ;
	IO0 = (MR_Word)(MR_Integer) 0 ;
		{
md_cells[(unsigned) I] = (unsigned) V; IO = IO0;

		;}
#undef MR_PROC_LABEL
}
    }
  }
}

static MR_Integer MR_CALL 
mercury_drive__parbit_1_f_0(
  MR_Integer V_3)
{
  {
    MR_bool succeeded;
    MR_Integer HeadVar__2_2;
    MR_Integer Var_4;
    MR_Integer Var_5;
    MR_Integer Var_6 = (MR_Integer) 27030;
    MR_Integer Var_7;
    MR_Integer Var_8;
    MR_Integer Var_9;
    MR_Integer Var_10 = (MR_Integer) 4;
    MR_Integer Var_11;
    MR_Integer Var_12;

    Var_9 = (V_3 >> Var_10);
    Var_8 = (V_3 ^ Var_9);
    Var_11 = (MR_Integer) 15;
    Var_7 = (Var_8 & Var_11);
    Var_5 = mercury__int__f_62_62_2_f_0(Var_6, Var_7);
    Var_12 = (MR_Integer) 1;
    Var_4 = (Var_5 & Var_12);
    succeeded = (Var_4 == (MR_Integer) 0);
    if (succeeded)
      HeadVar__2_2 = (MR_Integer) 4;
    else
      HeadVar__2_2 = (MR_Integer) 0;
    return HeadVar__2_2;
  }
}

static void MR_CALL 
mercury_drive__zcond_4_p_0(
  MR_Integer C_5,
  MR_Integer * T_6)
{
  {
    MR_bool succeeded;
    MR_Integer F_8;
    MR_Integer Mask_9;
    MR_Integer Var_12;
    MR_Integer Var_14 = (MR_Integer) 133376;
    MR_Integer Var_15 = (MR_Integer) 8;
    MR_Integer Var_16;

    Var_12 = (MR_Integer) ((MR_Unsigned) Var_14 + (MR_Unsigned) Var_15);
{
#define MR_PROC_LABEL mercury_drive__zcond_4_p_0

	MR_Integer I;
	MR_Integer V;
	MR_Word IO0;
	MR_Word IO;

	I = Var_12 ;
	IO0 = (MR_Word)(MR_Integer) 0 ;
		{
V = md_cells[(unsigned) I]; IO = IO0;

		;}
#undef MR_PROC_LABEL
	 F_8  = V;
}
    Var_16 = (MR_Integer) 2;
    succeeded = (C_5 < Var_16);
    if (succeeded)
      Mask_9 = (MR_Integer) 64;
    else
    {
      MR_Integer Var_17 = (MR_Integer) 4;

      succeeded = (C_5 < Var_17);
      if (succeeded)
        Mask_9 = (MR_Integer) 1;
      else
      {
        MR_Integer Var_18 = (MR_Integer) 6;

        succeeded = (C_5 < Var_18);
        if (succeeded)
          Mask_9 = (MR_Integer) 4;
        else
          Mask_9 = (MR_Integer) 128;
      }
    }
    {
      MR_Integer Var_22 = (F_8 & Mask_9);
      MR_Integer Var_23;
      MR_Integer Var_24;

      succeeded = (Var_22 == (MR_Integer) 0);
      if (succeeded)
      {
        Var_24 = (MR_Integer) 1;
        Var_23 = (C_5 & Var_24);
        succeeded = (Var_23 == (MR_Integer) 0);
      }
    }
    if (!(succeeded))
    {
      MR_Integer Var_20;
      MR_Integer Var_21;
      MR_Integer Var_19 = (F_8 & Mask_9);

      succeeded = (Var_19 != (MR_Integer) 0);
      if (succeeded)
      {
        Var_21 = (MR_Integer) 1;
        Var_20 = (C_5 & Var_21);
        succeeded = (Var_20 == (MR_Integer) 1);
      }
    }
    if (succeeded)
      *T_6 = (MR_Integer) 1;
    else
      *T_6 = (MR_Integer) 0;
  }
}

static MR_Integer MR_CALL 
mercury_drive__zs_1_f_0(
  MR_Integer V_3)
{
  {
    MR_bool succeeded;
    MR_Integer HeadVar__2_2;
    MR_Integer Var_4;
    MR_Integer Var_5 = (MR_Integer) 168;
    MR_Integer Var_6;
    MR_Integer Var_7;
    MR_Integer Var_8;

    Var_4 = (V_3 & Var_5);
    Var_8 = (MR_Integer) 255;
    Var_7 = (V_3 & Var_8);
    succeeded = (Var_7 == (MR_Integer) 0);
    if (succeeded)
      Var_6 = (MR_Integer) 64;
    else
      Var_6 = (MR_Integer) 0;
    HeadVar__2_2 = (Var_4 | Var_6);
    return HeadVar__2_2;
  }
}

static void MR_CALL 
mercury_drive__zpop_3_p_0(
  MR_Integer * V_4)
{
  {
    MR_Integer S_6;
    MR_Integer Var_9;
    MR_Integer Var_11 = (MR_Integer) 133376;
    MR_Integer Var_12 = (MR_Integer) 10;
    MR_Integer Var_14;
    MR_Integer Var_15;
    MR_Integer Var_17;
    MR_Integer Var_18;
    MR_Integer Var_19;
    MR_Integer Var_20;
    MR_Integer Var_21;

    Var_9 = (MR_Integer) ((MR_Unsigned) Var_11 + (MR_Unsigned) Var_12);
{
#define MR_PROC_LABEL mercury_drive__zpop_3_p_0

	MR_Integer I;
	MR_Integer V;
	MR_Word IO0;
	MR_Word IO;

	I = Var_9 ;
	IO0 = (MR_Word)(MR_Integer) 0 ;
		{
V = md_cells[(unsigned) I]; IO = IO0;

		;}
#undef MR_PROC_LABEL
	 S_6  = V;
}
    mercury_drive__zwread_4_p_0(S_6, V_4);
    Var_17 = (MR_Integer) 133376;
    Var_18 = (MR_Integer) 10;
    Var_14 = (MR_Integer) ((MR_Unsigned) Var_17 + (MR_Unsigned) Var_18);
    Var_20 = (MR_Integer) 2;
    Var_19 = (MR_Integer) ((MR_Unsigned) S_6 + (MR_Unsigned) Var_20);
    Var_21 = (MR_Integer) 65535;
    Var_15 = (Var_19 & Var_21);
{
#define MR_PROC_LABEL mercury_drive__zpop_3_p_0

	MR_Integer I;
	MR_Integer V;
	MR_Word IO0;
	MR_Word IO;

	I = Var_14 ;
	V = Var_15 ;
	IO0 = (MR_Word)(MR_Integer) 0 ;
		{
md_cells[(unsigned) I] = (unsigned) V; IO = IO0;

		;}
#undef MR_PROC_LABEL
}
  }
}

static void MR_CALL 
mercury_drive__zrw_4_p_0(
  MR_Integer R_5,
  MR_Integer V_6)
{
  {
    MR_bool succeeded = (R_5 == (MR_Integer) 6);

    if (succeeded)
    {
      MR_Integer A_8;
      MR_Integer Var_11 = (MR_Integer) 2;

      mercury_drive__zp_4_p_0(Var_11, &A_8);
      mercury_drive__zwrite_4_p_0(A_8, V_6);
    }
    else
    {
      MR_Integer Var_14;
      MR_Integer Var_15;
      MR_Integer Var_17 = (MR_Integer) 133376;
      MR_Integer Var_18;

      Var_14 = (MR_Integer) ((MR_Unsigned) Var_17 + (MR_Unsigned) R_5);
      Var_18 = (MR_Integer) 255;
      Var_15 = (V_6 & Var_18);
{
#define MR_PROC_LABEL mercury_drive__zrw_4_p_0

	MR_Integer I;
	MR_Integer V;
	MR_Word IO0;
	MR_Word IO;

	I = Var_14 ;
	V = Var_15 ;
	IO0 = (MR_Word)(MR_Integer) 0 ;
		{
md_cells[(unsigned) I] = (unsigned) V; IO = IO0;

		;}
#undef MR_PROC_LABEL
}
    }
  }
}

static void MR_CALL 
mercury_drive__zr_4_p_0(
  MR_Integer R_5,
  MR_Integer * V_6)
{
  {
    MR_bool succeeded = (R_5 == (MR_Integer) 6);

    if (succeeded)
    {
      MR_Integer A_8;
      MR_Integer Var_11 = (MR_Integer) 2;

      mercury_drive__zp_4_p_0(Var_11, &A_8);
      mercury_drive__zread_4_p_0(A_8, V_6);
    }
    else
    {
      MR_Integer Var_14;
      MR_Integer Var_16 = (MR_Integer) 133376;

      Var_14 = (MR_Integer) ((MR_Unsigned) Var_16 + (MR_Unsigned) R_5);
{
#define MR_PROC_LABEL mercury_drive__zr_4_p_0

	MR_Integer I;
	MR_Integer V;
	MR_Word IO0;
	MR_Word IO;

	I = Var_14 ;
	IO0 = (MR_Word)(MR_Integer) 0 ;
		{
V = md_cells[(unsigned) I]; IO = IO0;

		;}
#undef MR_PROC_LABEL
	 *V_6  = V;
}
    }
  }
}

static void MR_CALL 
mercury_drive__zpw_4_p_0(
  MR_Integer P_5,
  MR_Integer V_6)
{
  {
    MR_bool succeeded = (P_5 == (MR_Integer) 3);

    if (succeeded)
    {
      MR_Integer Var_10;
      MR_Integer Var_11;
      MR_Integer Var_13 = (MR_Integer) 133376;
      MR_Integer Var_14 = (MR_Integer) 10;
      MR_Integer Var_15;

      Var_10 = (MR_Integer) ((MR_Unsigned) Var_13 + (MR_Unsigned) Var_14);
      Var_15 = (MR_Integer) 65535;
      Var_11 = (V_6 & Var_15);
{
#define MR_PROC_LABEL mercury_drive__zpw_4_p_0

	MR_Integer I;
	MR_Integer V;
	MR_Word IO0;
	MR_Word IO;

	I = Var_10 ;
	V = Var_11 ;
	IO0 = (MR_Word)(MR_Integer) 0 ;
		{
md_cells[(unsigned) I] = (unsigned) V; IO = IO0;

		;}
#undef MR_PROC_LABEL
}
    }
    else
    {
      MR_Integer Var_16;
      MR_Integer Var_17;
      MR_Integer Var_19 = (MR_Integer) 133376;
      MR_Integer Var_20;
      MR_Integer Var_21 = (MR_Integer) 2;
      MR_Integer Var_22;
      MR_Integer Var_23;
      MR_Integer Var_24;
      MR_Integer Var_25;
      MR_Integer Var_26;
      MR_Integer Var_28;
      MR_Integer Var_29;
      MR_Integer Var_30;
      MR_Integer Var_31;
      MR_Integer Var_32;
      MR_Integer Var_33;

      Var_20 = (MR_Integer) ((MR_Unsigned) Var_21 * (MR_Unsigned) P_5);
      Var_16 = (MR_Integer) ((MR_Unsigned) Var_19 + (MR_Unsigned) Var_20);
      Var_23 = (MR_Integer) 8;
      Var_22 = (V_6 >> Var_23);
      Var_24 = (MR_Integer) 255;
      Var_17 = (Var_22 & Var_24);
{
#define MR_PROC_LABEL mercury_drive__zpw_4_p_0

	MR_Integer I;
	MR_Integer V;
	MR_Word IO0;
	MR_Word IO;

	I = Var_16 ;
	V = Var_17 ;
	IO0 = (MR_Word)(MR_Integer) 0 ;
		{
md_cells[(unsigned) I] = (unsigned) V; IO = IO0;

		;}
#undef MR_PROC_LABEL
}
      Var_29 = (MR_Integer) 133376;
      Var_31 = (MR_Integer) 2;
      Var_30 = (MR_Integer) ((MR_Unsigned) Var_31 * (MR_Unsigned) P_5);
      Var_28 = (MR_Integer) ((MR_Unsigned) Var_29 + (MR_Unsigned) Var_30);
      Var_32 = (MR_Integer) 1;
      Var_25 = (MR_Integer) ((MR_Unsigned) Var_28 + (MR_Unsigned) Var_32);
      Var_33 = (MR_Integer) 255;
      Var_26 = (V_6 & Var_33);
{
#define MR_PROC_LABEL mercury_drive__zpw_4_p_0

	MR_Integer I;
	MR_Integer V;
	MR_Word IO0;
	MR_Word IO;

	I = Var_25 ;
	V = Var_26 ;
	IO0 = (MR_Word)(MR_Integer) 0 ;
		{
md_cells[(unsigned) I] = (unsigned) V; IO = IO0;

		;}
#undef MR_PROC_LABEL
}
    }
  }
}

static void MR_CALL 
mercury_drive__zp_4_p_0(
  MR_Integer P_5,
  MR_Integer * V_6)
{
  {
    MR_bool succeeded = (P_5 == (MR_Integer) 3);

    if (succeeded)
    {
      MR_Integer Var_12;
      MR_Integer Var_14 = (MR_Integer) 133376;
      MR_Integer Var_15 = (MR_Integer) 10;

      Var_12 = (MR_Integer) ((MR_Unsigned) Var_14 + (MR_Unsigned) Var_15);
{
#define MR_PROC_LABEL mercury_drive__zp_4_p_0

	MR_Integer I;
	MR_Integer V;
	MR_Word IO0;
	MR_Word IO;

	I = Var_12 ;
	IO0 = (MR_Word)(MR_Integer) 0 ;
		{
V = md_cells[(unsigned) I]; IO = IO0;

		;}
#undef MR_PROC_LABEL
	 *V_6  = V;
}
    }
    else
    {
      MR_Integer H_8;
      MR_Integer L_9;
      MR_Integer Var_16;
      MR_Integer Var_18 = (MR_Integer) 133376;
      MR_Integer Var_19;
      MR_Integer Var_20 = (MR_Integer) 2;
      MR_Integer Var_21;
      MR_Integer Var_23;
      MR_Integer Var_24;
      MR_Integer Var_25;
      MR_Integer Var_26;
      MR_Integer Var_27;
      MR_Integer Var_28;
      MR_Integer Var_29;

      Var_19 = (MR_Integer) ((MR_Unsigned) Var_20 * (MR_Unsigned) P_5);
      Var_16 = (MR_Integer) ((MR_Unsigned) Var_18 + (MR_Unsigned) Var_19);
{
#define MR_PROC_LABEL mercury_drive__zp_4_p_0

	MR_Integer I;
	MR_Integer V;
	MR_Word IO0;
	MR_Word IO;

	I = Var_16 ;
	IO0 = (MR_Word)(MR_Integer) 0 ;
		{
V = md_cells[(unsigned) I]; IO = IO0;

		;}
#undef MR_PROC_LABEL
	 H_8  = V;
}
      Var_24 = (MR_Integer) 133376;
      Var_26 = (MR_Integer) 2;
      Var_25 = (MR_Integer) ((MR_Unsigned) Var_26 * (MR_Unsigned) P_5);
      Var_23 = (MR_Integer) ((MR_Unsigned) Var_24 + (MR_Unsigned) Var_25);
      Var_27 = (MR_Integer) 1;
      Var_21 = (MR_Integer) ((MR_Unsigned) Var_23 + (MR_Unsigned) Var_27);
{
#define MR_PROC_LABEL mercury_drive__zp_4_p_0

	MR_Integer I;
	MR_Integer V;
	MR_Word IO0;
	MR_Word IO;

	I = Var_21 ;
	IO0 = (MR_Word)(MR_Integer) 0 ;
		{
V = md_cells[(unsigned) I]; IO = IO0;

		;}
#undef MR_PROC_LABEL
	 L_9  = V;
}
      Var_29 = (MR_Integer) 8;
      Var_28 = (H_8 << Var_29);
      *V_6 = (Var_28 | L_9);
    }
  }
}

static void MR_CALL 
mercury_drive__zwread_4_p_0(
  MR_Integer A_5,
  MR_Integer * V_6)
{
  {
    MR_Integer L_8;
    MR_Integer H_9;
    MR_Integer Var_13;
    MR_Integer Var_15;
    MR_Integer Var_16;
    MR_Integer Var_17;

    mercury_drive__zread_4_p_0(A_5, &L_8);
    Var_15 = (MR_Integer) 1;
    Var_13 = (MR_Integer) ((MR_Unsigned) A_5 + (MR_Unsigned) Var_15);
    mercury_drive__zread_4_p_0(Var_13, &H_9);
    Var_17 = (MR_Integer) 8;
    Var_16 = (H_9 << Var_17);
    *V_6 = (L_8 | Var_16);
  }
}

static void MR_CALL 
mercury_drive__zwfetch_3_p_0(
  MR_Integer * V_4)
{
  {
    MR_Integer L_6;
    MR_Integer H_7;
    MR_Integer Var_12;
    MR_Integer Var_13;

    mercury_drive__zfetch_3_p_0(&L_6);
    mercury_drive__zfetch_3_p_0(&H_7);
    Var_13 = (MR_Integer) 8;
    Var_12 = (H_7 << Var_13);
    *V_4 = (L_6 | Var_12);
  }
}

static void MR_CALL 
mercury_drive__zfetch_3_p_0(
  MR_Integer * V_4)
{
  {
    MR_Integer P_6;
    MR_Integer Var_9;
    MR_Integer Var_11 = (MR_Integer) 133376;
    MR_Integer Var_12 = (MR_Integer) 9;
    MR_Integer Var_14;
    MR_Integer Var_15;
    MR_Integer Var_17;
    MR_Integer Var_18;
    MR_Integer Var_19;
    MR_Integer Var_20;
    MR_Integer Var_21;

    Var_9 = (MR_Integer) ((MR_Unsigned) Var_11 + (MR_Unsigned) Var_12);
{
#define MR_PROC_LABEL mercury_drive__zfetch_3_p_0

	MR_Integer I;
	MR_Integer V;
	MR_Word IO0;
	MR_Word IO;

	I = Var_9 ;
	IO0 = (MR_Word)(MR_Integer) 0 ;
		{
V = md_cells[(unsigned) I]; IO = IO0;

		;}
#undef MR_PROC_LABEL
	 P_6  = V;
}
    mercury_drive__zread_4_p_0(P_6, V_4);
    Var_17 = (MR_Integer) 133376;
    Var_18 = (MR_Integer) 9;
    Var_14 = (MR_Integer) ((MR_Unsigned) Var_17 + (MR_Unsigned) Var_18);
    Var_20 = (MR_Integer) 1;
    Var_19 = (MR_Integer) ((MR_Unsigned) P_6 + (MR_Unsigned) Var_20);
    Var_21 = (MR_Integer) 65535;
    Var_15 = (Var_19 & Var_21);
{
#define MR_PROC_LABEL mercury_drive__zfetch_3_p_0

	MR_Integer I;
	MR_Integer V;
	MR_Word IO0;
	MR_Word IO;

	I = Var_14 ;
	V = Var_15 ;
	IO0 = (MR_Word)(MR_Integer) 0 ;
		{
md_cells[(unsigned) I] = (unsigned) V; IO = IO0;

		;}
#undef MR_PROC_LABEL
}
  }
}

static void MR_CALL 
mercury_drive__zread_4_p_0(
  MR_Integer Addr_5,
  MR_Integer * V_6)
{
  {
    MR_bool succeeded;
    MR_Integer A_8;
    MR_Integer Var_13 = (MR_Integer) 65535;
    MR_Integer Var_14;

    A_8 = (Addr_5 & Var_13);
    Var_14 = (MR_Integer) 16384;
    succeeded = (A_8 < Var_14);
    if (succeeded)
    {
      MR_Integer Var_15;
      MR_Integer Var_17 = (MR_Integer) 135168;
      MR_Integer Var_18;
      MR_Integer Var_19 = (MR_Integer) 8191;

      Var_18 = (A_8 & Var_19);
      Var_15 = (MR_Integer) ((MR_Unsigned) Var_17 + (MR_Unsigned) Var_18);
{
#define MR_PROC_LABEL mercury_drive__zread_4_p_0

	MR_Integer I;
	MR_Integer V;
	MR_Word IO0;
	MR_Word IO;

	I = Var_15 ;
	IO0 = (MR_Word)(MR_Integer) 0 ;
		{
V = md_cells[(unsigned) I]; IO = IO0;

		;}
#undef MR_PROC_LABEL
	 *V_6  = V;
}
    }
    else
    {
      MR_Integer Var_20 = (MR_Integer) 32768;

      succeeded = (A_8 >= Var_20);
      if (succeeded)
      {
        MR_Integer Bank_9;
        MR_Integer P_10;
        MR_Integer Var_21;
        MR_Integer Var_23 = (MR_Integer) 133376;
        MR_Integer Var_24 = (MR_Integer) 20;
        MR_Integer Var_25;
        MR_Integer Var_26;
        MR_Integer Var_27;
        MR_Integer Var_28;
        MR_Integer Var_29;
        MR_Integer Var_30;

        Var_21 = (MR_Integer) ((MR_Unsigned) Var_23 + (MR_Unsigned) Var_24);
{
#define MR_PROC_LABEL mercury_drive__zread_4_p_0

	MR_Integer I;
	MR_Integer V;
	MR_Word IO0;
	MR_Word IO;

	I = Var_21 ;
	IO0 = (MR_Word)(MR_Integer) 0 ;
		{
V = md_cells[(unsigned) I]; IO = IO0;

		;}
#undef MR_PROC_LABEL
	 Bank_9  = V;
}
        Var_26 = (MR_Integer) 15;
        Var_25 = (Bank_9 << Var_26);
        Var_28 = (MR_Integer) 32767;
        Var_27 = (A_8 & Var_28);
        P_10 = (MR_Integer) ((MR_Unsigned) Var_25 + (MR_Unsigned) Var_27);
        Var_29 = (MR_Integer) 10485760;
        succeeded = (P_10 >= Var_29);
        if (succeeded)
        {
          Var_30 = (MR_Integer) 10551296;
          succeeded = (P_10 < Var_30);
        }
        if (succeeded)
          *V_6 = (MR_Integer) 255;
        else
        {
          MR_Integer Var_31 = (MR_Integer) 1;

          mercury_drive__bus_read_5_p_0(P_10, Var_31, V_6);
        }
      }
      else
        *V_6 = (MR_Integer) 0;
    }
  }
}

static void MR_CALL 
mercury_drive__zpush_3_p_0(
  MR_Integer V_4)
{
  {
    MR_Integer S_6;
    MR_Integer Var_9;
    MR_Integer Var_11 = (MR_Integer) 133376;
    MR_Integer Var_12 = (MR_Integer) 10;
    MR_Integer Var_13;
    MR_Integer Var_14;
    MR_Integer Var_16;
    MR_Integer Var_17;
    MR_Integer Var_18;
    MR_Integer Var_19;
    MR_Integer Var_20;
    MR_Integer Var_21;
    MR_Integer Var_23;

    Var_9 = (MR_Integer) ((MR_Unsigned) Var_11 + (MR_Unsigned) Var_12);
{
#define MR_PROC_LABEL mercury_drive__zpush_3_p_0

	MR_Integer I;
	MR_Integer V;
	MR_Word IO0;
	MR_Word IO;

	I = Var_9 ;
	IO0 = (MR_Word)(MR_Integer) 0 ;
		{
V = md_cells[(unsigned) I]; IO = IO0;

		;}
#undef MR_PROC_LABEL
	 S_6  = V;
}
    Var_16 = (MR_Integer) 133376;
    Var_17 = (MR_Integer) 10;
    Var_13 = (MR_Integer) ((MR_Unsigned) Var_16 + (MR_Unsigned) Var_17);
    Var_19 = (MR_Integer) 2;
    Var_18 = (MR_Integer) ((MR_Unsigned) S_6 - (MR_Unsigned) Var_19);
    Var_20 = (MR_Integer) 65535;
    Var_14 = (Var_18 & Var_20);
{
#define MR_PROC_LABEL mercury_drive__zpush_3_p_0

	MR_Integer I;
	MR_Integer V;
	MR_Word IO0;
	MR_Word IO;

	I = Var_13 ;
	V = Var_14 ;
	IO0 = (MR_Word)(MR_Integer) 0 ;
		{
md_cells[(unsigned) I] = (unsigned) V; IO = IO0;

		;}
#undef MR_PROC_LABEL
}
    Var_23 = (MR_Integer) 2;
    Var_21 = (MR_Integer) ((MR_Unsigned) S_6 - (MR_Unsigned) Var_23);
    mercury_drive__zwwrite_4_p_0(Var_21, V_4);
  }
}

static void MR_CALL 
mercury_drive__zwwrite_4_p_0(
  MR_Integer A_5,
  MR_Integer V_6)
{
  {
    MR_Integer Var_11;
    MR_Integer Var_12;
    MR_Integer Var_14;
    MR_Integer Var_15;

    mercury_drive__zwrite_4_p_0(A_5, V_6);
    Var_14 = (MR_Integer) 1;
    Var_11 = (MR_Integer) ((MR_Unsigned) A_5 + (MR_Unsigned) Var_14);
    Var_15 = (MR_Integer) 8;
    Var_12 = (V_6 >> Var_15);
    mercury_drive__zwrite_4_p_0(Var_11, Var_12);
  }
}

static void MR_CALL 
mercury_drive__zwrite_4_p_0(
  MR_Integer Addr_5,
  MR_Integer V0_6)
{
  {
    MR_bool succeeded;
    MR_Integer A_8;
    MR_Integer V_9;
    MR_Integer Var_15 = (MR_Integer) 65535;
    MR_Integer Var_16;
    MR_Integer Var_17;

    A_8 = (Addr_5 & Var_15);
    Var_16 = (MR_Integer) 255;
    V_9 = (V0_6 & Var_16);
    Var_17 = (MR_Integer) 16384;
    succeeded = (A_8 < Var_17);
    if (succeeded)
    {
      MR_Integer Var_18;
      MR_Integer Var_20 = (MR_Integer) 135168;
      MR_Integer Var_21;
      MR_Integer Var_22 = (MR_Integer) 8191;

      Var_21 = (A_8 & Var_22);
      Var_18 = (MR_Integer) ((MR_Unsigned) Var_20 + (MR_Unsigned) Var_21);
{
#define MR_PROC_LABEL mercury_drive__zwrite_4_p_0

	MR_Integer I;
	MR_Integer V;
	MR_Word IO0;
	MR_Word IO;

	I = Var_18 ;
	V = V_9 ;
	IO0 = (MR_Word)(MR_Integer) 0 ;
		{
md_cells[(unsigned) I] = (unsigned) V; IO = IO0;

		;}
#undef MR_PROC_LABEL
}
    }
    else
    {
      MR_Integer Var_23 = (MR_Integer) 16384;
      MR_Integer Var_24;

      succeeded = (A_8 >= Var_23);
      if (succeeded)
      {
        Var_24 = (MR_Integer) 24576;
        succeeded = (A_8 < Var_24);
      }
      if (succeeded)
      {
        MR_Integer Var_25;
        MR_Integer Var_27 = (MR_Integer) 3;

        Var_25 = (A_8 & Var_27);
        mercury_drive__ym_write_4_p_0(Var_25, V_9);
      }
      else
      {
        MR_Integer Var_28 = (MR_Integer) 24576;
        MR_Integer Var_29;

        succeeded = (A_8 >= Var_28);
        if (succeeded)
        {
          Var_29 = (MR_Integer) 24832;
          succeeded = (A_8 < Var_29);
        }
        if (succeeded)
        {
          MR_Integer B_10;
          MR_Integer Var_30;
          MR_Integer Var_32 = (MR_Integer) 133376;
          MR_Integer Var_33 = (MR_Integer) 20;
          MR_Integer Var_34;
          MR_Integer Var_35;
          MR_Integer Var_37;
          MR_Integer Var_38;
          MR_Integer Var_39;
          MR_Integer Var_40;
          MR_Integer Var_41;
          MR_Integer Var_42;
          MR_Integer Var_43;
          MR_Integer Var_44;

          Var_30 = (MR_Integer) ((MR_Unsigned) Var_32 + (MR_Unsigned) Var_33);
{
#define MR_PROC_LABEL mercury_drive__zwrite_4_p_0

	MR_Integer I;
	MR_Integer V;
	MR_Word IO0;
	MR_Word IO;

	I = Var_30 ;
	IO0 = (MR_Word)(MR_Integer) 0 ;
		{
V = md_cells[(unsigned) I]; IO = IO0;

		;}
#undef MR_PROC_LABEL
	 B_10  = V;
}
          Var_37 = (MR_Integer) 133376;
          Var_38 = (MR_Integer) 20;
          Var_34 = (MR_Integer) ((MR_Unsigned) Var_37 + (MR_Unsigned) Var_38);
          Var_40 = (MR_Integer) 1;
          Var_39 = (B_10 >> Var_40);
          Var_43 = (MR_Integer) 1;
          Var_42 = (V_9 & Var_43);
          Var_44 = (MR_Integer) 8;
          Var_41 = (Var_42 << Var_44);
          Var_35 = (Var_39 | Var_41);
{
#define MR_PROC_LABEL mercury_drive__zwrite_4_p_0

	MR_Integer I;
	MR_Integer V;
	MR_Word IO0;
	MR_Word IO;

	I = Var_34 ;
	V = Var_35 ;
	IO0 = (MR_Word)(MR_Integer) 0 ;
		{
md_cells[(unsigned) I] = (unsigned) V; IO = IO0;

		;}
#undef MR_PROC_LABEL
}
        }
        else
        {
          succeeded = (A_8 == (MR_Integer) 32529);
          if (succeeded)
            mercury_drive__psg_write_3_p_0(V_9);
          else
          {
            MR_Integer Var_46 = (MR_Integer) 32768;

            succeeded = (A_8 >= Var_46);
            if (succeeded)
            {
              MR_Integer Bank_11;
              MR_Integer P_12;
              MR_Integer Var_47;
              MR_Integer Var_49 = (MR_Integer) 133376;
              MR_Integer Var_50 = (MR_Integer) 20;
              MR_Integer Var_51;
              MR_Integer Var_52;
              MR_Integer Var_53;
              MR_Integer Var_54;
              MR_Integer Var_55;

              Var_47 = (MR_Integer) ((MR_Unsigned) Var_49 + (MR_Unsigned) Var_50);
{
#define MR_PROC_LABEL mercury_drive__zwrite_4_p_0

	MR_Integer I;
	MR_Integer V;
	MR_Word IO0;
	MR_Word IO;

	I = Var_47 ;
	IO0 = (MR_Word)(MR_Integer) 0 ;
		{
V = md_cells[(unsigned) I]; IO = IO0;

		;}
#undef MR_PROC_LABEL
	 Bank_11  = V;
}
              Var_52 = (MR_Integer) 15;
              Var_51 = (Bank_11 << Var_52);
              Var_54 = (MR_Integer) 32767;
              Var_53 = (A_8 & Var_54);
              P_12 = (MR_Integer) ((MR_Unsigned) Var_51 + (MR_Unsigned) Var_53);
              Var_55 = (MR_Integer) 14680064;
              succeeded = (P_12 >= Var_55);
              if (succeeded)
              {
                MR_Integer Var_56 = (MR_Integer) 1;

                mercury_drive__bus_write_5_p_0(P_12, Var_56, V_9);
              }
            }
          }
        }
      }
    }
  }
}

static void MR_CALL 
mercury_drive__interrupt_4_p_0(
  MR_Integer Cpu_5,
  MR_Integer Level_6)
{
  {
    MR_bool succeeded = (Cpu_5 == (MR_Integer) 0);
    MR_Integer Base_8;
    MR_Integer F_9;
    MR_Integer Bad_10;
    MR_Integer Var_15;
    MR_Integer Var_17;
    MR_Integer Var_18;
    MR_Integer Var_20;
    MR_Integer Var_21;
    MR_Integer Var_22;
    MR_Integer Var_23;

    if (succeeded)
      Base_8 = (MR_Integer) 0;
    else
      Base_8 = (MR_Integer) 299008;
    Var_17 = (MR_Integer) 17;
    Var_15 = (MR_Integer) ((MR_Unsigned) Base_8 + (MR_Unsigned) Var_17);
{
#define MR_PROC_LABEL mercury_drive__interrupt_4_p_0

	MR_Integer I;
	MR_Integer V;
	MR_Word IO0;
	MR_Word IO;

	I = Var_15 ;
	IO0 = (MR_Word)(MR_Integer) 0 ;
		{
V = md_cells[(unsigned) I]; IO = IO0;

		;}
#undef MR_PROC_LABEL
	 F_9  = V;
}
    Var_18 = (MR_Integer) 19;
{
#define MR_PROC_LABEL mercury_drive__interrupt_4_p_0

	MR_Integer I;
	MR_Integer V;
	MR_Word IO0;
	MR_Word IO;

	I = Var_18 ;
	IO0 = (MR_Word)(MR_Integer) 0 ;
		{
V = md_cells[(unsigned) I]; IO = IO0;

		;}
#undef MR_PROC_LABEL
	 Bad_10  = V;
}
    Var_22 = (MR_Integer) 8;
    Var_21 = (F_9 >> Var_22);
    Var_23 = (MR_Integer) 7;
    Var_20 = (Var_21 & Var_23);
    succeeded = (Var_20 < Level_6);
    if (succeeded)
      succeeded = (Bad_10 == (MR_Integer) 0);
    if (succeeded)
    {
      MR_Integer P_11;
      MR_Integer Handler_12;
      MR_Integer Var_24;
      MR_Integer Var_26 = (MR_Integer) 16;
      MR_Integer Var_27;
      MR_Integer Var_29;
      MR_Integer Var_31;
      MR_Integer Var_32;
      MR_Integer Var_34;
      MR_Integer Var_35;
      MR_Integer Var_36;
      MR_Integer Var_37;
      MR_Integer Var_39;
      MR_Integer Var_40;
      MR_Integer Var_41;
      MR_Integer Var_43;
      MR_Integer Var_44;
      MR_Integer Var_45;
      MR_Integer Var_46;
      MR_Integer Var_47;
      MR_Integer Var_48;
      MR_Integer Var_49;
      MR_Integer Var_50;
      MR_Integer Var_51;
      MR_Integer Var_53;

      Var_24 = (MR_Integer) ((MR_Unsigned) Base_8 + (MR_Unsigned) Var_26);
{
#define MR_PROC_LABEL mercury_drive__interrupt_4_p_0

	MR_Integer I;
	MR_Integer V;
	MR_Word IO0;
	MR_Word IO;

	I = Var_24 ;
	IO0 = (MR_Word)(MR_Integer) 0 ;
		{
V = md_cells[(unsigned) I]; IO = IO0;

		;}
#undef MR_PROC_LABEL
	 P_11  = V;
}
      Var_27 = (MR_Integer) 4;
      mercury_drive__push_5_p_0(Cpu_5, Var_27, P_11);
      Var_29 = (MR_Integer) 2;
      mercury_drive__push_5_p_0(Cpu_5, Var_29, F_9);
      Var_35 = (MR_Integer) 24;
      Var_34 = (MR_Integer) ((MR_Unsigned) Var_35 + (MR_Unsigned) Level_6);
      Var_36 = (MR_Integer) 4;
      Var_31 = (MR_Integer) ((MR_Unsigned) Var_34 * (MR_Unsigned) Var_36);
      Var_32 = (MR_Integer) 4;
      succeeded = (Cpu_5 == (MR_Integer) 0);
      if (succeeded)
        mercury_drive__bus_read_5_p_0(Var_31, Var_32, &Handler_12);
      else
        mercury_drive__sub_read_5_p_0(Var_31, Var_32, &Handler_12);
      Var_39 = (MR_Integer) 16;
      Var_37 = (MR_Integer) ((MR_Unsigned) Base_8 + (MR_Unsigned) Var_39);
{
#define MR_PROC_LABEL mercury_drive__interrupt_4_p_0

	MR_Integer I;
	MR_Integer V;
	MR_Word IO0;
	MR_Word IO;

	I = Var_37 ;
	V = Handler_12 ;
	IO0 = (MR_Word)(MR_Integer) 0 ;
		{
md_cells[(unsigned) I] = (unsigned) V; IO = IO0;

		;}
#undef MR_PROC_LABEL
}
      Var_43 = (MR_Integer) 17;
      Var_40 = (MR_Integer) ((MR_Unsigned) Base_8 + (MR_Unsigned) Var_43);
      Var_46 = (MR_Integer) 63743;
      Var_45 = (F_9 & Var_46);
      Var_47 = (MR_Integer) 8192;
      Var_44 = (Var_45 | Var_47);
      Var_49 = (MR_Integer) 8;
      Var_48 = (Level_6 << Var_49);
      Var_41 = (Var_44 | Var_48);
{
#define MR_PROC_LABEL mercury_drive__interrupt_4_p_0

	MR_Integer I;
	MR_Integer V;
	MR_Word IO0;
	MR_Word IO;

	I = Var_40 ;
	V = Var_41 ;
	IO0 = (MR_Word)(MR_Integer) 0 ;
		{
md_cells[(unsigned) I] = (unsigned) V; IO = IO0;

		;}
#undef MR_PROC_LABEL
}
      Var_53 = (MR_Integer) 18;
      Var_50 = (MR_Integer) ((MR_Unsigned) Base_8 + (MR_Unsigned) Var_53);
      Var_51 = (MR_Integer) 0;
{
#define MR_PROC_LABEL mercury_drive__interrupt_4_p_0

	MR_Integer I;
	MR_Integer V;
	MR_Word IO0;
	MR_Word IO;

	I = Var_50 ;
	V = Var_51 ;
	IO0 = (MR_Word)(MR_Integer) 0 ;
		{
md_cells[(unsigned) I] = (unsigned) V; IO = IO0;

		;}
#undef MR_PROC_LABEL
}
    }
  }
}

static void MR_CALL 
mercury_drive__cpu_budget_4_p_0(
  MR_Integer Cpu_5,
  MR_Integer N_6)
{
  while (MR_TRUE)
  {
    MR_bool succeeded = (Cpu_5 == (MR_Integer) 0);
    MR_Integer Base_8;
    MR_Integer Var_14;

    // setup for model_det tailcalls optimized into a loop
    ;
    if (succeeded)
      Base_8 = (MR_Integer) 0;
    else
      Base_8 = (MR_Integer) 299008;
    Var_14 = (MR_Integer) 0;
    succeeded = (N_6 > Var_14);
    if (succeeded)
    {
      MR_Integer S_9;
      MR_Integer Var_15;
      MR_Integer Var_17 = (MR_Integer) 18;

      Var_15 = (MR_Integer) ((MR_Unsigned) Base_8 + (MR_Unsigned) Var_17);
{
#define MR_PROC_LABEL mercury_drive__cpu_budget_4_p_0

	MR_Integer I;
	MR_Integer V;
	MR_Word IO0;
	MR_Word IO;

	I = Var_15 ;
	IO0 = (MR_Word)(MR_Integer) 0 ;
		{
V = md_cells[(unsigned) I]; IO = IO0;

		;}
#undef MR_PROC_LABEL
	 S_9  = V;
}
      succeeded = (S_9 == (MR_Integer) 0);
      if (succeeded)
      {
        MR_Integer P_10;
        MR_Integer O_11;
        MR_Integer Var_18;
        MR_Integer Var_20 = (MR_Integer) 16;
        MR_Integer Var_21;
        MR_Integer Var_23;
        MR_Integer Var_26;
        MR_Integer Var_28;
        MR_Integer next_value_of_N_6;

        Var_18 = (MR_Integer) ((MR_Unsigned) Base_8 + (MR_Unsigned) Var_20);
{
#define MR_PROC_LABEL mercury_drive__cpu_budget_4_p_0

	MR_Integer I;
	MR_Integer V;
	MR_Word IO0;
	MR_Word IO;

	I = Var_18 ;
	IO0 = (MR_Word)(MR_Integer) 0 ;
		{
V = md_cells[(unsigned) I]; IO = IO0;

		;}
#undef MR_PROC_LABEL
	 P_10  = V;
}
        Var_23 = (MR_Integer) 50;
        Var_21 = (MR_Integer) ((MR_Unsigned) Base_8 + (MR_Unsigned) Var_23);
{
#define MR_PROC_LABEL mercury_drive__cpu_budget_4_p_0

	MR_Integer I;
	MR_Integer V;
	MR_Word IO0;
	MR_Word IO;

	I = Var_21 ;
	V = P_10 ;
	IO0 = (MR_Word)(MR_Integer) 0 ;
		{
md_cells[(unsigned) I] = (unsigned) V; IO = IO0;

		;}
#undef MR_PROC_LABEL
}
        mercury_drive__fetch_4_p_0(Cpu_5, &O_11);
        mercury_drive__cpu_4_p_0(Cpu_5, O_11);
        Var_28 = (MR_Integer) 1;
        Var_26 = (MR_Integer) ((MR_Unsigned) N_6 - (MR_Unsigned) Var_28);
        // direct tailcall eliminated
        ;
        next_value_of_N_6 = Var_26;
        N_6 = next_value_of_N_6;
        continue;
      }
    }
    break;
  }
}

static void MR_CALL 
mercury_drive__cpu_4_p_0(
  MR_Integer Cpu_5,
  MR_Integer O_6)
{
  {
    MR_bool succeeded;
    MR_Integer Base_8;
    MR_Integer G_9;
    MR_Integer R_10;
    MR_Integer M_11;
    MR_Integer N_12;
    MR_Integer Q_13;
    MR_Integer Var_43;
    MR_Integer Var_44;
    MR_Integer Var_45;
    MR_Integer Var_46;
    MR_Integer Var_47;
    MR_Integer Var_48;
    MR_Integer Var_49;
    MR_Integer Var_50;
    MR_Integer Var_51;
    MR_Integer Var_52;
    MR_Integer Var_53;
    MR_Integer Var_54;
    MR_Integer Var_55;

    Base_8 = mercury_drive__cpu_base_1_f_0(Cpu_5);
    Var_43 = (MR_Integer) 12;
    G_9 = (O_6 >> Var_43);
    Var_45 = (MR_Integer) 9;
    Var_44 = (O_6 >> Var_45);
    Var_46 = (MR_Integer) 7;
    R_10 = (Var_44 & Var_46);
    Var_48 = (MR_Integer) 3;
    Var_47 = (O_6 >> Var_48);
    Var_49 = (MR_Integer) 7;
    M_11 = (Var_47 & Var_49);
    Var_50 = (MR_Integer) 7;
    N_12 = (O_6 & Var_50);
    Var_52 = (MR_Integer) 6;
    Var_51 = (O_6 >> Var_52);
    Var_53 = (MR_Integer) 3;
    Q_13 = (Var_51 & Var_53);
    Var_54 = (MR_Integer) 1;
    succeeded = (G_9 >= Var_54);
    if (succeeded)
    {
      Var_55 = (MR_Integer) 3;
      succeeded = (G_9 <= Var_55);
    }
    if (succeeded)
    {
      MR_Integer S_14;
      MR_Integer V_16;
      MR_Integer DM_17;
      MR_Integer Var_57;
      MR_Integer Var_58;
      MR_Integer Var_59;
      MR_Integer Var_15;

      succeeded = (G_9 == (MR_Integer) 1);
      if (succeeded)
        S_14 = (MR_Integer) 1;
      else
      {
        succeeded = (G_9 == (MR_Integer) 2);
        if (succeeded)
          S_14 = (MR_Integer) 4;
        else
          S_14 = (MR_Integer) 2;
      }
      mercury_drive__operand_7_p_0(Cpu_5, O_6, S_14, &Var_15, &V_16);
      Var_58 = (MR_Integer) 6;
      Var_57 = (O_6 >> Var_58);
      Var_59 = (MR_Integer) 7;
      DM_17 = (Var_57 & Var_59);
      succeeded = (DM_17 == (MR_Integer) 1);
      if (succeeded)
      {
        MR_Integer Var_60;
        MR_Integer Var_61;
        MR_Integer Var_63;
        MR_Integer Var_64 = (MR_Integer) 8;

        Var_63 = (MR_Integer) ((MR_Unsigned) Base_8 + (MR_Unsigned) Var_64);
        Var_60 = (MR_Integer) ((MR_Unsigned) Var_63 + (MR_Unsigned) R_10);
        Var_61 = mercury_drive__signed_2_f_0(V_16, S_14);
        mercury_drive__wr_4_p_0(Var_60, Var_61);
      }
      else
      {
        MR_Integer E_18;

        mercury_drive__ea_7_p_0(Cpu_5, DM_17, R_10, S_14, &E_18);
        mercury_drive__dst_6_p_0(Cpu_5, E_18, S_14, V_16);
        mercury_drive__flags_5_p_0(Cpu_5, S_14, V_16);
      }
    }
    else
    {
      succeeded = (G_9 == (MR_Integer) 7);
      if (succeeded)
      {
        MR_Integer Var_68 = (MR_Integer) 1;
        MR_Integer Var_69;
        MR_Integer Var_71;
        MR_Integer V_339;

        V_339 = mercury_drive__signed_2_f_0(O_6, Var_68);
        Var_69 = (MR_Integer) ((MR_Unsigned) Base_8 + (MR_Unsigned) R_10);
        mercury_drive__wr_4_p_0(Var_69, V_339);
        Var_71 = (MR_Integer) 4;
        mercury_drive__flags_5_p_0(Cpu_5, Var_71, V_339);
      }
      else
      {
        succeeded = (G_9 == (MR_Integer) 6);
        if (succeeded)
        {
          MR_Integer P_19;
          MR_Integer K_20;
          MR_Integer Off_22;
          MR_Integer Var_73;
          MR_Integer Var_75 = (MR_Integer) 16;
          MR_Integer Var_76;
          MR_Integer Var_77;
          MR_Integer Var_78;
          MR_Integer Var_79;
          MR_Integer Var_80;

          Var_73 = (MR_Integer) ((MR_Unsigned) Base_8 + (MR_Unsigned) Var_75);
          mercury_drive__rd_4_p_0(Var_73, &P_19);
          Var_77 = (MR_Integer) 8;
          Var_76 = (O_6 >> Var_77);
          Var_78 = (MR_Integer) 15;
          K_20 = (Var_76 & Var_78);
          Var_80 = (MR_Integer) 255;
          Var_79 = (O_6 & Var_80);
          succeeded = (Var_79 == (MR_Integer) 0);
          if (succeeded)
          {
            MR_Integer D_21;
            MR_Integer Var_82;

            mercury_drive__fetch_4_p_0(Cpu_5, &D_21);
            Var_82 = (MR_Integer) 2;
            Off_22 = mercury_drive__signed_2_f_0(D_21, Var_82);
          }
          else
          {
            MR_Integer Var_83 = (MR_Integer) 1;

            Off_22 = mercury_drive__signed_2_f_0(O_6, Var_83);
          }
          succeeded = (K_20 == (MR_Integer) 1);
          if (succeeded)
          {
            MR_Integer Ret_23;
            MR_Integer Var_84;
            MR_Integer Var_86 = (MR_Integer) 16;
            MR_Integer Var_87;
            MR_Integer Var_89;
            MR_Integer Var_90;
            MR_Integer Var_92;
            MR_Integer Var_93;
            MR_Integer Var_94;

            Var_84 = (MR_Integer) ((MR_Unsigned) Base_8 + (MR_Unsigned) Var_86);
            mercury_drive__rd_4_p_0(Var_84, &Ret_23);
            Var_87 = (MR_Integer) 4;
            mercury_drive__push_5_p_0(Cpu_5, Var_87, Ret_23);
            Var_92 = (MR_Integer) 16;
            Var_89 = (MR_Integer) ((MR_Unsigned) Base_8 + (MR_Unsigned) Var_92);
            Var_93 = (MR_Integer) ((MR_Unsigned) P_19 + (MR_Unsigned) Off_22);
            Var_94 = (MR_Integer) 16777215;
            Var_90 = (Var_93 & Var_94);
            mercury_drive__wr_4_p_0(Var_89, Var_90);
          }
          else
          {
            MR_Integer T_24;

            mercury_drive__cond_5_p_0(Cpu_5, K_20, &T_24);
            succeeded = (T_24 == (MR_Integer) 1);
            if (succeeded)
            {
              MR_Integer Var_96;
              MR_Integer Var_97;
              MR_Integer Var_99 = (MR_Integer) 16;
              MR_Integer Var_100;
              MR_Integer Var_101;

              Var_96 = (MR_Integer) ((MR_Unsigned) Base_8 + (MR_Unsigned) Var_99);
              Var_100 = (MR_Integer) ((MR_Unsigned) P_19 + (MR_Unsigned) Off_22);
              Var_101 = (MR_Integer) 16777215;
              Var_97 = (Var_100 & Var_101);
              mercury_drive__wr_4_p_0(Var_96, Var_97);
            }
          }
        }
        else
        {
          succeeded = (G_9 == (MR_Integer) 5);
          if (succeeded)
          {
            succeeded = (Q_13 == (MR_Integer) 3);
            if (succeeded)
            {
              MR_Integer Var_102;
              MR_Integer Var_103 = (MR_Integer) 8;
              MR_Integer Var_104;
              MR_Integer K_353;
              MR_Integer T_355;

              Var_102 = (O_6 >> Var_103);
              Var_104 = (MR_Integer) 15;
              K_353 = (Var_102 & Var_104);
              mercury_drive__cond_5_p_0(Cpu_5, K_353, &T_355);
              succeeded = (M_11 == (MR_Integer) 1);
              if (succeeded)
              {
                MR_Integer Var_106;
                MR_Integer Var_108 = (MR_Integer) 16;
                MR_Integer P_343;
                MR_Integer D_344;

                Var_106 = (MR_Integer) ((MR_Unsigned) Base_8 + (MR_Unsigned) Var_108);
                mercury_drive__rd_4_p_0(Var_106, &P_343);
                mercury_drive__fetch_4_p_0(Cpu_5, &D_344);
                succeeded = (T_355 == (MR_Integer) 0);
                if (succeeded)
                {
                  MR_Integer New_25;
                  MR_Integer Var_110 = (MR_Integer) ((MR_Unsigned) Base_8 + (MR_Unsigned) N_12);
                  MR_Integer Var_112;
                  MR_Integer Var_113;
                  MR_Integer Var_114;
                  MR_Integer Var_115;
                  MR_Integer Var_116;
                  MR_Integer Var_118;
                  MR_Integer V_340;

                  mercury_drive__rd_4_p_0(Var_110, &V_340);
                  Var_113 = (MR_Integer) 1;
                  Var_112 = (MR_Integer) ((MR_Unsigned) V_340 - (MR_Unsigned) Var_113);
                  Var_114 = (MR_Integer) 65535;
                  New_25 = (Var_112 & Var_114);
                  Var_118 = (MR_Integer) 16777216;
                  Var_115 = (MR_Integer) ((MR_Unsigned) Var_118 + (MR_Unsigned) N_12);
                  Var_116 = (MR_Integer) 2;
                  mercury_drive__dst_6_p_0(Cpu_5, Var_115, Var_116, New_25);
                  succeeded = (New_25 != (MR_Integer) 65535);
                  if (succeeded)
                  {
                    MR_Integer Var_119;
                    MR_Integer Var_120;
                    MR_Integer Var_122 = (MR_Integer) 16;
                    MR_Integer Var_123;
                    MR_Integer Var_124;
                    MR_Integer Var_125;
                    MR_Integer Var_126;

                    Var_119 = (MR_Integer) ((MR_Unsigned) Base_8 + (MR_Unsigned) Var_122);
                    Var_125 = (MR_Integer) 2;
                    Var_124 = mercury_drive__signed_2_f_0(D_344, Var_125);
                    Var_123 = (MR_Integer) ((MR_Unsigned) P_343 + (MR_Unsigned) Var_124);
                    Var_126 = (MR_Integer) 16777215;
                    Var_120 = (Var_123 & Var_126);
                    mercury_drive__wr_4_p_0(Var_119, Var_120);
                  }
                }
              }
              else
              {
                MR_Integer Var_127 = (MR_Integer) 1;
                MR_Integer Var_129;
                MR_Integer Var_130;
                MR_Integer E_345;

                mercury_drive__ea_7_p_0(Cpu_5, M_11, N_12, Var_127, &E_345);
                Var_129 = (MR_Integer) 1;
                succeeded = (T_355 == (MR_Integer) 1);
                if (succeeded)
                  Var_130 = (MR_Integer) 255;
                else
                  Var_130 = (MR_Integer) 0;
                mercury_drive__dst_6_p_0(Cpu_5, E_345, Var_129, Var_130);
              }
            }
            else
            {
              MR_Integer B_26;
              MR_Integer A_27;
              MR_Integer Sub_28;
              MR_Integer Var_133;
              MR_Integer Var_134;
              MR_Integer Var_135;
              MR_Integer S_356;
              MR_Integer V_357;
              MR_Integer E_358;

              succeeded = (R_10 == (MR_Integer) 0);
              if (succeeded)
                B_26 = (MR_Integer) 8;
              else
                B_26 = R_10;
              succeeded = (M_11 == (MR_Integer) 1);
              if (succeeded)
                S_356 = (MR_Integer) 4;
              else
                S_356 = mercury_drive__siz_1_f_0(Q_13);
              mercury_drive__operand_7_p_0(Cpu_5, O_6, S_356, &E_358, &A_27);
              Var_134 = (MR_Integer) 8;
              Var_133 = (O_6 >> Var_134);
              Var_135 = (MR_Integer) 1;
              Sub_28 = (Var_133 & Var_135);
              succeeded = (Sub_28 == (MR_Integer) 1);
              if (succeeded)
                V_357 = (MR_Integer) ((MR_Unsigned) A_27 - (MR_Unsigned) B_26);
              else
                V_357 = (MR_Integer) ((MR_Unsigned) A_27 + (MR_Unsigned) B_26);
              mercury_drive__dst_6_p_0(Cpu_5, E_358, S_356, V_357);
              succeeded = (M_11 == (MR_Integer) 1);
              if (!(succeeded))
              {
                MR_Integer Var_137 = (MR_Integer) 1;

                mercury_drive__mathflags_9_p_0(Cpu_5, Sub_28, S_356, A_27, B_26, V_357, Var_137);
              }
            }
          }
          else
          {
            succeeded = (G_9 == (MR_Integer) 0);
            if (succeeded)
            {
              switch (O_6) {
                default:
                  succeeded = MR_FALSE;
                  break;
                case (MR_Integer) 60:
                  succeeded = MR_TRUE;
                  break;
                case (MR_Integer) 572:
                  succeeded = MR_TRUE;
                  break;
                case (MR_Integer) 2620:
                  succeeded = MR_TRUE;
                  break;
              }
              if (succeeded)
              {
                MR_Integer I_29;
                MR_Integer F_30;
                MR_Integer Var_140;
                MR_Integer Var_142;
                MR_Integer Var_143;
                MR_Integer Var_144;
                MR_Integer Var_146;
                MR_Integer Var_147;
                MR_Integer Var_148;
                MR_Integer Var_149;
                MR_Integer Var_150;
                MR_Integer V_366;

                mercury_drive__fetch_4_p_0(Cpu_5, &I_29);
                Var_142 = (MR_Integer) 17;
                Var_140 = (MR_Integer) ((MR_Unsigned) Base_8 + (MR_Unsigned) Var_142);
                mercury_drive__rd_4_p_0(Var_140, &F_30);
                succeeded = (O_6 == (MR_Integer) 60);
                if (succeeded)
                  V_366 = (F_30 | I_29);
                else
                {
                  succeeded = (O_6 == (MR_Integer) 572);
                  if (succeeded)
                    V_366 = (F_30 & I_29);
                  else
                    V_366 = (F_30 ^ I_29);
                }
                Var_146 = (MR_Integer) 17;
                Var_143 = (MR_Integer) ((MR_Unsigned) Base_8 + (MR_Unsigned) Var_146);
                Var_148 = (MR_Integer) 65504;
                Var_147 = (F_30 & Var_148);
                Var_150 = (MR_Integer) 31;
                Var_149 = (V_366 & Var_150);
                Var_144 = (Var_147 | Var_149);
                mercury_drive__wr_4_p_0(Var_143, Var_144);
              }
              else
              {
                succeeded = (O_6 == (MR_Integer) 2684);
                if (succeeded)
                {
                  MR_Integer Var_152;
                  MR_Integer Var_154;
                  MR_Integer Var_155;
                  MR_Integer Var_156;
                  MR_Integer Var_158;
                  MR_Integer I_367;
                  MR_Integer F_368;

                  mercury_drive__fetch_4_p_0(Cpu_5, &I_367);
                  Var_154 = (MR_Integer) 17;
                  Var_152 = (MR_Integer) ((MR_Unsigned) Base_8 + (MR_Unsigned) Var_154);
                  mercury_drive__rd_4_p_0(Var_152, &F_368);
                  Var_158 = (MR_Integer) 17;
                  Var_155 = (MR_Integer) ((MR_Unsigned) Base_8 + (MR_Unsigned) Var_158);
                  Var_156 = (F_368 ^ I_367);
                  mercury_drive__wr_4_p_0(Var_155, Var_156);
                }
                else
                {
                  succeeded = (O_6 == (MR_Integer) 124);
                  if (succeeded)
                  {
                    MR_Integer Var_160;
                    MR_Integer Var_162;
                    MR_Integer Var_163;
                    MR_Integer Var_164;
                    MR_Integer Var_166;
                    MR_Integer I_369;
                    MR_Integer F_370;

                    mercury_drive__fetch_4_p_0(Cpu_5, &I_369);
                    Var_162 = (MR_Integer) 17;
                    Var_160 = (MR_Integer) ((MR_Unsigned) Base_8 + (MR_Unsigned) Var_162);
                    mercury_drive__rd_4_p_0(Var_160, &F_370);
                    Var_166 = (MR_Integer) 17;
                    Var_163 = (MR_Integer) ((MR_Unsigned) Base_8 + (MR_Unsigned) Var_166);
                    Var_164 = (F_370 | I_369);
                    mercury_drive__wr_4_p_0(Var_163, Var_164);
                  }
                  else
                  {
                    succeeded = (O_6 == (MR_Integer) 636);
                    if (succeeded)
                    {
                      MR_Integer Var_168;
                      MR_Integer Var_170;
                      MR_Integer Var_171;
                      MR_Integer Var_172;
                      MR_Integer Var_174;
                      MR_Integer I_371;
                      MR_Integer F_372;

                      mercury_drive__fetch_4_p_0(Cpu_5, &I_371);
                      Var_170 = (MR_Integer) 17;
                      Var_168 = (MR_Integer) ((MR_Unsigned) Base_8 + (MR_Unsigned) Var_170);
                      mercury_drive__rd_4_p_0(Var_168, &F_372);
                      Var_174 = (MR_Integer) 17;
                      Var_171 = (MR_Integer) ((MR_Unsigned) Base_8 + (MR_Unsigned) Var_174);
                      Var_172 = (F_372 & I_371);
                      mercury_drive__wr_4_p_0(Var_171, Var_172);
                    }
                    else
                    {
                      {
                        MR_Integer Var_177;
                        MR_Integer Var_178 = (MR_Integer) 61696;

                        Var_177 = (O_6 & Var_178);
                        succeeded = (Var_177 == (MR_Integer) 256);
                      }
                      if (!(succeeded))
                      {
                        MR_Integer Var_175;
                        MR_Integer Var_176 = (MR_Integer) 65280;

                        Var_175 = (O_6 & Var_176);
                        succeeded = (Var_175 == (MR_Integer) 2048);
                      }
                      if (succeeded)
                      {
                        MR_Integer BN_31;
                        MR_Integer Bit_32;
                        MR_Integer Var_185;
                        MR_Integer Var_186;
                        MR_Integer Var_187;
                        MR_Integer Var_188;
                        MR_Integer Var_189;
                        MR_Integer Var_190;
                        MR_Integer Var_191;
                        MR_Integer Var_193;
                        MR_Integer Var_194;
                        MR_Integer Var_195;
                        MR_Integer Var_197;
                        MR_Integer Var_198;
                        MR_Integer Var_199;
                        MR_Integer Var_200;
                        MR_Integer S_373;
                        MR_Integer E_374;
                        MR_Integer A_375;
                        MR_Integer F_376;
                        MR_Integer Var_179;
                        MR_Integer Var_180 = (MR_Integer) 256;
                        MR_Integer Var_201;

                        Var_179 = (O_6 & Var_180);
                        succeeded = (Var_179 == (MR_Integer) 0);
                        if (succeeded)
                          mercury_drive__fetch_4_p_0(Cpu_5, &BN_31);
                        else
                        {
                          MR_Integer Var_182 = (MR_Integer) ((MR_Unsigned) Base_8 + (MR_Unsigned) R_10);

                          mercury_drive__rd_4_p_0(Var_182, &BN_31);
                        }
                        succeeded = (M_11 == (MR_Integer) 0);
                        if (succeeded)
                          S_373 = (MR_Integer) 4;
                        else
                          S_373 = (MR_Integer) 1;
                        mercury_drive__operand_7_p_0(Cpu_5, O_6, S_373, &E_374, &A_375);
                        Var_185 = (MR_Integer) 1;
                        Var_189 = (MR_Integer) 8;
                        Var_188 = (MR_Integer) ((MR_Unsigned) S_373 * (MR_Unsigned) Var_189);
                        Var_190 = (MR_Integer) 1;
                        Var_187 = (MR_Integer) ((MR_Unsigned) Var_188 - (MR_Unsigned) Var_190);
                        Var_186 = (BN_31 & Var_187);
                        Bit_32 = mercury__int__f_60_60_2_f_0(Var_185, Var_186);
                        Var_193 = (MR_Integer) 17;
                        Var_191 = (MR_Integer) ((MR_Unsigned) Base_8 + (MR_Unsigned) Var_193);
                        mercury_drive__rd_4_p_0(Var_191, &F_376);
                        Var_197 = (MR_Integer) 17;
                        Var_194 = (MR_Integer) ((MR_Unsigned) Base_8 + (MR_Unsigned) Var_197);
                        Var_199 = (MR_Integer) 65531;
                        Var_198 = (F_376 & Var_199);
                        Var_201 = (A_375 & Bit_32);
                        succeeded = (Var_201 == (MR_Integer) 0);
                        if (succeeded)
                          Var_200 = (MR_Integer) 4;
                        else
                          Var_200 = (MR_Integer) 0;
                        Var_195 = (Var_198 | Var_200);
                        mercury_drive__wr_4_p_0(Var_194, Var_195);
                        succeeded = (Q_13 == (MR_Integer) 1);
                        if (succeeded)
                        {
                          MR_Integer Var_202 = (A_375 ^ Bit_32);

                          mercury_drive__dst_6_p_0(Cpu_5, E_374, S_373, Var_202);
                        }
                        else
                        {
                          succeeded = (Q_13 == (MR_Integer) 2);
                          if (succeeded)
                          {
                            MR_Integer Var_204;
                            MR_Integer Var_206 = ~(Bit_32);

                            Var_204 = (A_375 & Var_206);
                            mercury_drive__dst_6_p_0(Cpu_5, E_374, S_373, Var_204);
                          }
                          else
                          {
                            succeeded = (Q_13 == (MR_Integer) 3);
                            if (succeeded)
                            {
                              MR_Integer Var_207 = (A_375 | Bit_32);

                              mercury_drive__dst_6_p_0(Cpu_5, E_374, S_373, Var_207);
                            }
                          }
                        }
                      }
                      else
                      {
                        MR_Integer Var_212;
                        MR_Integer Var_213;
                        MR_Integer Var_214;
                        MR_Integer S_387;
                        MR_Integer E_389;
                        MR_Integer K_390;
                        MR_Integer B_391;
                        MR_Integer A_392;

                        S_387 = mercury_drive__siz_1_f_0(Q_13);
                        succeeded = (S_387 == (MR_Integer) 4);
                        if (succeeded)
                          mercury_drive__fetchlong_4_p_0(Cpu_5, &B_391);
                        else
                          mercury_drive__fetch_4_p_0(Cpu_5, &B_391);
                        mercury_drive__operand_7_p_0(Cpu_5, O_6, S_387, &E_389, &A_392);
                        Var_213 = (MR_Integer) 8;
                        Var_212 = (O_6 >> Var_213);
                        Var_214 = (MR_Integer) 15;
                        K_390 = (Var_212 & Var_214);
                        succeeded = (K_390 == (MR_Integer) 0);
                        if (succeeded)
                        {
                          MR_Integer V_377 = (A_392 | B_391);

                          mercury_drive__dst_6_p_0(Cpu_5, E_389, S_387, V_377);
                          mercury_drive__flags_5_p_0(Cpu_5, S_387, V_377);
                        }
                        else
                        {
                          succeeded = (K_390 == (MR_Integer) 2);
                          if (succeeded)
                          {
                            MR_Integer V_378 = (A_392 & B_391);

                            mercury_drive__dst_6_p_0(Cpu_5, E_389, S_387, V_378);
                            mercury_drive__flags_5_p_0(Cpu_5, S_387, V_378);
                          }
                          else
                          {
                            succeeded = (K_390 == (MR_Integer) 10);
                            if (succeeded)
                            {
                              MR_Integer V_379 = (A_392 ^ B_391);

                              mercury_drive__dst_6_p_0(Cpu_5, E_389, S_387, V_379);
                              mercury_drive__flags_5_p_0(Cpu_5, S_387, V_379);
                            }
                            else
                            {
                              succeeded = (K_390 == (MR_Integer) 4);
                              if (succeeded)
                              {
                                MR_Integer Var_222;
                                MR_Integer Var_223;
                                MR_Integer V_380 = (MR_Integer) ((MR_Unsigned) A_392 - (MR_Unsigned) B_391);

                                mercury_drive__dst_6_p_0(Cpu_5, E_389, S_387, V_380);
                                Var_222 = (MR_Integer) 1;
                                Var_223 = (MR_Integer) 1;
                                mercury_drive__mathflags_9_p_0(Cpu_5, Var_222, S_387, A_392, B_391, V_380, Var_223);
                              }
                              else
                              {
                                succeeded = (K_390 == (MR_Integer) 6);
                                if (succeeded)
                                {
                                  MR_Integer Var_226;
                                  MR_Integer Var_227;
                                  MR_Integer V_381 = (MR_Integer) ((MR_Unsigned) A_392 + (MR_Unsigned) B_391);

                                  mercury_drive__dst_6_p_0(Cpu_5, E_389, S_387, V_381);
                                  Var_226 = (MR_Integer) 0;
                                  Var_227 = (MR_Integer) 1;
                                  mercury_drive__mathflags_9_p_0(Cpu_5, Var_226, S_387, A_392, B_391, V_381, Var_227);
                                }
                                else
                                {
                                  succeeded = (K_390 == (MR_Integer) 12);
                                  if (succeeded)
                                  {
                                    MR_Integer Var_229 = (MR_Integer) 1;
                                    MR_Integer Var_230 = (MR_Integer) ((MR_Unsigned) A_392 - (MR_Unsigned) B_391);
                                    MR_Integer Var_231 = (MR_Integer) 0;

                                    mercury_drive__mathflags_9_p_0(Cpu_5, Var_229, S_387, A_392, B_391, Var_230, Var_231);
                                  }
                                  else
                                    mercury_drive__fault_4_p_0(Cpu_5, O_6);
                                }
                              }
                            }
                          }
                        }
                      }
                    }
                  }
                }
              }
            }
            else
            {
              succeeded = (G_9 == (MR_Integer) 4);
              if (succeeded)
                mercury_drive__misc_8_p_0(Cpu_5, O_6, M_11, N_12, R_10, Q_13);
              else
              {
                MR_Integer Var_235;
                MR_Integer Var_236 = (MR_Integer) 61944;

                Var_235 = (O_6 & Var_236);
                succeeded = (Var_235 == (MR_Integer) 49472);
                if (succeeded)
                {
                  MR_Integer Var_237 = (MR_Integer) ((MR_Unsigned) Base_8 + (MR_Unsigned) R_10);
                  MR_Integer Var_238 = (MR_Integer) ((MR_Unsigned) Base_8 + (MR_Unsigned) N_12);

                  mercury_drive__exchange_4_p_0(Var_237, Var_238);
                }
                else
                {
                  MR_Integer Var_240;
                  MR_Integer Var_241 = (MR_Integer) 61944;

                  Var_240 = (O_6 & Var_241);
                  succeeded = (Var_240 == (MR_Integer) 49480);
                  if (succeeded)
                  {
                    MR_Integer Var_242;
                    MR_Integer Var_243;
                    MR_Integer Var_245;
                    MR_Integer Var_246 = (MR_Integer) 8;
                    MR_Integer Var_247;
                    MR_Integer Var_248;

                    Var_245 = (MR_Integer) ((MR_Unsigned) Base_8 + (MR_Unsigned) Var_246);
                    Var_242 = (MR_Integer) ((MR_Unsigned) Var_245 + (MR_Unsigned) R_10);
                    Var_248 = (MR_Integer) 8;
                    Var_247 = (MR_Integer) ((MR_Unsigned) Base_8 + (MR_Unsigned) Var_248);
                    Var_243 = (MR_Integer) ((MR_Unsigned) Var_247 + (MR_Unsigned) N_12);
                    mercury_drive__exchange_4_p_0(Var_242, Var_243);
                  }
                  else
                  {
                    MR_Integer Var_249;
                    MR_Integer Var_250 = (MR_Integer) 61944;

                    Var_249 = (O_6 & Var_250);
                    succeeded = (Var_249 == (MR_Integer) 49544);
                    if (succeeded)
                    {
                      MR_Integer Var_251 = (MR_Integer) ((MR_Unsigned) Base_8 + (MR_Unsigned) R_10);
                      MR_Integer Var_252;
                      MR_Integer Var_254;
                      MR_Integer Var_255 = (MR_Integer) 8;

                      Var_254 = (MR_Integer) ((MR_Unsigned) Base_8 + (MR_Unsigned) Var_255);
                      Var_252 = (MR_Integer) ((MR_Unsigned) Var_254 + (MR_Unsigned) N_12);
                      mercury_drive__exchange_4_p_0(Var_251, Var_252);
                    }
                    else
                    {
                      succeeded = (G_9 == (MR_Integer) 14);
                      if (succeeded)
                        mercury_drive__shifts_7_p_0(Cpu_5, O_6, R_10, N_12, Q_13);
                      else
                      {
                        if ((((MR_Unsigned) ((MR_Integer) ((MR_Unsigned) G_9 - (MR_Unsigned) 8))) <= ((MR_Unsigned) 5)))
                          if (((MR_Unsigned) 59U & (((MR_Integer) 1 << ((MR_Integer) ((MR_Unsigned) G_9 - (MR_Unsigned) 8))))))
                            succeeded = MR_TRUE;
                          else
                            succeeded = MR_FALSE;
                        else
                          succeeded = MR_FALSE;
                        if (succeeded)
                        {
                          MR_Integer Op_33;
                          MR_Integer Var_257;
                          MR_Integer Var_258 = (MR_Integer) 6;
                          MR_Integer Var_259;

                          Var_257 = (O_6 >> Var_258);
                          Var_259 = (MR_Integer) 7;
                          Op_33 = (Var_257 & Var_259);
                          succeeded = (Q_13 == (MR_Integer) 3);
                          if (succeeded)
                          {
                            switch (G_9) {
                              default:
                                succeeded = MR_FALSE;
                                break;
                              case (MR_Integer) 8:
                                succeeded = MR_TRUE;
                                break;
                              case (MR_Integer) 12:
                                succeeded = MR_TRUE;
                                break;
                            }
                            if (succeeded)
                            {
                              MR_Integer Var_260 = (MR_Integer) 2;
                              MR_Integer Var_262;
                              MR_Integer B_442;
                              MR_Integer A_443;
                              MR_Integer Var_34;

                              mercury_drive__operand_7_p_0(Cpu_5, O_6, Var_260, &Var_34, &B_442);
                              Var_262 = (MR_Integer) ((MR_Unsigned) Base_8 + (MR_Unsigned) R_10);
                              mercury_drive__rd_4_p_0(Var_262, &A_443);
                              succeeded = (G_9 == (MR_Integer) 12);
                              if (succeeded)
                              {
                                MR_Integer Var_270;
                                MR_Integer Var_272;
                                MR_Integer V_430;

                                succeeded = (Op_33 == (MR_Integer) 7);
                                if (succeeded)
                                {
                                  MR_Integer Var_264;
                                  MR_Integer Var_265 = (MR_Integer) 2;
                                  MR_Integer Var_266;
                                  MR_Integer Var_267;

                                  Var_264 = mercury_drive__signed_2_f_0(A_443, Var_265);
                                  Var_267 = (MR_Integer) 2;
                                  Var_266 = mercury_drive__signed_2_f_0(B_442, Var_267);
                                  V_430 = (MR_Integer) ((MR_Unsigned) Var_264 * (MR_Unsigned) Var_266);
                                }
                                else
                                {
                                  MR_Integer Var_268;
                                  MR_Integer Var_269 = (MR_Integer) 65535;

                                  Var_268 = (A_443 & Var_269);
                                  V_430 = (MR_Integer) ((MR_Unsigned) Var_268 * (MR_Unsigned) B_442);
                                }
                                Var_270 = (MR_Integer) ((MR_Unsigned) Base_8 + (MR_Unsigned) R_10);
                                mercury_drive__wr_4_p_0(Var_270, V_430);
                                Var_272 = (MR_Integer) 4;
                                mercury_drive__flags_5_p_0(Cpu_5, Var_272, V_430);
                              }
                              else
                              {
                                succeeded = (B_442 == (MR_Integer) 0);
                                if (succeeded)
                                  mercury_drive__fault_4_p_0(Cpu_5, O_6);
                                else
                                {
                                  MR_Integer Rem_35;
                                  MR_Integer D_433;

                                  succeeded = (Op_33 == (MR_Integer) 7);
                                  if (succeeded)
                                  {
                                    MR_Integer Var_275;
                                    MR_Integer Var_276 = (MR_Integer) 4;
                                    MR_Integer Var_277;
                                    MR_Integer Var_278;
                                    MR_Integer Var_279;
                                    MR_Integer Var_280;
                                    MR_Integer Var_281;
                                    MR_Integer Var_282;

                                    Var_275 = mercury_drive__signed_2_f_0(A_443, Var_276);
                                    Var_278 = (MR_Integer) 2;
                                    Var_277 = mercury_drive__signed_2_f_0(B_442, Var_278);
                                    D_433 = mercury__int__f_47_47_2_f_0(Var_275, Var_277);
                                    Var_280 = (MR_Integer) 4;
                                    Var_279 = mercury_drive__signed_2_f_0(A_443, Var_280);
                                    Var_282 = (MR_Integer) 2;
                                    Var_281 = mercury_drive__signed_2_f_0(B_442, Var_282);
                                    Rem_35 = mercury__int__rem_2_f_0(Var_279, Var_281);
                                  }
                                  else
                                  {
                                    D_433 = mercury__int__f_47_47_2_f_0(A_443, B_442);
                                    Rem_35 = mercury__int__rem_2_f_0(A_443, B_442);
                                  }
                                  switch (Op_33) {
                                    default:
                                      succeeded = MR_FALSE;
                                      break;
                                    case (MR_Integer) 3:
                                      {
                                        MR_Integer Var_283 = (MR_Integer) 65535;

                                        succeeded = (D_433 > Var_283);
                                      }
                                      break;
                                    case (MR_Integer) 7:
                                      {
                                        {
                                          MR_Integer Var_285 = (MR_Integer) -32768;

                                          succeeded = (D_433 < Var_285);
                                        }
                                        if (!(succeeded))
                                        {
                                          MR_Integer Var_284 = (MR_Integer) 32767;

                                          succeeded = (D_433 > Var_284);
                                        }
                                      }
                                      break;
                                  }
                                  if (succeeded)
                                  {
                                    MR_Integer Var_286;
                                    MR_Integer Var_288 = (MR_Integer) 17;
                                    MR_Integer Var_289;
                                    MR_Integer Var_290;
                                    MR_Integer Var_292;
                                    MR_Integer Var_293;
                                    MR_Integer Var_294;
                                    MR_Integer Var_295;
                                    MR_Integer F_431;

                                    Var_286 = (MR_Integer) ((MR_Unsigned) Base_8 + (MR_Unsigned) Var_288);
                                    mercury_drive__rd_4_p_0(Var_286, &F_431);
                                    Var_292 = (MR_Integer) 17;
                                    Var_289 = (MR_Integer) ((MR_Unsigned) Base_8 + (MR_Unsigned) Var_292);
                                    Var_294 = (MR_Integer) 65520;
                                    Var_293 = (F_431 & Var_294);
                                    Var_295 = (MR_Integer) 2;
                                    Var_290 = (Var_293 | Var_295);
                                    mercury_drive__wr_4_p_0(Var_289, Var_290);
                                  }
                                  else
                                  {
                                    MR_Integer Var_296 = (MR_Integer) ((MR_Unsigned) Base_8 + (MR_Unsigned) R_10);
                                    MR_Integer Var_297;
                                    MR_Integer Var_299;
                                    MR_Integer Var_300 = (MR_Integer) 16;
                                    MR_Integer Var_301;
                                    MR_Integer Var_302;
                                    MR_Integer Var_303;

                                    Var_299 = (Rem_35 << Var_300);
                                    Var_302 = (MR_Integer) 65535;
                                    Var_301 = (D_433 & Var_302);
                                    Var_297 = (Var_299 | Var_301);
                                    mercury_drive__wr_4_p_0(Var_296, Var_297);
                                    Var_303 = (MR_Integer) 2;
                                    mercury_drive__flags_5_p_0(Cpu_5, Var_303, D_433);
                                  }
                                }
                              }
                            }
                            else
                            {
                              MR_Integer B0_37;
                              MR_Integer Var_306;
                              MR_Integer Var_308;
                              MR_Integer Var_309;
                              MR_Integer S_445;
                              MR_Integer B_446;
                              MR_Integer A_447;
                              MR_Integer Var_36;

                              succeeded = (Op_33 == (MR_Integer) 3);
                              if (succeeded)
                                S_445 = (MR_Integer) 2;
                              else
                                S_445 = (MR_Integer) 4;
                              mercury_drive__operand_7_p_0(Cpu_5, O_6, S_445, &Var_36, &B0_37);
                              B_446 = mercury_drive__signed_2_f_0(B0_37, S_445);
                              Var_309 = (MR_Integer) 8;
                              Var_308 = (MR_Integer) ((MR_Unsigned) Base_8 + (MR_Unsigned) Var_309);
                              Var_306 = (MR_Integer) ((MR_Unsigned) Var_308 + (MR_Unsigned) R_10);
                              mercury_drive__rd_4_p_0(Var_306, &A_447);
                              succeeded = (G_9 == (MR_Integer) 11);
                              if (succeeded)
                              {
                                MR_Integer Var_310 = (MR_Integer) 1;
                                MR_Integer Var_311 = (MR_Integer) 4;
                                MR_Integer Var_312 = (MR_Integer) ((MR_Unsigned) A_447 - (MR_Unsigned) B_446);
                                MR_Integer Var_313 = (MR_Integer) 0;

                                mercury_drive__mathflags_9_p_0(Cpu_5, Var_310, Var_311, A_447, B_446, Var_312, Var_313);
                              }
                              else
                              {
                                MR_Integer Var_315;
                                MR_Integer Var_316;
                                MR_Integer Var_318;
                                MR_Integer Var_319 = (MR_Integer) 8;

                                Var_318 = (MR_Integer) ((MR_Unsigned) Base_8 + (MR_Unsigned) Var_319);
                                Var_315 = (MR_Integer) ((MR_Unsigned) Var_318 + (MR_Unsigned) R_10);
                                succeeded = (G_9 == (MR_Integer) 9);
                                if (succeeded)
                                  Var_316 = (MR_Integer) ((MR_Unsigned) A_447 - (MR_Unsigned) B_446);
                                else
                                  Var_316 = (MR_Integer) ((MR_Unsigned) A_447 + (MR_Unsigned) B_446);
                                mercury_drive__wr_4_p_0(Var_315, Var_316);
                              }
                            }
                          }
                          else
                          {
                            MR_Integer EA_38;
                            MR_Integer DR_39;
                            MR_Integer Dest_40;
                            MR_Integer Var_321;
                            MR_Integer S_467;
                            MR_Integer E_469;
                            MR_Integer D_470;
                            MR_Integer B_471;
                            MR_Integer A_472;
                            MR_Integer Var_323;

                            S_467 = mercury_drive__siz_1_f_0(Q_13);
                            mercury_drive__operand_7_p_0(Cpu_5, O_6, S_467, &E_469, &EA_38);
                            Var_321 = (MR_Integer) 16777216;
                            DR_39 = (MR_Integer) ((MR_Unsigned) Var_321 + (MR_Unsigned) R_10);
                            mercury_drive__src_6_p_0(Cpu_5, DR_39, S_467, &D_470);
                            Var_323 = (MR_Integer) 4;
                            succeeded = (Op_33 < Var_323);
                            if (succeeded)
                            {
                              A_472 = D_470;
                              B_471 = EA_38;
                              Dest_40 = DR_39;
                            }
                            else
                            {
                              A_472 = EA_38;
                              B_471 = D_470;
                              Dest_40 = E_469;
                            }
                            succeeded = (G_9 == (MR_Integer) 8);
                            if (succeeded)
                            {
                              MR_Integer V_454 = (A_472 | B_471);

                              mercury_drive__dst_6_p_0(Cpu_5, Dest_40, S_467, V_454);
                              mercury_drive__flags_5_p_0(Cpu_5, S_467, V_454);
                            }
                            else
                            {
                              succeeded = (G_9 == (MR_Integer) 12);
                              if (succeeded)
                              {
                                MR_Integer V_455 = (A_472 & B_471);

                                mercury_drive__dst_6_p_0(Cpu_5, Dest_40, S_467, V_455);
                                mercury_drive__flags_5_p_0(Cpu_5, S_467, V_455);
                              }
                              else
                              {
                                MR_Integer Var_328;

                                succeeded = (G_9 == (MR_Integer) 11);
                                if (succeeded)
                                {
                                  Var_328 = (MR_Integer) 4;
                                  succeeded = (Op_33 >= Var_328);
                                }
                                if (succeeded)
                                {
                                  MR_Integer V_456 = (A_472 ^ B_471);

                                  mercury_drive__dst_6_p_0(Cpu_5, Dest_40, S_467, V_456);
                                  mercury_drive__flags_5_p_0(Cpu_5, S_467, V_456);
                                }
                                else
                                {
                                  succeeded = (G_9 == (MR_Integer) 11);
                                  if (succeeded)
                                  {
                                    MR_Integer Var_331 = (MR_Integer) 1;
                                    MR_Integer Var_332 = (MR_Integer) ((MR_Unsigned) A_472 - (MR_Unsigned) B_471);
                                    MR_Integer Var_333 = (MR_Integer) 0;

                                    mercury_drive__mathflags_9_p_0(Cpu_5, Var_331, S_467, A_472, B_471, Var_332, Var_333);
                                  }
                                  else
                                  {
                                    MR_Integer Var_336;
                                    MR_Integer V_457;
                                    MR_Integer Sub_458;

                                    succeeded = (G_9 == (MR_Integer) 9);
                                    if (succeeded)
                                      Sub_458 = (MR_Integer) 1;
                                    else
                                      Sub_458 = (MR_Integer) 0;
                                    succeeded = (Sub_458 == (MR_Integer) 1);
                                    if (succeeded)
                                      V_457 = (MR_Integer) ((MR_Unsigned) A_472 - (MR_Unsigned) B_471);
                                    else
                                      V_457 = (MR_Integer) ((MR_Unsigned) A_472 + (MR_Unsigned) B_471);
                                    mercury_drive__dst_6_p_0(Cpu_5, Dest_40, S_467, V_457);
                                    Var_336 = (MR_Integer) 1;
                                    mercury_drive__mathflags_9_p_0(Cpu_5, Sub_458, S_467, A_472, B_471, V_457, Var_336);
                                  }
                                }
                              }
                            }
                          }
                        }
                        else
                          mercury_drive__fault_4_p_0(Cpu_5, O_6);
                      }
                    }
                  }
                }
              }
            }
          }
        }
      }
    }
  }
}

static void MR_CALL 
mercury_drive__exchange_4_p_0(
  MR_Integer A_5,
  MR_Integer B_6)
{
  {
    MR_Integer X_8;
    MR_Integer Y_9;

{
#define MR_PROC_LABEL mercury_drive__exchange_4_p_0

	MR_Integer I;
	MR_Integer V;
	MR_Word IO0;
	MR_Word IO;

	I = A_5 ;
	IO0 = (MR_Word)(MR_Integer) 0 ;
		{
V = md_cells[(unsigned) I]; IO = IO0;

		;}
#undef MR_PROC_LABEL
	 X_8  = V;
}
{
#define MR_PROC_LABEL mercury_drive__exchange_4_p_0

	MR_Integer I;
	MR_Integer V;
	MR_Word IO0;
	MR_Word IO;

	I = B_6 ;
	IO0 = (MR_Word)(MR_Integer) 0 ;
		{
V = md_cells[(unsigned) I]; IO = IO0;

		;}
#undef MR_PROC_LABEL
	 Y_9  = V;
}
{
#define MR_PROC_LABEL mercury_drive__exchange_4_p_0

	MR_Integer I;
	MR_Integer V;
	MR_Word IO0;
	MR_Word IO;

	I = B_6 ;
	V = X_8 ;
	IO0 = (MR_Word)(MR_Integer) 0 ;
		{
md_cells[(unsigned) I] = (unsigned) V; IO = IO0;

		;}
#undef MR_PROC_LABEL
}
{
#define MR_PROC_LABEL mercury_drive__exchange_4_p_0

	MR_Integer I;
	MR_Integer V;
	MR_Word IO0;
	MR_Word IO;

	I = A_5 ;
	V = Y_9 ;
	IO0 = (MR_Word)(MR_Integer) 0 ;
		{
md_cells[(unsigned) I] = (unsigned) V; IO = IO0;

		;}
#undef MR_PROC_LABEL
}
  }
}

static void MR_CALL 
mercury_drive__shifts_7_p_0(
  MR_Integer Cpu_8,
  MR_Integer O_9,
  MR_Integer R_10,
  MR_Integer N_11,
  MR_Integer Q_12)
{
  {
    MR_bool succeeded = (Cpu_8 == (MR_Integer) 0);
    MR_Integer Base_14;
    MR_Integer E_15;
    MR_Integer A_16;
    MR_Integer S_17;
    MR_Integer K_18;
    MR_Integer Count_19;
    MR_Integer F_21;
    MR_Integer Dir_22;
    MR_Integer V_23;
    MR_Integer C_24;
    MR_Integer X_25;
    MR_Integer OV_26;
    MR_Integer XF_27;
    MR_Integer CF_28;
    MR_Integer Var_46;
    MR_Integer Var_48;
    MR_Integer Var_49;
    MR_Integer Var_50;
    MR_Integer Var_51;
    MR_Integer Var_52;
    MR_Integer Var_53;
    MR_Integer Var_54;
    MR_Integer Var_55;
    MR_Integer Var_56;
    MR_Integer Var_57;
    MR_Integer Var_64;
    MR_Integer Var_65;
    MR_Integer Var_67;
    MR_Integer Var_68;
    MR_Integer Var_69;
    MR_Integer Var_70;
    MR_Integer Var_71;
    MR_Integer Var_72;
    MR_Integer Var_73;
    MR_Integer Var_74;
    MR_Integer Var_75;

    if (succeeded)
      Base_14 = (MR_Integer) 0;
    else
      Base_14 = (MR_Integer) 299008;
    succeeded = (Q_12 == (MR_Integer) 3);
    if (succeeded)
    {
      MR_Integer Var_31 = (MR_Integer) 2;
      MR_Integer Var_33;
      MR_Integer Var_34;
      MR_Integer Var_35;

      mercury_drive__operand_7_p_0(Cpu_8, O_9, Var_31, &E_15, &A_16);
      S_17 = (MR_Integer) 2;
      Var_34 = (MR_Integer) 9;
      Var_33 = (O_9 >> Var_34);
      Var_35 = (MR_Integer) 3;
      K_18 = (Var_33 & Var_35);
      Count_19 = (MR_Integer) 1;
    }
    else
    {
      MR_Integer Var_36;
      MR_Integer Var_38;
      MR_Integer Var_39;
      MR_Integer Var_40;
      MR_Integer Var_41;
      MR_Integer Var_42;

      S_17 = mercury_drive__siz_1_f_0(Q_12);
      Var_36 = (MR_Integer) 16777216;
      E_15 = (MR_Integer) ((MR_Unsigned) Var_36 + (MR_Unsigned) N_11);
      mercury_drive__src_6_p_0(Cpu_8, E_15, S_17, &A_16);
      Var_39 = (MR_Integer) 3;
      Var_38 = (O_9 >> Var_39);
      Var_40 = (MR_Integer) 3;
      K_18 = (Var_38 & Var_40);
      Var_42 = (MR_Integer) 32;
      Var_41 = (O_9 & Var_42);
      succeeded = (Var_41 == (MR_Integer) 0);
      if (succeeded)
      {
        succeeded = (R_10 == (MR_Integer) 0);
        if (succeeded)
          Count_19 = (MR_Integer) 8;
        else
          Count_19 = R_10;
      }
      else
      {
        MR_Integer C0_20;
        MR_Integer Var_43 = (MR_Integer) ((MR_Unsigned) Base_14 + (MR_Unsigned) R_10);
        MR_Integer Var_45;

{
#define MR_PROC_LABEL mercury_drive__shifts_7_p_0

	MR_Integer I;
	MR_Integer V;
	MR_Word IO0;
	MR_Word IO;

	I = Var_43 ;
	IO0 = (MR_Word)(MR_Integer) 0 ;
		{
V = md_cells[(unsigned) I]; IO = IO0;

		;}
#undef MR_PROC_LABEL
	 C0_20  = V;
}
        Var_45 = (MR_Integer) 63;
        Count_19 = (C0_20 & Var_45);
      }
    }
    Var_48 = (MR_Integer) 17;
    Var_46 = (MR_Integer) ((MR_Unsigned) Base_14 + (MR_Unsigned) Var_48);
{
#define MR_PROC_LABEL mercury_drive__shifts_7_p_0

	MR_Integer I;
	MR_Integer V;
	MR_Word IO0;
	MR_Word IO;

	I = Var_46 ;
	IO0 = (MR_Word)(MR_Integer) 0 ;
		{
V = md_cells[(unsigned) I]; IO = IO0;

		;}
#undef MR_PROC_LABEL
	 F_21  = V;
}
    Var_50 = (MR_Integer) 8;
    Var_49 = (O_9 >> Var_50);
    Var_51 = (MR_Integer) 1;
    Dir_22 = (Var_49 & Var_51);
    Var_56 = (MR_Integer) 4;
    Var_55 = (F_21 >> Var_56);
    Var_57 = (MR_Integer) 1;
    Var_52 = (Var_55 & Var_57);
    Var_53 = (MR_Integer) 0;
    Var_54 = (MR_Integer) 0;
    mercury_drive__shift_n_12_p_0(Count_19, Dir_22, K_18, S_17, A_16, Var_52, Var_53, Var_54, &V_23, &C_24, &X_25, &OV_26);
    mercury_drive__dst_6_p_0(Cpu_8, E_15, S_17, V_23);
    succeeded = (K_18 == (MR_Integer) 3);
    if (!(succeeded))
      succeeded = (Count_19 == (MR_Integer) 0);
    if (succeeded)
    {
      MR_Integer Var_59 = (MR_Integer) 16;

      XF_27 = (F_21 & Var_59);
    }
    else
    {
      MR_Integer Var_60 = (MR_Integer) 4;

      XF_27 = (X_25 << Var_60);
    }
    succeeded = (Count_19 == (MR_Integer) 0);
    if (succeeded)
      succeeded = (K_18 == (MR_Integer) 2);
    if (succeeded)
    {
      MR_Integer Var_61;
      MR_Integer Var_62 = (MR_Integer) 4;
      MR_Integer Var_63;

      Var_61 = (F_21 >> Var_62);
      Var_63 = (MR_Integer) 1;
      CF_28 = (Var_61 & Var_63);
    }
    else
      CF_28 = C_24;
    Var_67 = (MR_Integer) 17;
    Var_64 = (MR_Integer) ((MR_Unsigned) Base_14 + (MR_Unsigned) Var_67);
    Var_72 = (MR_Integer) 65504;
    Var_71 = (F_21 & Var_72);
    Var_70 = (Var_71 | XF_27);
    Var_73 = mercury_drive__nz_2_f_0(S_17, V_23);
    Var_69 = (Var_70 | Var_73);
    Var_75 = (MR_Integer) 1;
    Var_74 = (OV_26 << Var_75);
    Var_68 = (Var_69 | Var_74);
    Var_65 = (Var_68 | CF_28);
{
#define MR_PROC_LABEL mercury_drive__shifts_7_p_0

	MR_Integer I;
	MR_Integer V;
	MR_Word IO0;
	MR_Word IO;

	I = Var_64 ;
	V = Var_65 ;
	IO0 = (MR_Word)(MR_Integer) 0 ;
		{
md_cells[(unsigned) I] = (unsigned) V; IO = IO0;

		;}
#undef MR_PROC_LABEL
}
  }
}

static void MR_CALL 
mercury_drive__shift_n_12_p_0(
  MR_Integer N_13,
  MR_Integer Dir_14,
  MR_Integer K_15,
  MR_Integer S_16,
  MR_Integer A_17,
  MR_Integer X_18,
  MR_Integer C0_19,
  MR_Integer O0_20,
  MR_Integer * V_21,
  MR_Integer * C_22,
  MR_Integer * XF_23,
  MR_Integer * OV_24)
{
  while (MR_TRUE)
  {
    MR_bool succeeded = (N_13 == (MR_Integer) 0);

    // setup for model_det tailcalls optimized into a loop
    ;
    if (succeeded)
    {
      *V_21 = A_17;
      *C_22 = C0_19;
      *XF_23 = X_18;
      *OV_24 = O0_20;
    }
    else
    {
      MR_Integer Carry_25;
      MR_Integer B_27;
      MR_Integer O1_28;
      MR_Integer Var_56;
      MR_Integer Var_58;
      MR_Integer Var_53;
      MR_Integer Var_54;
      MR_Integer Var_55;
      MR_Integer next_value_of_N_13;
      MR_Integer next_value_of_A_17;
      MR_Integer next_value_of_X_18;
      MR_Integer next_value_of_C0_19;
      MR_Integer next_value_of_O0_20;

      succeeded = (Dir_14 == (MR_Integer) 1);
      if (succeeded)
      {
        MR_Integer Ins_26;
        MR_Integer Var_29;
        MR_Integer Var_30;
        MR_Integer Var_31;
        MR_Integer Var_32 = (MR_Integer) 8;
        MR_Integer Var_33;
        MR_Integer Var_34;
        MR_Integer Var_35;
        MR_Integer Var_36;
        MR_Integer Var_37;
        MR_Integer Var_38;

        Var_31 = (MR_Integer) ((MR_Unsigned) S_16 * (MR_Unsigned) Var_32);
        Var_33 = (MR_Integer) 1;
        Var_30 = (MR_Integer) ((MR_Unsigned) Var_31 - (MR_Unsigned) Var_33);
        Var_29 = mercury__int__f_62_62_2_f_0(A_17, Var_30);
        Var_34 = (MR_Integer) 1;
        Carry_25 = (Var_29 & Var_34);
        succeeded = (K_15 == (MR_Integer) 2);
        if (succeeded)
          Ins_26 = X_18;
        else
        {
          succeeded = (K_15 == (MR_Integer) 3);
          if (succeeded)
            Ins_26 = Carry_25;
          else
            Ins_26 = (MR_Integer) 0;
        }
        Var_37 = (MR_Integer) 1;
        Var_36 = (A_17 << Var_37);
        Var_35 = (Var_36 | Ins_26);
        Var_38 = mercury_drive__mask_1_f_0(S_16);
        B_27 = (Var_35 & Var_38);
      }
      else
      {
        MR_Integer Var_39 = (MR_Integer) 1;
        MR_Integer Var_46;
        MR_Integer Var_47;
        MR_Integer Var_48;
        MR_Integer Var_49;
        MR_Integer Var_50;
        MR_Integer Var_51;
        MR_Integer Var_52;
        MR_Integer Ins_59;

        Carry_25 = (A_17 & Var_39);
        succeeded = (K_15 == (MR_Integer) 2);
        if (succeeded)
          Ins_59 = X_18;
        else
        {
          succeeded = (K_15 == (MR_Integer) 3);
          if (succeeded)
            Ins_59 = Carry_25;
          else
          {
            succeeded = (K_15 == (MR_Integer) 0);
            if (succeeded)
            {
              MR_Integer Var_40;
              MR_Integer Var_41;
              MR_Integer Var_42;
              MR_Integer Var_43 = (MR_Integer) 8;
              MR_Integer Var_44;
              MR_Integer Var_45;

              Var_42 = (MR_Integer) ((MR_Unsigned) S_16 * (MR_Unsigned) Var_43);
              Var_44 = (MR_Integer) 1;
              Var_41 = (MR_Integer) ((MR_Unsigned) Var_42 - (MR_Unsigned) Var_44);
              Var_40 = mercury__int__f_62_62_2_f_0(A_17, Var_41);
              Var_45 = (MR_Integer) 1;
              Ins_59 = (Var_40 & Var_45);
            }
            else
              Ins_59 = (MR_Integer) 0;
          }
        }
        Var_47 = (MR_Integer) 1;
        Var_46 = (A_17 >> Var_47);
        Var_51 = (MR_Integer) 8;
        Var_50 = (MR_Integer) ((MR_Unsigned) S_16 * (MR_Unsigned) Var_51);
        Var_52 = (MR_Integer) 1;
        Var_49 = (MR_Integer) ((MR_Unsigned) Var_50 - (MR_Unsigned) Var_52);
        Var_48 = mercury__int__f_60_60_2_f_0(Ins_59, Var_49);
        B_27 = (Var_46 | Var_48);
      }
      succeeded = (Dir_14 == (MR_Integer) 1);
      if (succeeded)
      {
        succeeded = (K_15 == (MR_Integer) 0);
        if (succeeded)
        {
          Var_54 = (A_17 ^ B_27);
          Var_55 = mercury_drive__signbit_1_f_0(S_16);
          Var_53 = (Var_54 & Var_55);
          succeeded = (Var_53 != (MR_Integer) 0);
        }
      }
      if (succeeded)
        O1_28 = (MR_Integer) 1;
      else
        O1_28 = O0_20;
      Var_58 = (MR_Integer) 1;
      Var_56 = (MR_Integer) ((MR_Unsigned) N_13 - (MR_Unsigned) Var_58);
      // direct tailcall eliminated
      ;
      next_value_of_N_13 = Var_56;
      next_value_of_A_17 = B_27;
      next_value_of_X_18 = Carry_25;
      next_value_of_C0_19 = Carry_25;
      next_value_of_O0_20 = O1_28;
      N_13 = next_value_of_N_13;
      A_17 = next_value_of_A_17;
      X_18 = next_value_of_X_18;
      C0_19 = next_value_of_C0_19;
      O0_20 = next_value_of_O0_20;
      continue;
    }
    break;
  }
}

static void MR_CALL 
mercury_drive__misc_8_p_0(
  MR_Integer Cpu_9,
  MR_Integer O_10,
  MR_Integer M_11,
  MR_Integer N_12,
  MR_Integer R_13,
  MR_Integer Q_14)
{
  {
    MR_bool succeeded;
    MR_Integer Base_16;

    Base_16 = mercury_drive__cpu_base_1_f_0(Cpu_9);
    succeeded = (O_10 == (MR_Integer) 20081);
    if (!(succeeded))
    {
      succeeded = (O_10 == (MR_Integer) 20082);
      if (succeeded)
      {
        MR_Integer F_17;
        MR_Integer Var_34;
        MR_Integer Var_36;
        MR_Integer Var_37;
        MR_Integer Var_38;
        MR_Integer Var_40;

        mercury_drive__fetch_4_p_0(Cpu_9, &F_17);
        Var_36 = (MR_Integer) 17;
        Var_34 = (MR_Integer) ((MR_Unsigned) Base_16 + (MR_Unsigned) Var_36);
        mercury_drive__wr_4_p_0(Var_34, F_17);
        Var_40 = (MR_Integer) 18;
        Var_37 = (MR_Integer) ((MR_Unsigned) Base_16 + (MR_Unsigned) Var_40);
        Var_38 = (MR_Integer) 1;
        mercury_drive__wr_4_p_0(Var_37, Var_38);
      }
      else
      {
        succeeded = (O_10 == (MR_Integer) 20083);
        if (succeeded)
        {
          MR_Integer P_18;
          MR_Integer Var_41 = (MR_Integer) 2;
          MR_Integer Var_43;
          MR_Integer Var_45;
          MR_Integer Var_47;
          MR_Integer Var_48;
          MR_Integer Var_50;
          MR_Integer F_288;

          mercury_drive__pop_5_p_0(Cpu_9, Var_41, &F_288);
          Var_43 = (MR_Integer) 4;
          mercury_drive__pop_5_p_0(Cpu_9, Var_43, &P_18);
          Var_47 = (MR_Integer) 17;
          Var_45 = (MR_Integer) ((MR_Unsigned) Base_16 + (MR_Unsigned) Var_47);
          mercury_drive__wr_4_p_0(Var_45, F_288);
          Var_50 = (MR_Integer) 16;
          Var_48 = (MR_Integer) ((MR_Unsigned) Base_16 + (MR_Unsigned) Var_50);
          mercury_drive__wr_4_p_0(Var_48, P_18);
        }
        else
        {
          succeeded = (O_10 == (MR_Integer) 20085);
          if (succeeded)
          {
            MR_Integer Var_51 = (MR_Integer) 4;
            MR_Integer Var_53;
            MR_Integer Var_55;
            MR_Integer P_289;

            mercury_drive__pop_5_p_0(Cpu_9, Var_51, &P_289);
            Var_55 = (MR_Integer) 16;
            Var_53 = (MR_Integer) ((MR_Unsigned) Base_16 + (MR_Unsigned) Var_55);
            mercury_drive__wr_4_p_0(Var_53, P_289);
          }
          else
          {
            MR_Integer Var_56;
            MR_Integer Var_57 = (MR_Integer) 65528;

            Var_56 = (O_10 & Var_57);
            succeeded = (Var_56 == (MR_Integer) 20048);
            if (succeeded)
            {
              MR_Integer D_19;
              MR_Integer Old_20;
              MR_Integer SP_21;
              MR_Integer Var_59;
              MR_Integer Var_61;
              MR_Integer Var_62;
              MR_Integer Var_63;
              MR_Integer Var_65;
              MR_Integer Var_67;
              MR_Integer Var_68;
              MR_Integer Var_70;
              MR_Integer Var_71;
              MR_Integer Var_72;
              MR_Integer Var_73;
              MR_Integer Var_75;
              MR_Integer Var_76;
              MR_Integer Var_77;

              mercury_drive__fetch_4_p_0(Cpu_9, &D_19);
              Var_62 = (MR_Integer) 8;
              Var_61 = (MR_Integer) ((MR_Unsigned) Base_16 + (MR_Unsigned) Var_62);
              Var_59 = (MR_Integer) ((MR_Unsigned) Var_61 + (MR_Unsigned) N_12);
              mercury_drive__rd_4_p_0(Var_59, &Old_20);
              Var_63 = (MR_Integer) 4;
              mercury_drive__push_5_p_0(Cpu_9, Var_63, Old_20);
              Var_67 = (MR_Integer) 15;
              Var_65 = (MR_Integer) ((MR_Unsigned) Base_16 + (MR_Unsigned) Var_67);
              mercury_drive__rd_4_p_0(Var_65, &SP_21);
              Var_71 = (MR_Integer) 8;
              Var_70 = (MR_Integer) ((MR_Unsigned) Base_16 + (MR_Unsigned) Var_71);
              Var_68 = (MR_Integer) ((MR_Unsigned) Var_70 + (MR_Unsigned) N_12);
              mercury_drive__wr_4_p_0(Var_68, SP_21);
              Var_75 = (MR_Integer) 15;
              Var_72 = (MR_Integer) ((MR_Unsigned) Base_16 + (MR_Unsigned) Var_75);
              Var_77 = (MR_Integer) 2;
              Var_76 = mercury_drive__signed_2_f_0(D_19, Var_77);
              Var_73 = (MR_Integer) ((MR_Unsigned) SP_21 + (MR_Unsigned) Var_76);
              mercury_drive__wr_4_p_0(Var_72, Var_73);
            }
            else
            {
              MR_Integer Var_78;
              MR_Integer Var_79 = (MR_Integer) 65528;

              Var_78 = (O_10 & Var_79);
              succeeded = (Var_78 == (MR_Integer) 20056);
              if (succeeded)
              {
                MR_Integer Var_80;
                MR_Integer Var_82;
                MR_Integer Var_83 = (MR_Integer) 8;
                MR_Integer Var_84;
                MR_Integer Var_86;
                MR_Integer Var_87;
                MR_Integer Var_89;
                MR_Integer Var_91;
                MR_Integer Var_92;
                MR_Integer Old_290;
                MR_Integer SP_291;

                Var_82 = (MR_Integer) ((MR_Unsigned) Base_16 + (MR_Unsigned) Var_83);
                Var_80 = (MR_Integer) ((MR_Unsigned) Var_82 + (MR_Unsigned) N_12);
                mercury_drive__rd_4_p_0(Var_80, &SP_291);
                Var_86 = (MR_Integer) 15;
                Var_84 = (MR_Integer) ((MR_Unsigned) Base_16 + (MR_Unsigned) Var_86);
                mercury_drive__wr_4_p_0(Var_84, SP_291);
                Var_87 = (MR_Integer) 4;
                mercury_drive__pop_5_p_0(Cpu_9, Var_87, &Old_290);
                Var_92 = (MR_Integer) 8;
                Var_91 = (MR_Integer) ((MR_Unsigned) Base_16 + (MR_Unsigned) Var_92);
                Var_89 = (MR_Integer) ((MR_Unsigned) Var_91 + (MR_Unsigned) N_12);
                mercury_drive__wr_4_p_0(Var_89, Old_290);
              }
              else
              {
                MR_Integer Var_93;
                MR_Integer Var_94 = (MR_Integer) 65520;

                Var_93 = (O_10 & Var_94);
                succeeded = (Var_93 == (MR_Integer) 20064);
                if (succeeded)
                {
                  MR_Integer Var_95;
                  MR_Integer Var_96 = (MR_Integer) 8;

                  Var_95 = (O_10 & Var_96);
                  succeeded = (Var_95 == (MR_Integer) 0);
                  if (succeeded)
                  {
                    MR_Integer A_22;
                    MR_Integer Var_97;
                    MR_Integer Var_99;
                    MR_Integer Var_100 = (MR_Integer) 8;
                    MR_Integer Var_101;
                    MR_Integer Var_103;

                    Var_99 = (MR_Integer) ((MR_Unsigned) Base_16 + (MR_Unsigned) Var_100);
                    Var_97 = (MR_Integer) ((MR_Unsigned) Var_99 + (MR_Unsigned) N_12);
                    mercury_drive__rd_4_p_0(Var_97, &A_22);
                    Var_103 = (MR_Integer) 51;
                    Var_101 = (MR_Integer) ((MR_Unsigned) Base_16 + (MR_Unsigned) Var_103);
                    mercury_drive__wr_4_p_0(Var_101, A_22);
                  }
                  else
                  {
                    MR_Integer Var_104;
                    MR_Integer Var_106 = (MR_Integer) 51;
                    MR_Integer Var_107;
                    MR_Integer Var_109;
                    MR_Integer Var_110;
                    MR_Integer A_292;

                    Var_104 = (MR_Integer) ((MR_Unsigned) Base_16 + (MR_Unsigned) Var_106);
                    mercury_drive__rd_4_p_0(Var_104, &A_292);
                    Var_110 = (MR_Integer) 8;
                    Var_109 = (MR_Integer) ((MR_Unsigned) Base_16 + (MR_Unsigned) Var_110);
                    Var_107 = (MR_Integer) ((MR_Unsigned) Var_109 + (MR_Unsigned) N_12);
                    mercury_drive__wr_4_p_0(Var_107, A_292);
                  }
                }
                else
                {
                  MR_Integer Var_111;
                  MR_Integer Var_112 = (MR_Integer) 64384;
                  MR_Integer Var_113;

                  Var_111 = (O_10 & Var_112);
                  succeeded = (Var_111 == (MR_Integer) 18560);
                  if (succeeded)
                  {
                    Var_113 = (MR_Integer) 2;
                    succeeded = (M_11 >= Var_113);
                  }
                  if (succeeded)
                    mercury_drive__movem_6_p_0(Cpu_9, O_10, M_11, N_12);
                  else
                  {
                    MR_Integer Var_115;
                    MR_Integer Var_116 = (MR_Integer) 65520;

                    Var_115 = (O_10 & Var_116);
                    succeeded = (Var_115 == (MR_Integer) 20032);
                    if (succeeded)
                    {
                      MR_Integer Handler_23;
                      MR_Integer Var_117;
                      MR_Integer Var_119 = (MR_Integer) 16;
                      MR_Integer Var_120;
                      MR_Integer Var_122;
                      MR_Integer Var_123;
                      MR_Integer Var_125;
                      MR_Integer Var_127;
                      MR_Integer Var_128;
                      MR_Integer Var_130;
                      MR_Integer Var_131;
                      MR_Integer Var_132;
                      MR_Integer Var_133;
                      MR_Integer Var_134;
                      MR_Integer Var_135;
                      MR_Integer Var_137;
                      MR_Integer Var_138;
                      MR_Integer Var_139;
                      MR_Integer Var_141;
                      MR_Integer Var_142;
                      MR_Integer F_293;
                      MR_Integer P_294;

                      Var_117 = (MR_Integer) ((MR_Unsigned) Base_16 + (MR_Unsigned) Var_119);
                      mercury_drive__rd_4_p_0(Var_117, &P_294);
                      Var_122 = (MR_Integer) 17;
                      Var_120 = (MR_Integer) ((MR_Unsigned) Base_16 + (MR_Unsigned) Var_122);
                      mercury_drive__rd_4_p_0(Var_120, &F_293);
                      Var_123 = (MR_Integer) 4;
                      mercury_drive__push_5_p_0(Cpu_9, Var_123, P_294);
                      Var_125 = (MR_Integer) 2;
                      mercury_drive__push_5_p_0(Cpu_9, Var_125, F_293);
                      Var_131 = (MR_Integer) 32;
                      Var_133 = (MR_Integer) 15;
                      Var_132 = (O_10 & Var_133);
                      Var_130 = (MR_Integer) ((MR_Unsigned) Var_131 + (MR_Unsigned) Var_132);
                      Var_134 = (MR_Integer) 4;
                      Var_127 = (MR_Integer) ((MR_Unsigned) Var_130 * (MR_Unsigned) Var_134);
                      Var_128 = (MR_Integer) 4;
                      mercury_drive__cpu_read_6_p_0(Cpu_9, Var_127, Var_128, &Handler_23);
                      Var_137 = (MR_Integer) 16;
                      Var_135 = (MR_Integer) ((MR_Unsigned) Base_16 + (MR_Unsigned) Var_137);
                      mercury_drive__wr_4_p_0(Var_135, Handler_23);
                      Var_141 = (MR_Integer) 17;
                      Var_138 = (MR_Integer) ((MR_Unsigned) Base_16 + (MR_Unsigned) Var_141);
                      Var_142 = (MR_Integer) 8192;
                      Var_139 = (F_293 | Var_142);
                      mercury_drive__wr_4_p_0(Var_138, Var_139);
                    }
                    else
                    {
                      succeeded = (O_10 == (MR_Integer) 20087);
                      if (succeeded)
                      {
                        MR_Integer C_24;
                        MR_Integer Var_143 = (MR_Integer) 2;
                        MR_Integer Var_145;
                        MR_Integer Var_147;
                        MR_Integer Var_149;
                        MR_Integer Var_150;
                        MR_Integer Var_151;
                        MR_Integer Var_153;
                        MR_Integer Var_154;
                        MR_Integer Var_155;
                        MR_Integer Var_156;
                        MR_Integer Var_157;
                        MR_Integer Var_158;
                        MR_Integer Var_160;
                        MR_Integer F_295;
                        MR_Integer P_296;

                        mercury_drive__pop_5_p_0(Cpu_9, Var_143, &C_24);
                        Var_145 = (MR_Integer) 4;
                        mercury_drive__pop_5_p_0(Cpu_9, Var_145, &P_296);
                        Var_149 = (MR_Integer) 17;
                        Var_147 = (MR_Integer) ((MR_Unsigned) Base_16 + (MR_Unsigned) Var_149);
                        mercury_drive__rd_4_p_0(Var_147, &F_295);
                        Var_153 = (MR_Integer) 17;
                        Var_150 = (MR_Integer) ((MR_Unsigned) Base_16 + (MR_Unsigned) Var_153);
                        Var_155 = (MR_Integer) 65280;
                        Var_154 = (F_295 & Var_155);
                        Var_157 = (MR_Integer) 31;
                        Var_156 = (C_24 & Var_157);
                        Var_151 = (Var_154 | Var_156);
                        mercury_drive__wr_4_p_0(Var_150, Var_151);
                        Var_160 = (MR_Integer) 16;
                        Var_158 = (MR_Integer) ((MR_Unsigned) Base_16 + (MR_Unsigned) Var_160);
                        mercury_drive__wr_4_p_0(Var_158, P_296);
                      }
                      else
                      {
                        MR_Integer Var_161;
                        MR_Integer Var_162 = (MR_Integer) 65472;

                        Var_161 = (O_10 & Var_162);
                        succeeded = (Var_161 == (MR_Integer) 17600);
                        if (succeeded)
                        {
                          MR_Integer Var_163 = (MR_Integer) 2;
                          MR_Integer Var_165;
                          MR_Integer Var_167;
                          MR_Integer Var_168;
                          MR_Integer Var_169;
                          MR_Integer Var_171;
                          MR_Integer Var_172;
                          MR_Integer Var_173;
                          MR_Integer Var_174;
                          MR_Integer Var_175;
                          MR_Integer F_297;
                          MR_Integer C_298;
                          MR_Integer Var_25;

                          mercury_drive__operand_7_p_0(Cpu_9, O_10, Var_163, &Var_25, &C_298);
                          Var_167 = (MR_Integer) 17;
                          Var_165 = (MR_Integer) ((MR_Unsigned) Base_16 + (MR_Unsigned) Var_167);
                          mercury_drive__rd_4_p_0(Var_165, &F_297);
                          Var_171 = (MR_Integer) 17;
                          Var_168 = (MR_Integer) ((MR_Unsigned) Base_16 + (MR_Unsigned) Var_171);
                          Var_173 = (MR_Integer) 65280;
                          Var_172 = (F_297 & Var_173);
                          Var_175 = (MR_Integer) 31;
                          Var_174 = (C_298 & Var_175);
                          Var_169 = (Var_172 | Var_174);
                          mercury_drive__wr_4_p_0(Var_168, Var_169);
                        }
                        else
                        {
                          {
                            MR_Integer Var_178;
                            MR_Integer Var_179 = (MR_Integer) 65472;

                            Var_178 = (O_10 & Var_179);
                            succeeded = (Var_178 == (MR_Integer) 20096);
                          }
                          if (!(succeeded))
                          {
                            MR_Integer Var_176;
                            MR_Integer Var_177 = (MR_Integer) 65472;

                            Var_176 = (O_10 & Var_177);
                            succeeded = (Var_176 == (MR_Integer) 20160);
                          }
                          if (succeeded)
                          {
                            MR_Integer E_26;
                            MR_Integer Var_180 = (MR_Integer) 4;
                            MR_Integer Var_189;
                            MR_Integer Var_191;
                            MR_Integer Var_182;
                            MR_Integer Var_183;

                            mercury_drive__ea_7_p_0(Cpu_9, M_11, N_12, Var_180, &E_26);
                            Var_183 = (MR_Integer) 64;
                            Var_182 = (O_10 & Var_183);
                            succeeded = (Var_182 == (MR_Integer) 0);
                            if (succeeded)
                            {
                              MR_Integer Var_184;
                              MR_Integer Var_186 = (MR_Integer) 16;
                              MR_Integer Var_187;
                              MR_Integer P_299;

                              Var_184 = (MR_Integer) ((MR_Unsigned) Base_16 + (MR_Unsigned) Var_186);
                              mercury_drive__rd_4_p_0(Var_184, &P_299);
                              Var_187 = (MR_Integer) 4;
                              mercury_drive__push_5_p_0(Cpu_9, Var_187, P_299);
                            }
                            Var_191 = (MR_Integer) 16;
                            Var_189 = (MR_Integer) ((MR_Unsigned) Base_16 + (MR_Unsigned) Var_191);
                            mercury_drive__wr_4_p_0(Var_189, E_26);
                          }
                          else
                          {
                            MR_Integer Var_192;
                            MR_Integer Var_193 = (MR_Integer) 61888;

                            Var_192 = (O_10 & Var_193);
                            succeeded = (Var_192 == (MR_Integer) 16832);
                            if (succeeded)
                            {
                              MR_Integer Var_194 = (MR_Integer) 4;
                              MR_Integer Var_196;
                              MR_Integer Var_198;
                              MR_Integer Var_199;
                              MR_Integer E_302;

                              mercury_drive__ea_7_p_0(Cpu_9, M_11, N_12, Var_194, &E_302);
                              Var_199 = (MR_Integer) 8;
                              Var_198 = (MR_Integer) ((MR_Unsigned) Base_16 + (MR_Unsigned) Var_199);
                              Var_196 = (MR_Integer) ((MR_Unsigned) Var_198 + (MR_Unsigned) R_13);
                              mercury_drive__wr_4_p_0(Var_196, E_302);
                            }
                            else
                            {
                              MR_Integer Var_200;
                              MR_Integer Var_201 = (MR_Integer) 65528;

                              Var_200 = (O_10 & Var_201);
                              succeeded = (Var_200 == (MR_Integer) 18496);
                              if (succeeded)
                              {
                                MR_Integer V_27;
                                MR_Integer Var_202 = (MR_Integer) ((MR_Unsigned) Base_16 + (MR_Unsigned) N_12);
                                MR_Integer Var_204;
                                MR_Integer Var_205;
                                MR_Integer Var_206;
                                MR_Integer Var_207;
                                MR_Integer Var_208;
                                MR_Integer Var_209;
                                MR_Integer Var_210;
                                MR_Integer Var_211;
                                MR_Integer Var_212;
                                MR_Integer Var_214;
                                MR_Integer A_303;

                                mercury_drive__rd_4_p_0(Var_202, &A_303);
                                Var_206 = (MR_Integer) 16;
                                Var_205 = (A_303 << Var_206);
                                Var_209 = (MR_Integer) 4294967295;
                                Var_208 = (A_303 & Var_209);
                                Var_210 = (MR_Integer) 16;
                                Var_207 = (Var_208 >> Var_210);
                                Var_204 = (Var_205 | Var_207);
                                Var_211 = (MR_Integer) 4294967295;
                                V_27 = (Var_204 & Var_211);
                                Var_212 = (MR_Integer) ((MR_Unsigned) Base_16 + (MR_Unsigned) N_12);
                                mercury_drive__wr_4_p_0(Var_212, V_27);
                                Var_214 = (MR_Integer) 4;
                                mercury_drive__flags_5_p_0(Cpu_9, Var_214, V_27);
                              }
                              else
                              {
                                MR_Integer Var_216;
                                MR_Integer Var_217 = (MR_Integer) 65472;

                                Var_216 = (O_10 & Var_217);
                                succeeded = (Var_216 == (MR_Integer) 18496);
                                if (succeeded)
                                {
                                  MR_Integer Var_218 = (MR_Integer) 4;
                                  MR_Integer Var_220;
                                  MR_Integer E_304;

                                  mercury_drive__ea_7_p_0(Cpu_9, M_11, N_12, Var_218, &E_304);
                                  Var_220 = (MR_Integer) 4;
                                  mercury_drive__push_5_p_0(Cpu_9, Var_220, E_304);
                                }
                                else
                                {
                                  {
                                    MR_Integer Var_224;
                                    MR_Integer Var_225 = (MR_Integer) 65528;

                                    Var_224 = (O_10 & Var_225);
                                    succeeded = (Var_224 == (MR_Integer) 18560);
                                  }
                                  if (!(succeeded))
                                  {
                                    MR_Integer Var_222;
                                    MR_Integer Var_223 = (MR_Integer) 65528;

                                    Var_222 = (O_10 & Var_223);
                                    succeeded = (Var_222 == (MR_Integer) 18624);
                                  }
                                  if (succeeded)
                                  {
                                    MR_Integer S_28;
                                    MR_Integer Var_228;
                                    MR_Integer Var_230;
                                    MR_Integer Var_231;
                                    MR_Integer Var_232;
                                    MR_Integer Var_234;
                                    MR_Integer A_305;
                                    MR_Integer V_306;
                                    MR_Integer Var_226;
                                    MR_Integer Var_227 = (MR_Integer) 64;

                                    Var_226 = (O_10 & Var_227);
                                    succeeded = (Var_226 == (MR_Integer) 0);
                                    if (succeeded)
                                      S_28 = (MR_Integer) 2;
                                    else
                                      S_28 = (MR_Integer) 4;
                                    Var_228 = (MR_Integer) ((MR_Unsigned) Base_16 + (MR_Unsigned) N_12);
                                    mercury_drive__rd_4_p_0(Var_228, &A_305);
                                    Var_231 = (MR_Integer) 2;
                                    Var_230 = (S_28 / Var_231);
                                    V_306 = mercury_drive__signed_2_f_0(A_305, Var_230);
                                    Var_234 = (MR_Integer) 16777216;
                                    Var_232 = (MR_Integer) ((MR_Unsigned) Var_234 + (MR_Unsigned) N_12);
                                    mercury_drive__dst_6_p_0(Cpu_9, Var_232, S_28, V_306);
                                    mercury_drive__flags_5_p_0(Cpu_9, S_28, V_306);
                                  }
                                  else
                                  {
                                    MR_Integer Var_236;
                                    MR_Integer Var_237 = (MR_Integer) 65472;

                                    Var_236 = (O_10 & Var_237);
                                    succeeded = (Var_236 == (MR_Integer) 18112);
                                    if (succeeded)
                                    {
                                      MR_Integer Var_238 = (MR_Integer) 2;
                                      MR_Integer Var_240;
                                      MR_Integer Var_242;
                                      MR_Integer V_307;
                                      MR_Integer Var_29;

                                      mercury_drive__operand_7_p_0(Cpu_9, O_10, Var_238, &Var_29, &V_307);
                                      Var_242 = (MR_Integer) 17;
                                      Var_240 = (MR_Integer) ((MR_Unsigned) Base_16 + (MR_Unsigned) Var_242);
                                      mercury_drive__wr_4_p_0(Var_240, V_307);
                                    }
                                    else
                                    {
                                      MR_Integer Var_243;
                                      MR_Integer Var_244 = (MR_Integer) 65472;

                                      Var_243 = (O_10 & Var_244);
                                      succeeded = (Var_243 == (MR_Integer) 16576);
                                      if (succeeded)
                                      {
                                        MR_Integer Var_245 = (MR_Integer) 2;
                                        MR_Integer Var_247;
                                        MR_Integer Var_249;
                                        MR_Integer Var_250;
                                        MR_Integer F_308;
                                        MR_Integer E_309;

                                        mercury_drive__ea_7_p_0(Cpu_9, M_11, N_12, Var_245, &E_309);
                                        Var_249 = (MR_Integer) 17;
                                        Var_247 = (MR_Integer) ((MR_Unsigned) Base_16 + (MR_Unsigned) Var_249);
                                        mercury_drive__rd_4_p_0(Var_247, &F_308);
                                        Var_250 = (MR_Integer) 2;
                                        mercury_drive__dst_6_p_0(Cpu_9, E_309, Var_250, F_308);
                                      }
                                      else
                                      {
                                        MR_Integer Var_252;
                                        MR_Integer Var_253 = (MR_Integer) 65280;

                                        Var_252 = (O_10 & Var_253);
                                        succeeded = (Var_252 == (MR_Integer) 16896);
                                        if (succeeded)
                                        {
                                          MR_Integer Var_254;
                                          MR_Integer Var_256;
                                          MR_Integer Var_257;
                                          MR_Integer Var_259;
                                          MR_Integer Var_260;
                                          MR_Integer E_310;

                                          Var_254 = mercury_drive__siz_1_f_0(Q_14);
                                          mercury_drive__ea_7_p_0(Cpu_9, M_11, N_12, Var_254, &E_310);
                                          Var_256 = mercury_drive__siz_1_f_0(Q_14);
                                          Var_257 = (MR_Integer) 0;
                                          mercury_drive__dst_6_p_0(Cpu_9, E_310, Var_256, Var_257);
                                          Var_259 = mercury_drive__siz_1_f_0(Q_14);
                                          Var_260 = (MR_Integer) 0;
                                          mercury_drive__flags_5_p_0(Cpu_9, Var_259, Var_260);
                                        }
                                        else
                                        {
                                          MR_Integer Var_262;
                                          MR_Integer Var_263 = (MR_Integer) 65280;

                                          Var_262 = (O_10 & Var_263);
                                          succeeded = (Var_262 == (MR_Integer) 18944);
                                          if (succeeded)
                                          {
                                            MR_Integer Var_264;
                                            MR_Integer Var_266;
                                            MR_Integer V_311;
                                            MR_Integer Var_30;

                                            Var_264 = mercury_drive__siz_1_f_0(Q_14);
                                            mercury_drive__operand_7_p_0(Cpu_9, O_10, Var_264, &Var_30, &V_311);
                                            Var_266 = mercury_drive__siz_1_f_0(Q_14);
                                            mercury_drive__flags_5_p_0(Cpu_9, Var_266, V_311);
                                          }
                                          else
                                          {
                                            MR_Integer Var_268;
                                            MR_Integer Var_269 = (MR_Integer) 65280;

                                            Var_268 = (O_10 & Var_269);
                                            succeeded = (Var_268 == (MR_Integer) 17408);
                                            if (succeeded)
                                            {
                                              MR_Integer Var_271;
                                              MR_Integer Var_273;
                                              MR_Integer Var_274;
                                              MR_Integer Var_275;
                                              MR_Integer Var_276;
                                              MR_Integer Var_277;
                                              MR_Integer Var_279;
                                              MR_Integer E_312;
                                              MR_Integer V_313;
                                              MR_Integer S_314;

                                              S_314 = mercury_drive__siz_1_f_0(Q_14);
                                              mercury_drive__operand_7_p_0(Cpu_9, O_10, S_314, &E_312, &V_313);
                                              Var_273 = (MR_Integer) 0;
                                              Var_271 = (MR_Integer) ((MR_Unsigned) Var_273 - (MR_Unsigned) V_313);
                                              mercury_drive__dst_6_p_0(Cpu_9, E_312, S_314, Var_271);
                                              Var_274 = (MR_Integer) 1;
                                              Var_275 = (MR_Integer) 0;
                                              Var_279 = (MR_Integer) 0;
                                              Var_276 = (MR_Integer) ((MR_Unsigned) Var_279 - (MR_Unsigned) V_313);
                                              Var_277 = (MR_Integer) 1;
                                              mercury_drive__mathflags_9_p_0(Cpu_9, Var_274, S_314, Var_275, V_313, Var_276, Var_277);
                                            }
                                            else
                                            {
                                              MR_Integer Var_280;
                                              MR_Integer Var_281 = (MR_Integer) 65280;

                                              Var_280 = (O_10 & Var_281);
                                              succeeded = (Var_280 == (MR_Integer) 17920);
                                              if (succeeded)
                                              {
                                                MR_Integer Var_283;
                                                MR_Integer Var_285;
                                                MR_Integer E_315;
                                                MR_Integer V_316;
                                                MR_Integer S_317;

                                                S_317 = mercury_drive__siz_1_f_0(Q_14);
                                                mercury_drive__operand_7_p_0(Cpu_9, O_10, S_317, &E_315, &V_316);
                                                Var_283 = ~(V_316);
                                                mercury_drive__dst_6_p_0(Cpu_9, E_315, S_317, Var_283);
                                                Var_285 = ~(V_316);
                                                mercury_drive__flags_5_p_0(Cpu_9, S_317, Var_285);
                                              }
                                              else
                                                mercury_drive__fault_4_p_0(Cpu_9, O_10);
                                            }
                                          }
                                        }
                                      }
                                    }
                                  }
                                }
                              }
                            }
                          }
                        }
                      }
                    }
                  }
                }
              }
            }
          }
        }
      }
    }
  }
}

static void MR_CALL 
mercury_drive__movem_6_p_0(
  MR_Integer Cpu_7,
  MR_Integer O_8,
  MR_Integer M_9,
  MR_Integer N_10)
{
  {
    MR_bool succeeded = (Cpu_7 == (MR_Integer) 0);
    MR_Integer Base_12;
    MR_Integer Bits_13;
    MR_Integer S_14;
    MR_Integer Load_15;
    MR_Integer Addr_16;
    MR_Integer End_17;
    MR_Integer Var_23;
    MR_Integer Var_24;
    MR_Integer Var_25;
    MR_Integer Var_31;
    MR_Integer Var_21;
    MR_Integer Var_22;

    if (succeeded)
      Base_12 = (MR_Integer) 0;
    else
      Base_12 = (MR_Integer) 299008;
    mercury_drive__fetch_4_p_0(Cpu_7, &Bits_13);
    Var_22 = (MR_Integer) 64;
    Var_21 = (O_8 & Var_22);
    succeeded = (Var_21 == (MR_Integer) 0);
    if (succeeded)
      S_14 = (MR_Integer) 2;
    else
      S_14 = (MR_Integer) 4;
    Var_24 = (MR_Integer) 10;
    Var_23 = (O_8 >> Var_24);
    Var_25 = (MR_Integer) 1;
    Load_15 = (Var_23 & Var_25);
    switch (M_9) {
      default:
        succeeded = MR_FALSE;
        break;
      case (MR_Integer) 3:
        succeeded = MR_TRUE;
        break;
      case (MR_Integer) 4:
        succeeded = MR_TRUE;
        break;
    }
    if (succeeded)
    {
      MR_Integer Var_26;
      MR_Integer Var_28;
      MR_Integer Var_29 = (MR_Integer) 8;

      Var_28 = (MR_Integer) ((MR_Unsigned) Base_12 + (MR_Unsigned) Var_29);
      Var_26 = (MR_Integer) ((MR_Unsigned) Var_28 + (MR_Unsigned) N_10);
{
#define MR_PROC_LABEL mercury_drive__movem_6_p_0

	MR_Integer I;
	MR_Integer V;
	MR_Word IO0;
	MR_Word IO;

	I = Var_26 ;
	IO0 = (MR_Word)(MR_Integer) 0 ;
		{
V = md_cells[(unsigned) I]; IO = IO0;

		;}
#undef MR_PROC_LABEL
	 Addr_16  = V;
}
    }
    else
      mercury_drive__ea_7_p_0(Cpu_7, M_9, N_10, S_14, &Addr_16);
    Var_31 = (MR_Integer) 0;
    mercury_drive__movem_regs_10_p_0(Cpu_7, Var_31, Bits_13, S_14, M_9, Load_15, Addr_16, &End_17);
    switch (M_9) {
      default:
        succeeded = MR_FALSE;
        break;
      case (MR_Integer) 3:
        succeeded = MR_TRUE;
        break;
      case (MR_Integer) 4:
        succeeded = MR_TRUE;
        break;
    }
    if (succeeded)
    {
      MR_Integer Var_33;
      MR_Integer Var_35;
      MR_Integer Var_36 = (MR_Integer) 8;

      Var_35 = (MR_Integer) ((MR_Unsigned) Base_12 + (MR_Unsigned) Var_36);
      Var_33 = (MR_Integer) ((MR_Unsigned) Var_35 + (MR_Unsigned) N_10);
{
#define MR_PROC_LABEL mercury_drive__movem_6_p_0

	MR_Integer I;
	MR_Integer V;
	MR_Word IO0;
	MR_Word IO;

	I = Var_33 ;
	V = End_17 ;
	IO0 = (MR_Word)(MR_Integer) 0 ;
		{
md_cells[(unsigned) I] = (unsigned) V; IO = IO0;

		;}
#undef MR_PROC_LABEL
}
    }
  }
}

static void MR_CALL 
mercury_drive__movem_regs_10_p_0(
  MR_Integer Cpu_11,
  MR_Integer I_12,
  MR_Integer B_13,
  MR_Integer S_14,
  MR_Integer M_15,
  MR_Integer L_16,
  MR_Integer A_17,
  MR_Integer * End_18)
{
  while (MR_TRUE)
  {
    MR_bool succeeded = (Cpu_11 == (MR_Integer) 0);
    MR_Integer Base_20;

    // setup for model_det tailcalls optimized into a loop
    ;
    if (succeeded)
      Base_20 = (MR_Integer) 0;
    else
      Base_20 = (MR_Integer) 299008;
    succeeded = (I_12 == (MR_Integer) 16);
    if (succeeded)
      *End_18 = A_17;
    else
    {
      MR_Integer Next_23;
      MR_Integer Var_38;
      MR_Integer Var_40;
      MR_Integer Var_27;
      MR_Integer Var_28;
      MR_Integer Var_29 = (MR_Integer) 1;
      MR_Integer next_value_of_I_12;
      MR_Integer next_value_of_A_17;

      Var_28 = mercury__int__f_60_60_2_f_0(Var_29, I_12);
      Var_27 = (B_13 & Var_28);
      succeeded = (Var_27 != (MR_Integer) 0);
      if (succeeded)
      {
        MR_Integer R_21;
        MR_Integer At_22;

        succeeded = (M_15 == (MR_Integer) 4);
        if (succeeded)
        {
          MR_Integer Var_30 = (MR_Integer) 15;

          R_21 = (MR_Integer) ((MR_Unsigned) Var_30 - (MR_Unsigned) I_12);
          At_22 = (MR_Integer) ((MR_Unsigned) A_17 - (MR_Unsigned) S_14);
          Next_23 = At_22;
        }
        else
        {
          R_21 = I_12;
          At_22 = A_17;
          Next_23 = (MR_Integer) ((MR_Unsigned) A_17 + (MR_Unsigned) S_14);
        }
        succeeded = (L_16 == (MR_Integer) 1);
        if (succeeded)
        {
          MR_Integer V_24;
          MR_Integer Var_32;
          MR_Integer Var_33;

          succeeded = (Cpu_11 == (MR_Integer) 0);
          if (succeeded)
            mercury_drive__bus_read_5_p_0(At_22, S_14, &V_24);
          else
            mercury_drive__sub_read_5_p_0(At_22, S_14, &V_24);
          Var_32 = (MR_Integer) ((MR_Unsigned) Base_20 + (MR_Unsigned) R_21);
          Var_33 = mercury_drive__signed_2_f_0(V_24, S_14);
{
#define MR_PROC_LABEL mercury_drive__movem_regs_10_p_0

	MR_Integer I;
	MR_Integer V;
	MR_Word IO0;
	MR_Word IO;

	I = Var_32 ;
	V = Var_33 ;
	IO0 = (MR_Word)(MR_Integer) 0 ;
		{
md_cells[(unsigned) I] = (unsigned) V; IO = IO0;

		;}
#undef MR_PROC_LABEL
}
        }
        else
        {
          MR_Integer Var_35 = (MR_Integer) ((MR_Unsigned) Base_20 + (MR_Unsigned) R_21);
          MR_Integer V_41;

{
#define MR_PROC_LABEL mercury_drive__movem_regs_10_p_0

	MR_Integer I;
	MR_Integer V;
	MR_Word IO0;
	MR_Word IO;

	I = Var_35 ;
	IO0 = (MR_Word)(MR_Integer) 0 ;
		{
V = md_cells[(unsigned) I]; IO = IO0;

		;}
#undef MR_PROC_LABEL
	 V_41  = V;
}
          succeeded = (Cpu_11 == (MR_Integer) 0);
          if (succeeded)
            mercury_drive__bus_write_5_p_0(At_22, S_14, V_41);
          else
            mercury_drive__sub_write_5_p_0(At_22, S_14, V_41);
        }
      }
      else
        Next_23 = A_17;
      Var_40 = (MR_Integer) 1;
      Var_38 = (MR_Integer) ((MR_Unsigned) I_12 + (MR_Unsigned) Var_40);
      // direct tailcall eliminated
      ;
      next_value_of_I_12 = Var_38;
      next_value_of_A_17 = Next_23;
      I_12 = next_value_of_I_12;
      A_17 = next_value_of_A_17;
      continue;
    }
    break;
  }
}

static void MR_CALL 
mercury_drive__pop_5_p_0(
  MR_Integer Cpu_6,
  MR_Integer S_7,
  MR_Integer * V_8)
{
  {
    MR_bool succeeded = (Cpu_6 == (MR_Integer) 0);
    MR_Integer Base_10;
    MR_Integer P_11;
    MR_Integer Var_14;
    MR_Integer Var_16;
    MR_Integer Var_18;
    MR_Integer Var_19;
    MR_Integer Var_21;

    if (succeeded)
      Base_10 = (MR_Integer) 0;
    else
      Base_10 = (MR_Integer) 299008;
    Var_16 = (MR_Integer) 15;
    Var_14 = (MR_Integer) ((MR_Unsigned) Base_10 + (MR_Unsigned) Var_16);
{
#define MR_PROC_LABEL mercury_drive__pop_5_p_0

	MR_Integer I;
	MR_Integer V;
	MR_Word IO0;
	MR_Word IO;

	I = Var_14 ;
	IO0 = (MR_Word)(MR_Integer) 0 ;
		{
V = md_cells[(unsigned) I]; IO = IO0;

		;}
#undef MR_PROC_LABEL
	 P_11  = V;
}
    succeeded = (Cpu_6 == (MR_Integer) 0);
    if (succeeded)
      mercury_drive__bus_read_5_p_0(P_11, S_7, V_8);
    else
      mercury_drive__sub_read_5_p_0(P_11, S_7, V_8);
    Var_21 = (MR_Integer) 15;
    Var_18 = (MR_Integer) ((MR_Unsigned) Base_10 + (MR_Unsigned) Var_21);
    Var_19 = (MR_Integer) ((MR_Unsigned) P_11 + (MR_Unsigned) S_7);
{
#define MR_PROC_LABEL mercury_drive__pop_5_p_0

	MR_Integer I;
	MR_Integer V;
	MR_Word IO0;
	MR_Word IO;

	I = Var_18 ;
	V = Var_19 ;
	IO0 = (MR_Word)(MR_Integer) 0 ;
		{
md_cells[(unsigned) I] = (unsigned) V; IO = IO0;

		;}
#undef MR_PROC_LABEL
}
  }
}

static void MR_CALL 
mercury_drive__cpu_read_6_p_0(
  MR_Integer Cpu_7,
  MR_Integer A_8,
  MR_Integer S_9,
  MR_Integer * V_10)
{
  {
    MR_bool succeeded = (Cpu_7 == (MR_Integer) 0);

    if (succeeded)
      mercury_drive__bus_read_5_p_0(A_8, S_9, V_10);
    else
      mercury_drive__sub_read_5_p_0(A_8, S_9, V_10);
  }
}

static void MR_CALL 
mercury_drive__fault_4_p_0(
  MR_Integer Cpu_5,
  MR_Integer O_6)
{
  {
    MR_bool succeeded = (Cpu_5 == (MR_Integer) 0);
    MR_Integer Base_8;
    MR_Integer Tag_9;
    MR_Integer P_10;
    MR_Integer Var_13;
    MR_Integer Var_14;
    MR_Integer Var_16;
    MR_Integer Var_17;
    MR_Integer Var_18;
    MR_Integer Var_20;
    MR_Integer Var_21;
    MR_Integer Var_23;
    MR_Integer Var_24;
    MR_Integer Var_26;
    MR_Integer Var_27;
    MR_Integer Var_28;

    if (succeeded)
      Base_8 = (MR_Integer) 0;
    else
      Base_8 = (MR_Integer) 299008;
    succeeded = (Cpu_5 == (MR_Integer) 0);
    if (succeeded)
      Tag_9 = (MR_Integer) 0;
    else
      Tag_9 = (MR_Integer) 131072;
    Var_13 = (MR_Integer) 19;
    Var_16 = (MR_Integer) ((MR_Unsigned) Tag_9 + (MR_Unsigned) O_6);
    Var_17 = (MR_Integer) 1;
    Var_14 = (MR_Integer) ((MR_Unsigned) Var_16 + (MR_Unsigned) Var_17);
{
#define MR_PROC_LABEL mercury_drive__fault_4_p_0

	MR_Integer I;
	MR_Integer V;
	MR_Word IO0;
	MR_Word IO;

	I = Var_13 ;
	V = Var_14 ;
	IO0 = (MR_Word)(MR_Integer) 0 ;
		{
md_cells[(unsigned) I] = (unsigned) V; IO = IO0;

		;}
#undef MR_PROC_LABEL
}
    Var_20 = (MR_Integer) 50;
    Var_18 = (MR_Integer) ((MR_Unsigned) Base_8 + (MR_Unsigned) Var_20);
{
#define MR_PROC_LABEL mercury_drive__fault_4_p_0

	MR_Integer I;
	MR_Integer V;
	MR_Word IO0;
	MR_Word IO;

	I = Var_18 ;
	IO0 = (MR_Word)(MR_Integer) 0 ;
		{
V = md_cells[(unsigned) I]; IO = IO0;

		;}
#undef MR_PROC_LABEL
	 P_10  = V;
}
    Var_21 = (MR_Integer) 20;
{
#define MR_PROC_LABEL mercury_drive__fault_4_p_0

	MR_Integer I;
	MR_Integer V;
	MR_Word IO0;
	MR_Word IO;

	I = Var_21 ;
	V = P_10 ;
	IO0 = (MR_Word)(MR_Integer) 0 ;
		{
md_cells[(unsigned) I] = (unsigned) V; IO = IO0;

		;}
#undef MR_PROC_LABEL
}
    Var_26 = (MR_Integer) 18;
    Var_23 = (MR_Integer) ((MR_Unsigned) Base_8 + (MR_Unsigned) Var_26);
    Var_24 = (MR_Integer) 1;
{
#define MR_PROC_LABEL mercury_drive__fault_4_p_0

	MR_Integer I;
	MR_Integer V;
	MR_Word IO0;
	MR_Word IO;

	I = Var_23 ;
	V = Var_24 ;
	IO0 = (MR_Word)(MR_Integer) 0 ;
		{
md_cells[(unsigned) I] = (unsigned) V; IO = IO0;

		;}
#undef MR_PROC_LABEL
}
    Var_27 = (MR_Integer) 18;
    Var_28 = (MR_Integer) 1;
{
#define MR_PROC_LABEL mercury_drive__fault_4_p_0

	MR_Integer I;
	MR_Integer V;
	MR_Word IO0;
	MR_Word IO;

	I = Var_27 ;
	V = Var_28 ;
	IO0 = (MR_Word)(MR_Integer) 0 ;
		{
md_cells[(unsigned) I] = (unsigned) V; IO = IO0;

		;}
#undef MR_PROC_LABEL
}
  }
}

static void MR_CALL 
mercury_drive__push_5_p_0(
  MR_Integer Cpu_6,
  MR_Integer S_7,
  MR_Integer V_8)
{
  {
    MR_bool succeeded = (Cpu_6 == (MR_Integer) 0);
    MR_Integer Base_10;
    MR_Integer P_11;
    MR_Integer Var_14;
    MR_Integer Var_16;
    MR_Integer Var_17;
    MR_Integer Var_18;
    MR_Integer Var_20;
    MR_Integer Var_21;

    if (succeeded)
      Base_10 = (MR_Integer) 0;
    else
      Base_10 = (MR_Integer) 299008;
    Var_16 = (MR_Integer) 15;
    Var_14 = (MR_Integer) ((MR_Unsigned) Base_10 + (MR_Unsigned) Var_16);
{
#define MR_PROC_LABEL mercury_drive__push_5_p_0

	MR_Integer I;
	MR_Integer V;
	MR_Word IO0;
	MR_Word IO;

	I = Var_14 ;
	IO0 = (MR_Word)(MR_Integer) 0 ;
		{
V = md_cells[(unsigned) I]; IO = IO0;

		;}
#undef MR_PROC_LABEL
	 P_11  = V;
}
    Var_20 = (MR_Integer) 15;
    Var_17 = (MR_Integer) ((MR_Unsigned) Base_10 + (MR_Unsigned) Var_20);
    Var_18 = (MR_Integer) ((MR_Unsigned) P_11 - (MR_Unsigned) S_7);
{
#define MR_PROC_LABEL mercury_drive__push_5_p_0

	MR_Integer I;
	MR_Integer V;
	MR_Word IO0;
	MR_Word IO;

	I = Var_17 ;
	V = Var_18 ;
	IO0 = (MR_Word)(MR_Integer) 0 ;
		{
md_cells[(unsigned) I] = (unsigned) V; IO = IO0;

		;}
#undef MR_PROC_LABEL
}
    Var_21 = (MR_Integer) ((MR_Unsigned) P_11 - (MR_Unsigned) S_7);
    succeeded = (Cpu_6 == (MR_Integer) 0);
    if (succeeded)
      mercury_drive__bus_write_5_p_0(Var_21, S_7, V_8);
    else
      mercury_drive__sub_write_5_p_0(Var_21, S_7, V_8);
  }
}

static void MR_CALL 
mercury_drive__cond_5_p_0(
  MR_Integer Cpu_6,
  MR_Integer K_7,
  MR_Integer * T_8)
{
  {
    MR_bool succeeded = (Cpu_6 == (MR_Integer) 0);
    MR_Integer Base_10;
    MR_Integer F_11;
    MR_Integer C_12;
    MR_Integer V_13;
    MR_Integer Z_14;
    MR_Integer N_15;
    MR_Integer Var_19;
    MR_Integer Var_21;
    MR_Integer Var_22;
    MR_Integer Var_23;
    MR_Integer Var_24;
    MR_Integer Var_25;
    MR_Integer Var_26;
    MR_Integer Var_27;
    MR_Integer Var_28;
    MR_Integer Var_29;
    MR_Integer Var_30;
    MR_Integer Var_31;
    MR_Integer Var_32;

    if (succeeded)
      Base_10 = (MR_Integer) 0;
    else
      Base_10 = (MR_Integer) 299008;
    Var_21 = (MR_Integer) 17;
    Var_19 = (MR_Integer) ((MR_Unsigned) Base_10 + (MR_Unsigned) Var_21);
{
#define MR_PROC_LABEL mercury_drive__cond_5_p_0

	MR_Integer I;
	MR_Integer V;
	MR_Word IO0;
	MR_Word IO;

	I = Var_19 ;
	IO0 = (MR_Word)(MR_Integer) 0 ;
		{
V = md_cells[(unsigned) I]; IO = IO0;

		;}
#undef MR_PROC_LABEL
	 F_11  = V;
}
    Var_22 = (MR_Integer) 1;
    C_12 = (F_11 & Var_22);
    Var_24 = (MR_Integer) 1;
    Var_23 = (F_11 >> Var_24);
    Var_25 = (MR_Integer) 1;
    V_13 = (Var_23 & Var_25);
    Var_27 = (MR_Integer) 2;
    Var_26 = (F_11 >> Var_27);
    Var_28 = (MR_Integer) 1;
    Z_14 = (Var_26 & Var_28);
    Var_30 = (MR_Integer) 3;
    Var_29 = (F_11 >> Var_30);
    Var_31 = (MR_Integer) 1;
    N_15 = (Var_29 & Var_31);
    Var_32 = (MR_Integer) 2;
    succeeded = (K_7 < Var_32);
    if (succeeded)
    {
      MR_Integer Var_33 = (MR_Integer) 1;

      *T_8 = (MR_Integer) ((MR_Unsigned) Var_33 - (MR_Unsigned) K_7);
    }
    else
    {
      MR_Integer Pos_16;
      MR_Integer Var_51;
      MR_Integer Var_52;
      MR_Integer Var_34 = (MR_Integer) 4;

      succeeded = (K_7 < Var_34);
      if (succeeded)
      {
        MR_Integer Var_35 = (MR_Integer) 1;
        MR_Integer Var_36 = (C_12 | Z_14);

        Pos_16 = (MR_Integer) ((MR_Unsigned) Var_35 - (MR_Unsigned) Var_36);
      }
      else
      {
        MR_Integer Var_37 = (MR_Integer) 6;

        succeeded = (K_7 < Var_37);
        if (succeeded)
        {
          MR_Integer Var_38 = (MR_Integer) 1;

          Pos_16 = (MR_Integer) ((MR_Unsigned) Var_38 - (MR_Unsigned) C_12);
        }
        else
        {
          MR_Integer Var_39 = (MR_Integer) 8;

          succeeded = (K_7 < Var_39);
          if (succeeded)
          {
            MR_Integer Var_40 = (MR_Integer) 1;

            Pos_16 = (MR_Integer) ((MR_Unsigned) Var_40 - (MR_Unsigned) Z_14);
          }
          else
          {
            MR_Integer Var_41 = (MR_Integer) 10;

            succeeded = (K_7 < Var_41);
            if (succeeded)
            {
              MR_Integer Var_42 = (MR_Integer) 1;

              Pos_16 = (MR_Integer) ((MR_Unsigned) Var_42 - (MR_Unsigned) V_13);
            }
            else
            {
              MR_Integer Var_43 = (MR_Integer) 12;

              succeeded = (K_7 < Var_43);
              if (succeeded)
              {
                MR_Integer Var_44 = (MR_Integer) 1;

                Pos_16 = (MR_Integer) ((MR_Unsigned) Var_44 - (MR_Unsigned) N_15);
              }
              else
              {
                MR_Integer Var_45 = (MR_Integer) 14;

                succeeded = (K_7 < Var_45);
                if (succeeded)
                {
                  MR_Integer Var_46 = (MR_Integer) 1;
                  MR_Integer Var_47 = (N_15 ^ V_13);

                  Pos_16 = (MR_Integer) ((MR_Unsigned) Var_46 - (MR_Unsigned) Var_47);
                }
                else
                {
                  MR_Integer Var_48 = (MR_Integer) 1;
                  MR_Integer Var_49;
                  MR_Integer Var_50 = (N_15 ^ V_13);

                  Var_49 = (Z_14 | Var_50);
                  Pos_16 = (MR_Integer) ((MR_Unsigned) Var_48 - (MR_Unsigned) Var_49);
                }
              }
            }
          }
        }
      }
      Var_52 = (MR_Integer) 1;
      Var_51 = (K_7 & Var_52);
      *T_8 = (Pos_16 ^ Var_51);
    }
  }
}

static void MR_CALL 
mercury_drive__mathflags_9_p_0(
  MR_Integer Cpu_10,
  MR_Integer Sub_11,
  MR_Integer S_12,
  MR_Integer A0_13,
  MR_Integer B0_14,
  MR_Integer V_15,
  MR_Integer X_16)
{
  {
    MR_bool succeeded = (Cpu_10 == (MR_Integer) 0);
    MR_Integer Base_18;
    MR_Integer A_19;
    MR_Integer B_20;
    MR_Integer C_21;
    MR_Integer O_22;
    MR_Integer OV_23;
    MR_Integer F_24;
    MR_Integer XF_25;
    MR_Integer Var_28;
    MR_Integer Var_29;
    MR_Integer Var_39;
    MR_Integer Var_41;
    MR_Integer Var_44;
    MR_Integer Var_45;
    MR_Integer Var_47;
    MR_Integer Var_48;
    MR_Integer Var_49;
    MR_Integer Var_50;
    MR_Integer Var_51;
    MR_Integer Var_52;
    MR_Integer Var_53;
    MR_Integer Var_37;
    MR_Integer Var_38;

    if (succeeded)
      Base_18 = (MR_Integer) 0;
    else
      Base_18 = (MR_Integer) 299008;
    Var_28 = mercury_drive__mask_1_f_0(S_12);
    A_19 = (A0_13 & Var_28);
    Var_29 = mercury_drive__mask_1_f_0(S_12);
    B_20 = (B0_14 & Var_29);
    succeeded = (Sub_11 == (MR_Integer) 1);
    if (succeeded)
    {
      MR_Integer Var_30;
      MR_Integer Var_31;

      succeeded = (B_20 > A_19);
      if (succeeded)
        C_21 = (MR_Integer) 1;
      else
        C_21 = (MR_Integer) 0;
      Var_30 = (A_19 ^ B_20);
      Var_31 = (A_19 ^ V_15);
      O_22 = (Var_30 & Var_31);
    }
    else
    {
      MR_Integer Var_34;
      MR_Integer Var_35;
      MR_Integer Var_36;
      MR_Integer Var_32 = (MR_Integer) ((MR_Unsigned) A_19 + (MR_Unsigned) B_20);
      MR_Integer Var_33;

      Var_33 = mercury_drive__mask_1_f_0(S_12);
      succeeded = (Var_32 > Var_33);
      if (succeeded)
        C_21 = (MR_Integer) 1;
      else
        C_21 = (MR_Integer) 0;
      Var_35 = (A_19 ^ B_20);
      Var_34 = ~(Var_35);
      Var_36 = (A_19 ^ V_15);
      O_22 = (Var_34 & Var_36);
    }
    Var_38 = mercury_drive__signbit_1_f_0(S_12);
    Var_37 = (O_22 & Var_38);
    succeeded = (Var_37 != (MR_Integer) 0);
    if (succeeded)
      OV_23 = (MR_Integer) 2;
    else
      OV_23 = (MR_Integer) 0;
    Var_41 = (MR_Integer) 17;
    Var_39 = (MR_Integer) ((MR_Unsigned) Base_18 + (MR_Unsigned) Var_41);
{
#define MR_PROC_LABEL mercury_drive__mathflags_9_p_0

	MR_Integer I;
	MR_Integer V;
	MR_Word IO0;
	MR_Word IO;

	I = Var_39 ;
	IO0 = (MR_Word)(MR_Integer) 0 ;
		{
V = md_cells[(unsigned) I]; IO = IO0;

		;}
#undef MR_PROC_LABEL
	 F_24  = V;
}
    succeeded = (X_16 == (MR_Integer) 1);
    if (succeeded)
    {
      MR_Integer Var_42 = (MR_Integer) 4;

      XF_25 = (C_21 << Var_42);
    }
    else
    {
      MR_Integer Var_43 = (MR_Integer) 16;

      XF_25 = (F_24 & Var_43);
    }
    Var_47 = (MR_Integer) 17;
    Var_44 = (MR_Integer) ((MR_Unsigned) Base_18 + (MR_Unsigned) Var_47);
    Var_52 = (MR_Integer) 65504;
    Var_51 = (F_24 & Var_52);
    Var_50 = (Var_51 | XF_25);
    Var_53 = mercury_drive__nz_2_f_0(S_12, V_15);
    Var_49 = (Var_50 | Var_53);
    Var_48 = (Var_49 | OV_23);
    Var_45 = (Var_48 | C_21);
{
#define MR_PROC_LABEL mercury_drive__mathflags_9_p_0

	MR_Integer I;
	MR_Integer V;
	MR_Word IO0;
	MR_Word IO;

	I = Var_44 ;
	V = Var_45 ;
	IO0 = (MR_Word)(MR_Integer) 0 ;
		{
md_cells[(unsigned) I] = (unsigned) V; IO = IO0;

		;}
#undef MR_PROC_LABEL
}
  }
}

static void MR_CALL 
mercury_drive__flags_5_p_0(
  MR_Integer Cpu_6,
  MR_Integer S_7,
  MR_Integer V_8)
{
  {
    MR_bool succeeded = (Cpu_6 == (MR_Integer) 0);
    MR_Integer Base_10;
    MR_Integer F_11;
    MR_Integer Var_14;
    MR_Integer Var_16;
    MR_Integer Var_17;
    MR_Integer Var_18;
    MR_Integer Var_20;
    MR_Integer Var_21;
    MR_Integer Var_22;
    MR_Integer Var_23;

    if (succeeded)
      Base_10 = (MR_Integer) 0;
    else
      Base_10 = (MR_Integer) 299008;
    Var_16 = (MR_Integer) 17;
    Var_14 = (MR_Integer) ((MR_Unsigned) Base_10 + (MR_Unsigned) Var_16);
{
#define MR_PROC_LABEL mercury_drive__flags_5_p_0

	MR_Integer I;
	MR_Integer V;
	MR_Word IO0;
	MR_Word IO;

	I = Var_14 ;
	IO0 = (MR_Word)(MR_Integer) 0 ;
		{
V = md_cells[(unsigned) I]; IO = IO0;

		;}
#undef MR_PROC_LABEL
	 F_11  = V;
}
    Var_20 = (MR_Integer) 17;
    Var_17 = (MR_Integer) ((MR_Unsigned) Base_10 + (MR_Unsigned) Var_20);
    Var_22 = (MR_Integer) 65520;
    Var_21 = (F_11 & Var_22);
    Var_23 = mercury_drive__nz_2_f_0(S_7, V_8);
    Var_18 = (Var_21 | Var_23);
{
#define MR_PROC_LABEL mercury_drive__flags_5_p_0

	MR_Integer I;
	MR_Integer V;
	MR_Word IO0;
	MR_Word IO;

	I = Var_17 ;
	V = Var_18 ;
	IO0 = (MR_Word)(MR_Integer) 0 ;
		{
md_cells[(unsigned) I] = (unsigned) V; IO = IO0;

		;}
#undef MR_PROC_LABEL
}
  }
}

static MR_Integer MR_CALL 
mercury_drive__nz_2_f_0(
  MR_Integer S_4,
  MR_Integer V_5)
{
  {
    MR_bool succeeded;
    MR_Integer HeadVar__3_3;
    MR_Integer Var_6;
    MR_Integer Var_7;

    Var_7 = mercury_drive__mask_1_f_0(S_4);
    Var_6 = (V_5 & Var_7);
    succeeded = (Var_6 == (MR_Integer) 0);
    if (succeeded)
      HeadVar__3_3 = (MR_Integer) 4;
    else
    {
      MR_Integer Var_8;
      MR_Integer Var_9;

      Var_9 = mercury_drive__signbit_1_f_0(S_4);
      Var_8 = (V_5 & Var_9);
      succeeded = (Var_8 != (MR_Integer) 0);
      if (succeeded)
        HeadVar__3_3 = (MR_Integer) 8;
      else
        HeadVar__3_3 = (MR_Integer) 0;
    }
    return HeadVar__3_3;
  }
}

static void MR_CALL 
mercury_drive__operand_7_p_0(
  MR_Integer Cpu_8,
  MR_Integer O_9,
  MR_Integer S_10,
  MR_Integer * E_11,
  MR_Integer * V_12)
{
  {
    MR_Integer Var_16;
    MR_Integer Var_17;
    MR_Integer Var_19;
    MR_Integer Var_20 = (MR_Integer) 3;
    MR_Integer Var_21;
    MR_Integer Var_22;

    Var_19 = (O_9 >> Var_20);
    Var_21 = (MR_Integer) 7;
    Var_16 = (Var_19 & Var_21);
    Var_22 = (MR_Integer) 7;
    Var_17 = (O_9 & Var_22);
    mercury_drive__ea_7_p_0(Cpu_8, Var_16, Var_17, S_10, E_11);
    mercury_drive__src_6_p_0(Cpu_8, *E_11, S_10, V_12);
  }
}

static void MR_CALL 
mercury_drive__dst_6_p_0(
  MR_Integer Cpu_7,
  MR_Integer E_8,
  MR_Integer S_9,
  MR_Integer V_10)
{
  {
    MR_bool succeeded;
    MR_Integer Var_16 = (MR_Integer) 16777216;

    succeeded = (E_8 >= Var_16);
    if (succeeded)
    {
      MR_Integer R_12;
      MR_Integer T_13;
      MR_Integer Var_17;
      MR_Integer Var_18;
      MR_Integer Var_19;
      MR_Integer Var_21;
      MR_Integer Var_23;
      MR_Integer Var_24;
      MR_Integer Var_25;
      MR_Integer Var_26;
      MR_Integer Var_27;

      succeeded = (Cpu_7 == (MR_Integer) 0);
      if (succeeded)
        Var_18 = (MR_Integer) 0;
      else
        Var_18 = (MR_Integer) 299008;
      Var_17 = (MR_Integer) ((MR_Unsigned) Var_18 + (MR_Unsigned) E_8);
      Var_19 = (MR_Integer) 16777216;
      R_12 = (MR_Integer) ((MR_Unsigned) Var_17 - (MR_Unsigned) Var_19);
{
#define MR_PROC_LABEL mercury_drive__dst_6_p_0

	MR_Integer I;
	MR_Integer V;
	MR_Word IO0;
	MR_Word IO;

	I = R_12 ;
	IO0 = (MR_Word)(MR_Integer) 0 ;
		{
V = md_cells[(unsigned) I]; IO = IO0;

		;}
#undef MR_PROC_LABEL
	 T_13  = V;
}
      Var_25 = mercury_drive__mask_1_f_0(S_9);
      Var_24 = ~(Var_25);
      Var_23 = (T_13 & Var_24);
      Var_27 = mercury_drive__mask_1_f_0(S_9);
      Var_26 = (V_10 & Var_27);
      Var_21 = (Var_23 | Var_26);
{
#define MR_PROC_LABEL mercury_drive__dst_6_p_0

	MR_Integer I;
	MR_Integer V;
	MR_Word IO0;
	MR_Word IO;

	I = R_12 ;
	V = Var_21 ;
	IO0 = (MR_Word)(MR_Integer) 0 ;
		{
md_cells[(unsigned) I] = (unsigned) V; IO = IO0;

		;}
#undef MR_PROC_LABEL
}
    }
    else
    {
      succeeded = (Cpu_7 == (MR_Integer) 0);
      if (succeeded)
        mercury_drive__bus_write_5_p_0(E_8, S_9, V_10);
      else
        mercury_drive__sub_write_5_p_0(E_8, S_9, V_10);
    }
  }
}

static void MR_CALL 
mercury_drive__sub_write_5_p_0(
  MR_Integer A0_6,
  MR_Integer S_7,
  MR_Integer V0_8)
{
  while (MR_TRUE)
  {
    MR_bool succeeded;
    MR_Integer A_10;
    MR_Integer V_11;
    MR_Integer Var_18 = (MR_Integer) 16777215;
    MR_Integer Var_19;

    // setup for model_det tailcalls optimized into a loop
    ;
    A_10 = (A0_6 & Var_18);
    Var_19 = mercury_drive__mask_1_f_0(S_7);
    V_11 = (V0_8 & Var_19);
    succeeded = (S_7 == (MR_Integer) 4);
    if (succeeded)
    {
      MR_Integer Var_20 = (MR_Integer) 2;
      MR_Integer Var_21;
      MR_Integer Var_23 = (MR_Integer) 16;
      MR_Integer Var_24;
      MR_Integer Var_25;
      MR_Integer Var_27;
      MR_Integer next_value_of_A0_6;
      MR_Integer next_value_of_S_7;
      MR_Integer next_value_of_V0_8;

      Var_21 = (V_11 >> Var_23);
      mercury_drive__sub_write_5_p_0(A_10, Var_20, Var_21);
      Var_27 = (MR_Integer) 2;
      Var_24 = (MR_Integer) ((MR_Unsigned) A_10 + (MR_Unsigned) Var_27);
      Var_25 = (MR_Integer) 2;
      // direct tailcall eliminated
      ;
      next_value_of_A0_6 = Var_24;
      next_value_of_S_7 = Var_25;
      next_value_of_V0_8 = V_11;
      A0_6 = next_value_of_A0_6;
      S_7 = next_value_of_S_7;
      V0_8 = next_value_of_V0_8;
      continue;
    }
    else
    {
      MR_Integer Var_28 = (MR_Integer) 524288;

      succeeded = (A_10 < Var_28);
      if (succeeded)
      {
        succeeded = (S_7 == (MR_Integer) 1);
        if (succeeded)
        {
          MR_Integer Var_29;
          MR_Integer Var_31 = (MR_Integer) 303104;

          Var_29 = (MR_Integer) ((MR_Unsigned) Var_31 + (MR_Unsigned) A_10);
{
#define MR_PROC_LABEL mercury_drive__sub_write_5_p_0

	MR_Integer I;
	MR_Integer V;
	MR_Word IO0;
	MR_Word IO;

	I = Var_29 ;
	V = V_11 ;
	IO0 = (MR_Word)(MR_Integer) 0 ;
		{
md_cells[(unsigned) I] = (unsigned) V; IO = IO0;

		;}
#undef MR_PROC_LABEL
}
        }
        else
        {
          MR_Integer Var_32;
          MR_Integer Var_33;
          MR_Integer Var_35 = (MR_Integer) 303104;
          MR_Integer Var_36;
          MR_Integer Var_37;
          MR_Integer Var_38;
          MR_Integer Var_40;
          MR_Integer Var_41;
          MR_Integer Var_42;
          MR_Integer Var_43;
          MR_Integer Var_44;
          MR_Integer Var_45;

          Var_32 = (MR_Integer) ((MR_Unsigned) Var_35 + (MR_Unsigned) A_10);
          Var_36 = (MR_Integer) 8;
          Var_33 = (V_11 >> Var_36);
{
#define MR_PROC_LABEL mercury_drive__sub_write_5_p_0

	MR_Integer I;
	MR_Integer V;
	MR_Word IO0;
	MR_Word IO;

	I = Var_32 ;
	V = Var_33 ;
	IO0 = (MR_Word)(MR_Integer) 0 ;
		{
md_cells[(unsigned) I] = (unsigned) V; IO = IO0;

		;}
#undef MR_PROC_LABEL
}
          Var_40 = (MR_Integer) 303104;
          Var_43 = (MR_Integer) 1;
          Var_42 = (MR_Integer) ((MR_Unsigned) A_10 + (MR_Unsigned) Var_43);
          Var_44 = (MR_Integer) 524287;
          Var_41 = (Var_42 & Var_44);
          Var_37 = (MR_Integer) ((MR_Unsigned) Var_40 + (MR_Unsigned) Var_41);
          Var_45 = (MR_Integer) 255;
          Var_38 = (V_11 & Var_45);
{
#define MR_PROC_LABEL mercury_drive__sub_write_5_p_0

	MR_Integer I;
	MR_Integer V;
	MR_Word IO0;
	MR_Word IO;

	I = Var_37 ;
	V = Var_38 ;
	IO0 = (MR_Word)(MR_Integer) 0 ;
		{
md_cells[(unsigned) I] = (unsigned) V; IO = IO0;

		;}
#undef MR_PROC_LABEL
}
        }
      }
      else
      {
        MR_Integer Var_46 = (MR_Integer) 524288;
        MR_Integer Var_47;

        succeeded = (A_10 >= Var_46);
        if (succeeded)
        {
          Var_47 = (MR_Integer) 917504;
          succeeded = (A_10 < Var_47);
        }
        if (succeeded)
        {
          MR_Integer Mem_12;
          MR_Integer Mode_13;
          MR_Integer Ret_14;
          MR_Integer Off_15;
          MR_Integer Var_48;
          MR_Integer Var_50 = (MR_Integer) 299008;
          MR_Integer Var_51 = (MR_Integer) 61;
          MR_Integer Var_52;
          MR_Integer Var_53;
          MR_Integer Var_54;
          MR_Integer Var_55;
          MR_Integer Var_56;

          Var_48 = (MR_Integer) ((MR_Unsigned) Var_50 + (MR_Unsigned) Var_51);
{
#define MR_PROC_LABEL mercury_drive__sub_write_5_p_0

	MR_Integer I;
	MR_Integer V;
	MR_Word IO0;
	MR_Word IO;

	I = Var_48 ;
	IO0 = (MR_Word)(MR_Integer) 0 ;
		{
V = md_cells[(unsigned) I]; IO = IO0;

		;}
#undef MR_PROC_LABEL
	 Mem_12  = V;
}
          Var_53 = (MR_Integer) 2;
          Var_52 = (Mem_12 >> Var_53);
          Var_54 = (MR_Integer) 1;
          Mode_13 = (Var_52 & Var_54);
          Var_55 = (MR_Integer) 1;
          Ret_14 = (Mem_12 & Var_55);
          succeeded = (Mode_13 == (MR_Integer) 0);
          if (succeeded)
          {
            Var_56 = (MR_Integer) 786432;
            succeeded = (A_10 < Var_56);
          }
          if (succeeded)
          {
            MR_Integer Var_57 = (MR_Integer) 262143;

            Off_15 = (A_10 & Var_57);
          }
          else
          {
            MR_Integer Var_58;
            MR_Integer Var_59;
            MR_Integer Var_60 = (MR_Integer) 17;
            MR_Integer Var_61;
            MR_Integer Var_62;
            MR_Integer Var_63;

            Var_59 = (Ret_14 << Var_60);
            Var_62 = (MR_Integer) 131071;
            Var_61 = (A_10 & Var_62);
            Var_58 = (Var_59 | Var_61);
            Var_63 = (MR_Integer) 262143;
            Off_15 = (Var_58 & Var_63);
          }
          succeeded = (S_7 == (MR_Integer) 1);
          if (succeeded)
          {
            MR_Integer Var_64;
            MR_Integer Var_66 = (MR_Integer) 827392;

            Var_64 = (MR_Integer) ((MR_Unsigned) Var_66 + (MR_Unsigned) Off_15);
{
#define MR_PROC_LABEL mercury_drive__sub_write_5_p_0

	MR_Integer I;
	MR_Integer V;
	MR_Word IO0;
	MR_Word IO;

	I = Var_64 ;
	V = V_11 ;
	IO0 = (MR_Word)(MR_Integer) 0 ;
		{
md_cells[(unsigned) I] = (unsigned) V; IO = IO0;

		;}
#undef MR_PROC_LABEL
}
          }
          else
          {
            MR_Integer Var_67;
            MR_Integer Var_68;
            MR_Integer Var_70 = (MR_Integer) 827392;
            MR_Integer Var_71;
            MR_Integer Var_72;
            MR_Integer Var_73;
            MR_Integer Var_75;
            MR_Integer Var_76;
            MR_Integer Var_77;
            MR_Integer Var_78;
            MR_Integer Var_79;
            MR_Integer Var_80;

            Var_67 = (MR_Integer) ((MR_Unsigned) Var_70 + (MR_Unsigned) Off_15);
            Var_71 = (MR_Integer) 8;
            Var_68 = (V_11 >> Var_71);
{
#define MR_PROC_LABEL mercury_drive__sub_write_5_p_0

	MR_Integer I;
	MR_Integer V;
	MR_Word IO0;
	MR_Word IO;

	I = Var_67 ;
	V = Var_68 ;
	IO0 = (MR_Word)(MR_Integer) 0 ;
		{
md_cells[(unsigned) I] = (unsigned) V; IO = IO0;

		;}
#undef MR_PROC_LABEL
}
            Var_75 = (MR_Integer) 827392;
            Var_78 = (MR_Integer) 1;
            Var_77 = (MR_Integer) ((MR_Unsigned) Off_15 + (MR_Unsigned) Var_78);
            Var_79 = (MR_Integer) 262143;
            Var_76 = (Var_77 & Var_79);
            Var_72 = (MR_Integer) ((MR_Unsigned) Var_75 + (MR_Unsigned) Var_76);
            Var_80 = (MR_Integer) 255;
            Var_73 = (V_11 & Var_80);
{
#define MR_PROC_LABEL mercury_drive__sub_write_5_p_0

	MR_Integer I;
	MR_Integer V;
	MR_Word IO0;
	MR_Word IO;

	I = Var_72 ;
	V = Var_73 ;
	IO0 = (MR_Word)(MR_Integer) 0 ;
		{
md_cells[(unsigned) I] = (unsigned) V; IO = IO0;

		;}
#undef MR_PROC_LABEL
}
          }
        }
        else
        {
          MR_Integer Var_81 = (MR_Integer) 16711680;
          MR_Integer Var_82;

          succeeded = (A_10 >= Var_81);
          if (succeeded)
          {
            Var_82 = (MR_Integer) 16728064;
            succeeded = (A_10 < Var_82);
          }
          if (succeeded)
            mercury_drive__rf_write_5_p_0(A_10, S_7, V_11);
          else
          {
            MR_Integer Var_84 = (MR_Integer) 16744448;
            MR_Integer Var_85;

            succeeded = (A_10 >= Var_84);
            if (succeeded)
            {
              Var_85 = (MR_Integer) 16744576;
              succeeded = (A_10 < Var_85);
            }
            if (succeeded)
              mercury_drive__cd_ga_sub_write_5_p_0(A_10, S_7, V_11);
          }
        }
      }
    }
    break;
  }
}

static void MR_CALL 
mercury_drive__rf_write_5_p_0(
  MR_Integer A_6,
  MR_Integer S_7,
  MR_Integer V0_8)
{
  while (MR_TRUE)
  {
    MR_bool succeeded = (S_7 == (MR_Integer) 2);

    // setup for model_det tailcalls optimized into a loop
    ;
    if (succeeded)
    {
      MR_Integer Var_20;
      MR_Integer Var_21;
      MR_Integer Var_22;
      MR_Integer Var_24 = (MR_Integer) 1;
      MR_Integer Var_25;
      MR_Integer next_value_of_A_6;
      MR_Integer next_value_of_S_7;
      MR_Integer next_value_of_V0_8;

      Var_20 = (MR_Integer) ((MR_Unsigned) A_6 + (MR_Unsigned) Var_24);
      Var_21 = (MR_Integer) 1;
      Var_25 = (MR_Integer) 255;
      Var_22 = (V0_8 & Var_25);
      // direct tailcall eliminated
      ;
      next_value_of_A_6 = Var_20;
      next_value_of_S_7 = Var_21;
      next_value_of_V0_8 = Var_22;
      A_6 = next_value_of_A_6;
      S_7 = next_value_of_S_7;
      V0_8 = next_value_of_V0_8;
      continue;
    }
    else
    {
      MR_Integer Var_26;
      MR_Integer Var_27 = (MR_Integer) 1;

      Var_26 = (A_6 & Var_27);
      succeeded = (Var_26 == (MR_Integer) 0);
      if (!(succeeded))
      {
        MR_Integer V_10;
        MR_Integer Var_28 = (MR_Integer) 255;
        MR_Integer Var_29;
        MR_Integer Var_30;

        V_10 = (V0_8 & Var_28);
        Var_29 = (MR_Integer) 16719872;
        succeeded = (A_6 >= Var_29);
        if (succeeded)
        {
          Var_30 = (MR_Integer) 16728064;
          succeeded = (A_6 < Var_30);
        }
        if (succeeded)
        {
          MR_Integer Bank_11;
          MR_Integer Var_31;
          MR_Integer Var_33;
          MR_Integer Var_34;
          MR_Integer Var_35;
          MR_Integer Var_37;
          MR_Integer Var_38;
          MR_Integer Var_39;
          MR_Integer Var_40;
          MR_Integer Var_41;
          MR_Integer Var_42;
          MR_Integer Var_43;
          MR_Integer Var_44;
          MR_Integer Var_45;
          MR_Integer Var_46;

          Var_33 = mercury_drive__rf_0_f_0();
          Var_34 = (MR_Integer) 2;
          Var_31 = (MR_Integer) ((MR_Unsigned) Var_33 + (MR_Unsigned) Var_34);
          mercury_drive__rd_4_p_0(Var_31, &Bank_11);
          Var_37 = mercury_drive__cd_pcm_0_f_0();
          Var_41 = (MR_Integer) 15;
          Var_40 = (Bank_11 & Var_41);
          Var_42 = (MR_Integer) 12;
          Var_39 = (Var_40 << Var_42);
          Var_45 = (MR_Integer) 16719872;
          Var_44 = (MR_Integer) ((MR_Unsigned) A_6 - (MR_Unsigned) Var_45);
          Var_46 = (MR_Integer) 1;
          Var_43 = (Var_44 >> Var_46);
          Var_38 = (MR_Integer) ((MR_Unsigned) Var_39 + (MR_Unsigned) Var_43);
          Var_35 = (MR_Integer) ((MR_Unsigned) Var_37 + (MR_Unsigned) Var_38);
          mercury_drive__wr_4_p_0(Var_35, V_10);
        }
        else
        {
          MR_Integer Reg_12;
          MR_Integer Var_47;
          MR_Integer Var_48 = (MR_Integer) 16711680;
          MR_Integer Var_49;

          Var_47 = (MR_Integer) ((MR_Unsigned) A_6 - (MR_Unsigned) Var_48);
          Var_49 = (MR_Integer) 1;
          Reg_12 = (Var_47 >> Var_49);
          succeeded = (Reg_12 == (MR_Integer) 7);
          if (succeeded)
          {
            MR_Integer Var_50;
            MR_Integer Var_52;
            MR_Integer Var_53;
            MR_Integer Var_54;
            MR_Integer Var_55;

            Var_52 = mercury_drive__rf_0_f_0();
            Var_53 = (MR_Integer) 0;
            Var_50 = (MR_Integer) ((MR_Unsigned) Var_52 + (MR_Unsigned) Var_53);
            mercury_drive__wr_4_p_0(Var_50, V_10);
            Var_55 = (MR_Integer) 64;
            Var_54 = (V_10 & Var_55);
            succeeded = (Var_54 == (MR_Integer) 0);
            if (succeeded)
            {
              MR_Integer Var_56;
              MR_Integer Var_57;
              MR_Integer Var_59;
              MR_Integer Var_60;
              MR_Integer Var_61;

              Var_59 = mercury_drive__rf_0_f_0();
              Var_60 = (MR_Integer) 2;
              Var_56 = (MR_Integer) ((MR_Unsigned) Var_59 + (MR_Unsigned) Var_60);
              Var_61 = (MR_Integer) 15;
              Var_57 = (V_10 & Var_61);
              mercury_drive__wr_4_p_0(Var_56, Var_57);
            }
          }
          else
          {
            succeeded = (Reg_12 == (MR_Integer) 8);
            if (succeeded)
            {
              MR_Integer OldMask_13;
              MR_Integer Var_62;
              MR_Integer Var_64;
              MR_Integer Var_65;
              MR_Integer Var_66;
              MR_Integer Var_68;
              MR_Integer Var_69;
              MR_Integer Var_70;

              Var_64 = mercury_drive__rf_0_f_0();
              Var_65 = (MR_Integer) 1;
              Var_62 = (MR_Integer) ((MR_Unsigned) Var_64 + (MR_Unsigned) Var_65);
              mercury_drive__rd_4_p_0(Var_62, &OldMask_13);
              Var_68 = mercury_drive__rf_0_f_0();
              Var_69 = (MR_Integer) 1;
              Var_66 = (MR_Integer) ((MR_Unsigned) Var_68 + (MR_Unsigned) Var_69);
              mercury_drive__wr_4_p_0(Var_66, V_10);
              Var_70 = (MR_Integer) 0;
              mercury_drive__rf_keyon_5_p_0(Var_70, OldMask_13, V_10);
            }
            else
            {
              MR_Integer Var_72 = (MR_Integer) 7;

              succeeded = (Reg_12 < Var_72);
              if (succeeded)
              {
                MR_Integer Ctl_14;
                MR_Integer Ch_15;
                MR_Integer Base_16;
                MR_Integer Var_73;
                MR_Integer Var_75;
                MR_Integer Var_76;
                MR_Integer Var_77;
                MR_Integer Var_78;
                MR_Integer Var_79;
                MR_Integer Var_80;
                MR_Integer Var_81;
                MR_Integer Var_82;

                Var_75 = mercury_drive__rf_0_f_0();
                Var_76 = (MR_Integer) 0;
                Var_73 = (MR_Integer) ((MR_Unsigned) Var_75 + (MR_Unsigned) Var_76);
                mercury_drive__rd_4_p_0(Var_73, &Ctl_14);
                Var_77 = (MR_Integer) 7;
                Ch_15 = (Ctl_14 & Var_77);
                Var_79 = mercury_drive__rf_0_f_0();
                Var_80 = (MR_Integer) 16;
                Var_78 = (MR_Integer) ((MR_Unsigned) Var_79 + (MR_Unsigned) Var_80);
                Var_82 = (MR_Integer) 8;
                Var_81 = (MR_Integer) ((MR_Unsigned) Ch_15 * (MR_Unsigned) Var_82);
                Base_16 = (MR_Integer) ((MR_Unsigned) Var_78 + (MR_Unsigned) Var_81);
                succeeded = (Reg_12 == (MR_Integer) 0);
                if (succeeded)
                {
                  MR_Integer Var_83;
                  MR_Integer Var_85 = (MR_Integer) 0;

                  Var_83 = (MR_Integer) ((MR_Unsigned) Base_16 + (MR_Unsigned) Var_85);
                  mercury_drive__wr_4_p_0(Var_83, V_10);
                }
                else
                {
                  succeeded = (Reg_12 == (MR_Integer) 1);
                  if (succeeded)
                  {
                    MR_Integer Var_86;
                    MR_Integer Var_88 = (MR_Integer) 1;

                    Var_86 = (MR_Integer) ((MR_Unsigned) Base_16 + (MR_Unsigned) Var_88);
                    mercury_drive__wr_4_p_0(Var_86, V_10);
                  }
                  else
                  {
                    succeeded = (Reg_12 == (MR_Integer) 2);
                    if (succeeded)
                    {
                      MR_Integer Old_17;
                      MR_Integer Var_89;
                      MR_Integer Var_91 = (MR_Integer) 2;
                      MR_Integer Var_92;
                      MR_Integer Var_93;
                      MR_Integer Var_95;
                      MR_Integer Var_96;
                      MR_Integer Var_97;

                      Var_89 = (MR_Integer) ((MR_Unsigned) Base_16 + (MR_Unsigned) Var_91);
                      mercury_drive__rd_4_p_0(Var_89, &Old_17);
                      Var_95 = (MR_Integer) 2;
                      Var_92 = (MR_Integer) ((MR_Unsigned) Base_16 + (MR_Unsigned) Var_95);
                      Var_97 = (MR_Integer) 65280;
                      Var_96 = (Old_17 & Var_97);
                      Var_93 = (Var_96 | V_10);
                      mercury_drive__wr_4_p_0(Var_92, Var_93);
                    }
                    else
                    {
                      succeeded = (Reg_12 == (MR_Integer) 3);
                      if (succeeded)
                      {
                        MR_Integer Var_98;
                        MR_Integer Var_100 = (MR_Integer) 2;
                        MR_Integer Var_101;
                        MR_Integer Var_102;
                        MR_Integer Var_104;
                        MR_Integer Var_105;
                        MR_Integer Var_106;
                        MR_Integer Var_107;
                        MR_Integer Var_108;
                        MR_Integer Old_137;

                        Var_98 = (MR_Integer) ((MR_Unsigned) Base_16 + (MR_Unsigned) Var_100);
                        mercury_drive__rd_4_p_0(Var_98, &Old_137);
                        Var_104 = (MR_Integer) 2;
                        Var_101 = (MR_Integer) ((MR_Unsigned) Base_16 + (MR_Unsigned) Var_104);
                        Var_106 = (MR_Integer) 255;
                        Var_105 = (Old_137 & Var_106);
                        Var_108 = (MR_Integer) 8;
                        Var_107 = (V_10 << Var_108);
                        Var_102 = (Var_105 | Var_107);
                        mercury_drive__wr_4_p_0(Var_101, Var_102);
                      }
                      else
                      {
                        succeeded = (Reg_12 == (MR_Integer) 4);
                        if (succeeded)
                        {
                          MR_Integer Var_109;
                          MR_Integer Var_111 = (MR_Integer) 3;
                          MR_Integer Var_112;
                          MR_Integer Var_113;
                          MR_Integer Var_115;
                          MR_Integer Var_116;
                          MR_Integer Var_117;
                          MR_Integer Old_138;

                          Var_109 = (MR_Integer) ((MR_Unsigned) Base_16 + (MR_Unsigned) Var_111);
                          mercury_drive__rd_4_p_0(Var_109, &Old_138);
                          Var_115 = (MR_Integer) 3;
                          Var_112 = (MR_Integer) ((MR_Unsigned) Base_16 + (MR_Unsigned) Var_115);
                          Var_117 = (MR_Integer) 65280;
                          Var_116 = (Old_138 & Var_117);
                          Var_113 = (Var_116 | V_10);
                          mercury_drive__wr_4_p_0(Var_112, Var_113);
                        }
                        else
                        {
                          succeeded = (Reg_12 == (MR_Integer) 5);
                          if (succeeded)
                          {
                            MR_Integer Var_118;
                            MR_Integer Var_120 = (MR_Integer) 3;
                            MR_Integer Var_121;
                            MR_Integer Var_122;
                            MR_Integer Var_124;
                            MR_Integer Var_125;
                            MR_Integer Var_126;
                            MR_Integer Var_127;
                            MR_Integer Var_128;
                            MR_Integer Old_139;

                            Var_118 = (MR_Integer) ((MR_Unsigned) Base_16 + (MR_Unsigned) Var_120);
                            mercury_drive__rd_4_p_0(Var_118, &Old_139);
                            Var_124 = (MR_Integer) 3;
                            Var_121 = (MR_Integer) ((MR_Unsigned) Base_16 + (MR_Unsigned) Var_124);
                            Var_126 = (MR_Integer) 255;
                            Var_125 = (Old_139 & Var_126);
                            Var_128 = (MR_Integer) 8;
                            Var_127 = (V_10 << Var_128);
                            Var_122 = (Var_125 | Var_127);
                            mercury_drive__wr_4_p_0(Var_121, Var_122);
                          }
                          else
                          {
                            MR_Integer Var_129;
                            MR_Integer Var_131 = (MR_Integer) 4;
                            MR_Integer Var_132;
                            MR_Integer Var_133;
                            MR_Integer Var_135;
                            MR_Integer Var_136;

                            Var_129 = (MR_Integer) ((MR_Unsigned) Base_16 + (MR_Unsigned) Var_131);
                            mercury_drive__wr_4_p_0(Var_129, V_10);
                            Var_135 = (MR_Integer) 5;
                            Var_132 = (MR_Integer) ((MR_Unsigned) Base_16 + (MR_Unsigned) Var_135);
                            Var_136 = (MR_Integer) 19;
                            Var_133 = (V_10 << Var_136);
                            mercury_drive__wr_4_p_0(Var_132, Var_133);
                          }
                        }
                      }
                    }
                  }
                }
              }
            }
          }
        }
      }
    }
    break;
  }
}

static void MR_CALL 
mercury_drive__rf_keyon_5_p_0(
  MR_Integer Ch_6,
  MR_Integer OldMask_7,
  MR_Integer NewMask_8)
{
  while (MR_TRUE)
  {
    MR_bool succeeded;
    MR_Integer Var_14 = (MR_Integer) 8;

    // setup for model_det tailcalls optimized into a loop
    ;
    succeeded = (Ch_6 < Var_14);
    if (succeeded)
    {
      MR_Integer Bit_10;
      MR_Integer Var_15 = (MR_Integer) 1;
      MR_Integer Var_38;
      MR_Integer Var_40;
      MR_Integer Var_17;
      MR_Integer Var_16;
      MR_Integer next_value_of_Ch_6;

      Bit_10 = mercury__int__f_60_60_2_f_0(Var_15, Ch_6);
      Var_16 = (OldMask_7 & Bit_10);
      succeeded = (Var_16 != (MR_Integer) 0);
      if (succeeded)
      {
        Var_17 = (NewMask_8 & Bit_10);
        succeeded = (Var_17 == (MR_Integer) 0);
      }
      if (succeeded)
      {
        MR_Integer St_11;
        MR_Integer Var_18;
        MR_Integer Var_20;
        MR_Integer Var_21;
        MR_Integer Var_22 = (MR_Integer) 299136;
        MR_Integer Var_23 = (MR_Integer) 16;
        MR_Integer Var_24;
        MR_Integer Var_25;
        MR_Integer Var_26;
        MR_Integer Var_27;
        MR_Integer Var_28;
        MR_Integer Var_30;
        MR_Integer Var_31;
        MR_Integer Var_32;
        MR_Integer Var_33;
        MR_Integer Var_34;
        MR_Integer Var_35;
        MR_Integer Var_36;
        MR_Integer Var_37;

        Var_21 = (MR_Integer) ((MR_Unsigned) Var_22 + (MR_Unsigned) Var_23);
        Var_25 = (MR_Integer) 8;
        Var_24 = (MR_Integer) ((MR_Unsigned) Ch_6 * (MR_Unsigned) Var_25);
        Var_20 = (MR_Integer) ((MR_Unsigned) Var_21 + (MR_Unsigned) Var_24);
        Var_26 = (MR_Integer) 4;
        Var_18 = (MR_Integer) ((MR_Unsigned) Var_20 + (MR_Unsigned) Var_26);
{
#define MR_PROC_LABEL mercury_drive__rf_keyon_5_p_0

	MR_Integer I;
	MR_Integer V;
	MR_Word IO0;
	MR_Word IO;

	I = Var_18 ;
	IO0 = (MR_Word)(MR_Integer) 0 ;
		{
V = md_cells[(unsigned) I]; IO = IO0;

		;}
#undef MR_PROC_LABEL
	 St_11  = V;
}
        Var_32 = (MR_Integer) 299136;
        Var_33 = (MR_Integer) 16;
        Var_31 = (MR_Integer) ((MR_Unsigned) Var_32 + (MR_Unsigned) Var_33);
        Var_35 = (MR_Integer) 8;
        Var_34 = (MR_Integer) ((MR_Unsigned) Ch_6 * (MR_Unsigned) Var_35);
        Var_30 = (MR_Integer) ((MR_Unsigned) Var_31 + (MR_Unsigned) Var_34);
        Var_36 = (MR_Integer) 5;
        Var_27 = (MR_Integer) ((MR_Unsigned) Var_30 + (MR_Unsigned) Var_36);
        Var_37 = (MR_Integer) 19;
        Var_28 = (St_11 << Var_37);
{
#define MR_PROC_LABEL mercury_drive__rf_keyon_5_p_0

	MR_Integer I;
	MR_Integer V;
	MR_Word IO0;
	MR_Word IO;

	I = Var_27 ;
	V = Var_28 ;
	IO0 = (MR_Word)(MR_Integer) 0 ;
		{
md_cells[(unsigned) I] = (unsigned) V; IO = IO0;

		;}
#undef MR_PROC_LABEL
}
      }
      Var_40 = (MR_Integer) 1;
      Var_38 = (MR_Integer) ((MR_Unsigned) Ch_6 + (MR_Unsigned) Var_40);
      // direct tailcall eliminated
      ;
      next_value_of_Ch_6 = Var_38;
      Ch_6 = next_value_of_Ch_6;
      continue;
    }
    break;
  }
}

static void MR_CALL 
mercury_drive__cd_ga_sub_write_5_p_0(
  MR_Integer A_6,
  MR_Integer S_7,
  MR_Integer V_8)
{
  {
    MR_bool succeeded;
    MR_Integer Off_10;
    MR_Integer Var_21 = (MR_Integer) 126;

    Off_10 = (A_6 & Var_21);
    succeeded = (Off_10 == (MR_Integer) 2);
    if (succeeded)
    {
      MR_Integer Var_22;
      MR_Integer Var_23;

      succeeded = (S_7 == (MR_Integer) 1);
      if (succeeded)
      {
        Var_23 = (MR_Integer) 1;
        Var_22 = (A_6 & Var_23);
        succeeded = (Var_22 == (MR_Integer) 0);
      }
      if (!(succeeded))
      {
        MR_Integer OldM_11;
        MR_Integer Mode_12;
        MR_Integer Ret_13;
        MR_Integer Var_24;
        MR_Integer Var_26;
        MR_Integer Var_27;
        MR_Integer Var_28;
        MR_Integer Var_29;

        Var_26 = mercury_drive__cd_0_f_0();
        Var_27 = (MR_Integer) 61;
        Var_24 = (MR_Integer) ((MR_Unsigned) Var_26 + (MR_Unsigned) Var_27);
        mercury_drive__rd_4_p_0(Var_24, &OldM_11);
        Var_28 = (MR_Integer) 4;
        Mode_12 = (V_8 & Var_28);
        Var_29 = (MR_Integer) 1;
        Ret_13 = (V_8 & Var_29);
        succeeded = (Mode_12 == (MR_Integer) 0);
        if (succeeded)
          succeeded = (Ret_13 == (MR_Integer) 1);
        if (succeeded)
        {
          MR_Integer Var_30;
          MR_Integer Var_31;
          MR_Integer Var_33;
          MR_Integer Var_34;
          MR_Integer Var_35;
          MR_Integer Var_36;
          MR_Integer Var_37;

          Var_33 = mercury_drive__cd_0_f_0();
          Var_34 = (MR_Integer) 61;
          Var_30 = (MR_Integer) ((MR_Unsigned) Var_33 + (MR_Unsigned) Var_34);
          Var_36 = (MR_Integer) 192;
          Var_35 = (OldM_11 & Var_36);
          Var_37 = (MR_Integer) 1;
          Var_31 = (Var_35 | Var_37);
          mercury_drive__wr_4_p_0(Var_30, Var_31);
        }
        else
        {
          succeeded = (Mode_12 == (MR_Integer) 4);
          if (succeeded)
          {
            MR_Integer Var_38;
            MR_Integer Var_39;
            MR_Integer Var_41;
            MR_Integer Var_42;
            MR_Integer Var_43;
            MR_Integer Var_44;
            MR_Integer Var_45;
            MR_Integer Var_46;

            Var_41 = mercury_drive__cd_0_f_0();
            Var_42 = (MR_Integer) 61;
            Var_38 = (MR_Integer) ((MR_Unsigned) Var_41 + (MR_Unsigned) Var_42);
            Var_45 = (MR_Integer) 192;
            Var_44 = (OldM_11 & Var_45);
            Var_46 = (MR_Integer) 4;
            Var_43 = (Var_44 | Var_46);
            Var_39 = (Var_43 | Ret_13);
            mercury_drive__wr_4_p_0(Var_38, Var_39);
          }
          else
          {
            MR_Integer Var_47;
            MR_Integer Var_48;
            MR_Integer Var_50;
            MR_Integer Var_51;
            MR_Integer Var_52;
            MR_Integer Var_53;

            Var_50 = mercury_drive__cd_0_f_0();
            Var_51 = (MR_Integer) 61;
            Var_47 = (MR_Integer) ((MR_Unsigned) Var_50 + (MR_Unsigned) Var_51);
            Var_53 = (MR_Integer) 195;
            Var_52 = (OldM_11 & Var_53);
            Var_48 = (Var_52 | Mode_12);
            mercury_drive__wr_4_p_0(Var_47, Var_48);
          }
        }
      }
    }
    else
    {
      succeeded = (Off_10 == (MR_Integer) 12);
      if (succeeded)
      {
        MR_Integer Var_54;
        MR_Integer Var_55;
        MR_Integer Var_57;
        MR_Integer Var_58;

        Var_57 = mercury_drive__cd_0_f_0();
        Var_58 = (MR_Integer) 83;
        Var_54 = (MR_Integer) ((MR_Unsigned) Var_57 + (MR_Unsigned) Var_58);
        Var_55 = (MR_Integer) 0;
        mercury_drive__wr_4_p_0(Var_54, Var_55);
      }
      else
      {
        succeeded = (Off_10 == (MR_Integer) 14);
        if (succeeded)
        {
          MR_Integer CF_14;
          MR_Integer F_15;
          MR_Integer Var_59;
          MR_Integer Var_61;
          MR_Integer Var_62;
          MR_Integer Var_66;
          MR_Integer Var_67;
          MR_Integer Var_69;
          MR_Integer Var_70;
          MR_Integer Var_71;
          MR_Integer Var_72;
          MR_Integer Var_73;
          MR_Integer Var_74;
          MR_Integer Var_63;
          MR_Integer Var_64;

          Var_61 = mercury_drive__cd_0_f_0();
          Var_62 = (MR_Integer) 63;
          Var_59 = (MR_Integer) ((MR_Unsigned) Var_61 + (MR_Unsigned) Var_62);
          mercury_drive__rd_4_p_0(Var_59, &CF_14);
          succeeded = (S_7 == (MR_Integer) 1);
          if (succeeded)
          {
            Var_64 = (MR_Integer) 1;
            Var_63 = (A_6 & Var_64);
            succeeded = (Var_63 == (MR_Integer) 0);
          }
          if (succeeded)
            F_15 = V_8;
          else
          {
            MR_Integer Var_65 = (MR_Integer) 255;

            F_15 = (V_8 & Var_65);
          }
          Var_69 = mercury_drive__cd_0_f_0();
          Var_70 = (MR_Integer) 63;
          Var_66 = (MR_Integer) ((MR_Unsigned) Var_69 + (MR_Unsigned) Var_70);
          Var_72 = (MR_Integer) 65280;
          Var_71 = (CF_14 & Var_72);
          Var_74 = (MR_Integer) 255;
          Var_73 = (F_15 & Var_74);
          Var_67 = (Var_71 | Var_73);
          mercury_drive__wr_4_p_0(Var_66, Var_67);
        }
        else
        {
          MR_Integer Var_75 = (MR_Integer) 32;
          MR_Integer Var_76;

          succeeded = (Off_10 >= Var_75);
          if (succeeded)
          {
            Var_76 = (MR_Integer) 48;
            succeeded = (Off_10 < Var_76);
          }
          if (succeeded)
          {
            MR_Integer Idx_16;
            MR_Integer Var_77 = (MR_Integer) 72;
            MR_Integer Var_78;
            MR_Integer Var_79;
            MR_Integer Var_80 = (MR_Integer) 32;
            MR_Integer Var_81;

            Var_79 = (MR_Integer) ((MR_Unsigned) Off_10 - (MR_Unsigned) Var_80);
            Var_81 = (MR_Integer) 1;
            Var_78 = (Var_79 >> Var_81);
            Idx_16 = (MR_Integer) ((MR_Unsigned) Var_77 + (MR_Unsigned) Var_78);
            succeeded = (S_7 == (MR_Integer) 2);
            if (succeeded)
            {
              MR_Integer Var_82;
              MR_Integer Var_84;

              Var_84 = mercury_drive__cd_0_f_0();
              Var_82 = (MR_Integer) ((MR_Unsigned) Var_84 + (MR_Unsigned) Idx_16);
              mercury_drive__wr_4_p_0(Var_82, V_8);
            }
            else
            {
              MR_Integer Old_17;
              MR_Integer Var_85;
              MR_Integer Var_87;
              MR_Integer Var_88;
              MR_Integer Var_89;

              Var_87 = mercury_drive__cd_0_f_0();
              Var_85 = (MR_Integer) ((MR_Unsigned) Var_87 + (MR_Unsigned) Idx_16);
              mercury_drive__rd_4_p_0(Var_85, &Old_17);
              Var_89 = (MR_Integer) 1;
              Var_88 = (A_6 & Var_89);
              succeeded = (Var_88 == (MR_Integer) 0);
              if (succeeded)
              {
                MR_Integer Var_90;
                MR_Integer Var_91;
                MR_Integer Var_93;
                MR_Integer Var_94;
                MR_Integer Var_95;
                MR_Integer Var_96;
                MR_Integer Var_97;

                Var_93 = mercury_drive__cd_0_f_0();
                Var_90 = (MR_Integer) ((MR_Unsigned) Var_93 + (MR_Unsigned) Idx_16);
                Var_95 = (MR_Integer) 255;
                Var_94 = (Old_17 & Var_95);
                Var_97 = (MR_Integer) 8;
                Var_96 = (V_8 << Var_97);
                Var_91 = (Var_94 | Var_96);
                mercury_drive__wr_4_p_0(Var_90, Var_91);
              }
              else
              {
                MR_Integer Var_98;
                MR_Integer Var_99;
                MR_Integer Var_101;
                MR_Integer Var_102;
                MR_Integer Var_103;

                Var_101 = mercury_drive__cd_0_f_0();
                Var_98 = (MR_Integer) ((MR_Unsigned) Var_101 + (MR_Unsigned) Idx_16);
                Var_103 = (MR_Integer) 65280;
                Var_102 = (Old_17 & Var_103);
                Var_99 = (Var_102 | V_8);
                mercury_drive__wr_4_p_0(Var_98, Var_99);
              }
            }
          }
          else
          {
            succeeded = (Off_10 == (MR_Integer) 48);
            if (succeeded)
            {
              MR_Integer T_18;
              MR_Integer Var_104 = (MR_Integer) 255;
              MR_Integer Var_105;
              MR_Integer Var_107;
              MR_Integer Var_108;
              MR_Integer Var_109;
              MR_Integer Var_111;
              MR_Integer Var_112;

              T_18 = (V_8 & Var_104);
              Var_107 = mercury_drive__cd_0_f_0();
              Var_108 = (MR_Integer) 80;
              Var_105 = (MR_Integer) ((MR_Unsigned) Var_107 + (MR_Unsigned) Var_108);
              mercury_drive__wr_4_p_0(Var_105, T_18);
              Var_111 = mercury_drive__cd_0_f_0();
              Var_112 = (MR_Integer) 81;
              Var_109 = (MR_Integer) ((MR_Unsigned) Var_111 + (MR_Unsigned) Var_112);
              mercury_drive__wr_4_p_0(Var_109, T_18);
            }
            else
            {
              succeeded = (Off_10 == (MR_Integer) 50);
              if (succeeded)
              {
                MR_Integer Var_113;
                MR_Integer Var_114;
                MR_Integer Var_116;
                MR_Integer Var_117;
                MR_Integer Var_118;

                Var_116 = mercury_drive__cd_0_f_0();
                Var_117 = (MR_Integer) 82;
                Var_113 = (MR_Integer) ((MR_Unsigned) Var_116 + (MR_Unsigned) Var_117);
                Var_118 = (MR_Integer) 255;
                Var_114 = (V_8 & Var_118);
                mercury_drive__wr_4_p_0(Var_113, Var_114);
              }
              else
              {
                succeeded = (Off_10 == (MR_Integer) 64);
                if (succeeded)
                {
                  MR_Integer Var_119;
                  MR_Integer Var_121;
                  MR_Integer Var_122;

                  Var_121 = mercury_drive__cd_0_f_0();
                  Var_122 = (MR_Integer) 84;
                  Var_119 = (MR_Integer) ((MR_Unsigned) Var_121 + (MR_Unsigned) Var_122);
                  mercury_drive__wr_4_p_0(Var_119, V_8);
                }
                else
                {
                  succeeded = (Off_10 == (MR_Integer) 66);
                  if (succeeded)
                  {
                    MR_Integer Var_123;
                    MR_Integer Var_125;
                    MR_Integer Var_126;

                    Var_125 = mercury_drive__cd_0_f_0();
                    Var_126 = (MR_Integer) 85;
                    Var_123 = (MR_Integer) ((MR_Unsigned) Var_125 + (MR_Unsigned) Var_126);
                    mercury_drive__wr_4_p_0(Var_123, V_8);
                  }
                  else
                  {
                    succeeded = (Off_10 == (MR_Integer) 68);
                    if (succeeded)
                    {
                      MR_Integer Var_127;
                      MR_Integer Var_129;
                      MR_Integer Var_130;

                      Var_129 = mercury_drive__cd_0_f_0();
                      Var_130 = (MR_Integer) 86;
                      Var_127 = (MR_Integer) ((MR_Unsigned) Var_129 + (MR_Unsigned) Var_130);
                      mercury_drive__wr_4_p_0(Var_127, V_8);
                    }
                    else
                    {
                      succeeded = (Off_10 == (MR_Integer) 70);
                      if (succeeded)
                      {
                        MR_Integer Var_131;
                        MR_Integer Var_133;
                        MR_Integer Var_134;

                        Var_133 = mercury_drive__cd_0_f_0();
                        Var_134 = (MR_Integer) 87;
                        Var_131 = (MR_Integer) ((MR_Unsigned) Var_133 + (MR_Unsigned) Var_134);
                        mercury_drive__wr_4_p_0(Var_131, V_8);
                      }
                      else
                      {
                        succeeded = (Off_10 == (MR_Integer) 72);
                        if (succeeded)
                          mercury_drive__cd_cdc_dma_2_p_0();
                        else
                        {
                          MR_Integer Var_136 = (MR_Integer) 88;
                          MR_Integer Var_137;

                          succeeded = (Off_10 >= Var_136);
                          if (succeeded)
                          {
                            Var_137 = (MR_Integer) 102;
                            succeeded = (Off_10 <= Var_137);
                          }
                          if (succeeded)
                          {
                            MR_Integer Var_138 = (MR_Integer) 90;
                            MR_Integer Var_139;
                            MR_Integer Var_140;
                            MR_Integer Var_141 = (MR_Integer) 88;
                            MR_Integer Var_142;
                            MR_Integer Var_143;
                            MR_Integer Var_145;
                            MR_Integer Idx_149;

                            Var_140 = (MR_Integer) ((MR_Unsigned) Off_10 - (MR_Unsigned) Var_141);
                            Var_142 = (MR_Integer) 1;
                            Var_139 = (Var_140 >> Var_142);
                            Idx_149 = (MR_Integer) ((MR_Unsigned) Var_138 + (MR_Unsigned) Var_139);
                            Var_145 = mercury_drive__cd_0_f_0();
                            Var_143 = (MR_Integer) ((MR_Unsigned) Var_145 + (MR_Unsigned) Idx_149);
                            mercury_drive__wr_4_p_0(Var_143, V_8);
                            succeeded = (Off_10 == (MR_Integer) 102);
                            if (succeeded)
                            {
                              MR_Integer Var_147;

                              mercury_drive__cd_asic_render_2_p_0();
                              Var_147 = (MR_Integer) 1;
                              mercury_drive__cd_raise_irq_3_p_0(Var_147);
                            }
                          }
                        }
                      }
                    }
                  }
                }
              }
            }
          }
        }
      }
    }
  }
}

static void MR_CALL 
mercury_drive__cd_asic_render_2_p_0(void)
{
  {
    MR_Integer Ctrl_4;
    MR_Integer RPT_5;
    MR_Integer STS_6;
    MR_Integer SMS_7;
    MR_Integer MB_8;
    MR_Integer MapBase_9;
    MR_Integer VC_10;
    MR_Integer VCells_11;
    MR_Integer IB_12;
    MR_Integer ImgBase_13;
    MR_Integer IOff_14;
    MR_Integer XOff_15;
    MR_Integer YOff_16;
    MR_Integer W0_17;
    MR_Integer Width_18;
    MR_Integer H0_19;
    MR_Integer Height_20;
    MR_Integer TB_21;
    MR_Integer TraceBase_22;
    MR_Integer Var_25;
    MR_Integer Var_27 = (MR_Integer) 299008;
    MR_Integer Var_28 = (MR_Integer) 90;
    MR_Integer Var_29;
    MR_Integer Var_30;
    MR_Integer Var_31;
    MR_Integer Var_32;
    MR_Integer Var_33;
    MR_Integer Var_34;
    MR_Integer Var_35;
    MR_Integer Var_36;
    MR_Integer Var_38;
    MR_Integer Var_39;
    MR_Integer Var_40;
    MR_Integer Var_41;
    MR_Integer Var_42;
    MR_Integer Var_43;
    MR_Integer Var_45;
    MR_Integer Var_46;
    MR_Integer Var_47;
    MR_Integer Var_48;
    MR_Integer Var_49;
    MR_Integer Var_50;
    MR_Integer Var_52;
    MR_Integer Var_53;
    MR_Integer Var_54;
    MR_Integer Var_55;
    MR_Integer Var_56;
    MR_Integer Var_57;
    MR_Integer Var_59;
    MR_Integer Var_60;
    MR_Integer Var_61;
    MR_Integer Var_62;
    MR_Integer Var_63;
    MR_Integer Var_64;
    MR_Integer Var_65;
    MR_Integer Var_67;
    MR_Integer Var_68;
    MR_Integer Var_69;
    MR_Integer Var_70;
    MR_Integer Var_72;
    MR_Integer Var_73;
    MR_Integer Var_74;
    MR_Integer Var_75;
    MR_Integer Var_77;
    MR_Integer Var_78;
    MR_Integer Var_79;
    MR_Integer Var_80;
    MR_Integer Var_81;
    MR_Integer Var_82;

    Var_25 = (MR_Integer) ((MR_Unsigned) Var_27 + (MR_Unsigned) Var_28);
{
#define MR_PROC_LABEL mercury_drive__cd_asic_render_2_p_0

	MR_Integer I;
	MR_Integer V;
	MR_Word IO0;
	MR_Word IO;

	I = Var_25 ;
	IO0 = (MR_Word)(MR_Integer) 0 ;
		{
V = md_cells[(unsigned) I]; IO = IO0;

		;}
#undef MR_PROC_LABEL
	 Ctrl_4  = V;
}
    Var_29 = (MR_Integer) 1;
    RPT_5 = (Ctrl_4 & Var_29);
    Var_31 = (MR_Integer) 1;
    Var_30 = (Ctrl_4 >> Var_31);
    Var_32 = (MR_Integer) 1;
    STS_6 = (Var_30 & Var_32);
    Var_34 = (MR_Integer) 2;
    Var_33 = (Ctrl_4 >> Var_34);
    Var_35 = (MR_Integer) 1;
    SMS_7 = (Var_33 & Var_35);
    Var_38 = (MR_Integer) 299008;
    Var_39 = (MR_Integer) 91;
    Var_36 = (MR_Integer) ((MR_Unsigned) Var_38 + (MR_Unsigned) Var_39);
{
#define MR_PROC_LABEL mercury_drive__cd_asic_render_2_p_0

	MR_Integer I;
	MR_Integer V;
	MR_Word IO0;
	MR_Word IO;

	I = Var_36 ;
	IO0 = (MR_Word)(MR_Integer) 0 ;
		{
V = md_cells[(unsigned) I]; IO = IO0;

		;}
#undef MR_PROC_LABEL
	 MB_8  = V;
}
    Var_41 = (MR_Integer) 2;
    Var_40 = (MB_8 << Var_41);
    Var_42 = (MR_Integer) 262143;
    MapBase_9 = (Var_40 & Var_42);
    Var_45 = (MR_Integer) 299008;
    Var_46 = (MR_Integer) 92;
    Var_43 = (MR_Integer) ((MR_Unsigned) Var_45 + (MR_Unsigned) Var_46);
{
#define MR_PROC_LABEL mercury_drive__cd_asic_render_2_p_0

	MR_Integer I;
	MR_Integer V;
	MR_Word IO0;
	MR_Word IO;

	I = Var_43 ;
	IO0 = (MR_Word)(MR_Integer) 0 ;
		{
V = md_cells[(unsigned) I]; IO = IO0;

		;}
#undef MR_PROC_LABEL
	 VC_10  = V;
}
    Var_48 = (MR_Integer) 31;
    Var_47 = (VC_10 & Var_48);
    Var_49 = (MR_Integer) 1;
    VCells_11 = (MR_Integer) ((MR_Unsigned) Var_47 + (MR_Unsigned) Var_49);
    Var_52 = (MR_Integer) 299008;
    Var_53 = (MR_Integer) 93;
    Var_50 = (MR_Integer) ((MR_Unsigned) Var_52 + (MR_Unsigned) Var_53);
{
#define MR_PROC_LABEL mercury_drive__cd_asic_render_2_p_0

	MR_Integer I;
	MR_Integer V;
	MR_Word IO0;
	MR_Word IO;

	I = Var_50 ;
	IO0 = (MR_Word)(MR_Integer) 0 ;
		{
V = md_cells[(unsigned) I]; IO = IO0;

		;}
#undef MR_PROC_LABEL
	 IB_12  = V;
}
    Var_55 = (MR_Integer) 2;
    Var_54 = (IB_12 << Var_55);
    Var_56 = (MR_Integer) 262143;
    ImgBase_13 = (Var_54 & Var_56);
    Var_59 = (MR_Integer) 299008;
    Var_60 = (MR_Integer) 94;
    Var_57 = (MR_Integer) ((MR_Unsigned) Var_59 + (MR_Unsigned) Var_60);
{
#define MR_PROC_LABEL mercury_drive__cd_asic_render_2_p_0

	MR_Integer I;
	MR_Integer V;
	MR_Word IO0;
	MR_Word IO;

	I = Var_57 ;
	IO0 = (MR_Word)(MR_Integer) 0 ;
		{
V = md_cells[(unsigned) I]; IO = IO0;

		;}
#undef MR_PROC_LABEL
	 IOff_14  = V;
}
    Var_61 = (MR_Integer) 7;
    XOff_15 = (IOff_14 & Var_61);
    Var_63 = (MR_Integer) 3;
    Var_62 = (IOff_14 >> Var_63);
    Var_64 = (MR_Integer) 7;
    YOff_16 = (Var_62 & Var_64);
    Var_67 = (MR_Integer) 299008;
    Var_68 = (MR_Integer) 95;
    Var_65 = (MR_Integer) ((MR_Unsigned) Var_67 + (MR_Unsigned) Var_68);
{
#define MR_PROC_LABEL mercury_drive__cd_asic_render_2_p_0

	MR_Integer I;
	MR_Integer V;
	MR_Word IO0;
	MR_Word IO;

	I = Var_65 ;
	IO0 = (MR_Word)(MR_Integer) 0 ;
		{
V = md_cells[(unsigned) I]; IO = IO0;

		;}
#undef MR_PROC_LABEL
	 W0_17  = V;
}
    Var_69 = (MR_Integer) 511;
    Width_18 = (W0_17 & Var_69);
    Var_72 = (MR_Integer) 299008;
    Var_73 = (MR_Integer) 96;
    Var_70 = (MR_Integer) ((MR_Unsigned) Var_72 + (MR_Unsigned) Var_73);
{
#define MR_PROC_LABEL mercury_drive__cd_asic_render_2_p_0

	MR_Integer I;
	MR_Integer V;
	MR_Word IO0;
	MR_Word IO;

	I = Var_70 ;
	IO0 = (MR_Word)(MR_Integer) 0 ;
		{
V = md_cells[(unsigned) I]; IO = IO0;

		;}
#undef MR_PROC_LABEL
	 H0_19  = V;
}
    Var_74 = (MR_Integer) 255;
    Height_20 = (H0_19 & Var_74);
    Var_77 = (MR_Integer) 299008;
    Var_78 = (MR_Integer) 97;
    Var_75 = (MR_Integer) ((MR_Unsigned) Var_77 + (MR_Unsigned) Var_78);
{
#define MR_PROC_LABEL mercury_drive__cd_asic_render_2_p_0

	MR_Integer I;
	MR_Integer V;
	MR_Word IO0;
	MR_Word IO;

	I = Var_75 ;
	IO0 = (MR_Word)(MR_Integer) 0 ;
		{
V = md_cells[(unsigned) I]; IO = IO0;

		;}
#undef MR_PROC_LABEL
	 TB_21  = V;
}
    Var_80 = (MR_Integer) 2;
    Var_79 = (TB_21 << Var_80);
    Var_81 = (MR_Integer) 262143;
    TraceBase_22 = (Var_79 & Var_81);
    Var_82 = (MR_Integer) 0;
    mercury_drive__cd_asic_rows_14_p_0(Var_82, Height_20, Width_18, RPT_5, STS_6, SMS_7, MapBase_9, VCells_11, ImgBase_13, XOff_15, YOff_16, TraceBase_22);
  }
}

static void MR_CALL 
mercury_drive__cd_asic_rows_14_p_0(
  MR_Integer Row_15,
  MR_Integer Height_16,
  MR_Integer Width_17,
  MR_Integer RPT_18,
  MR_Integer STS_19,
  MR_Integer SMS_20,
  MR_Integer MapBase_21,
  MR_Integer VCells_22,
  MR_Integer ImgBase_23,
  MR_Integer XOff_24,
  MR_Integer YOff_25,
  MR_Integer TraceBase_26)
{
  while (MR_TRUE)
  {
    MR_bool succeeded = (Row_15 < Height_16);

    // setup for model_det tailcalls optimized into a loop
    ;
    if (succeeded)
    {
      MR_Integer TOff_28;
      MR_Integer Xs0_29;
      MR_Integer Ys0_30;
      MR_Integer DX0_31;
      MR_Integer DY0_32;
      MR_Integer X0_33;
      MR_Integer Y0_34;
      MR_Integer DX_35;
      MR_Integer DY_36;
      MR_Integer Var_39;
      MR_Integer Var_40 = (MR_Integer) 8;
      MR_Integer Var_42;
      MR_Integer Var_44;
      MR_Integer Var_45;
      MR_Integer Var_47;
      MR_Integer Var_48;
      MR_Integer Var_50;
      MR_Integer Var_51;
      MR_Integer Var_52;
      MR_Integer Var_53;
      MR_Integer Var_54;
      MR_Integer Var_55;
      MR_Integer Var_56;
      MR_Integer Var_58;
      MR_Integer Var_60;
      MR_Integer next_value_of_Row_15;

      Var_39 = (MR_Integer) ((MR_Unsigned) Row_15 * (MR_Unsigned) Var_40);
      TOff_28 = (MR_Integer) ((MR_Unsigned) TraceBase_26 + (MR_Unsigned) Var_39);
      mercury_drive__wrword_wordram_4_p_0(TOff_28, &Xs0_29);
      Var_44 = (MR_Integer) 2;
      Var_42 = (MR_Integer) ((MR_Unsigned) TOff_28 + (MR_Unsigned) Var_44);
      mercury_drive__wrword_wordram_4_p_0(Var_42, &Ys0_30);
      Var_47 = (MR_Integer) 4;
      Var_45 = (MR_Integer) ((MR_Unsigned) TOff_28 + (MR_Unsigned) Var_47);
      mercury_drive__wrword_wordram_4_p_0(Var_45, &DX0_31);
      Var_50 = (MR_Integer) 6;
      Var_48 = (MR_Integer) ((MR_Unsigned) TOff_28 + (MR_Unsigned) Var_50);
      mercury_drive__wrword_wordram_4_p_0(Var_48, &DY0_32);
      Var_51 = (MR_Integer) 8;
      X0_33 = (Xs0_29 << Var_51);
      Var_52 = (MR_Integer) 8;
      Y0_34 = (Ys0_30 << Var_52);
      Var_53 = (MR_Integer) 2;
      DX_35 = mercury_drive__signed_2_f_0(DX0_31, Var_53);
      Var_54 = (MR_Integer) 2;
      DY_36 = mercury_drive__signed_2_f_0(DY0_32, Var_54);
      Var_55 = (MR_Integer) 0;
      Var_56 = (MR_Integer) ((MR_Unsigned) Row_15 + (MR_Unsigned) YOff_25);
      mercury_drive__cd_asic_cols_16_p_0(Var_55, Width_17, Var_56, XOff_24, X0_33, Y0_34, DX_35, DY_36, RPT_18, STS_19, SMS_20, MapBase_21, VCells_22, ImgBase_23);
      Var_60 = (MR_Integer) 1;
      Var_58 = (MR_Integer) ((MR_Unsigned) Row_15 + (MR_Unsigned) Var_60);
      // direct tailcall eliminated
      ;
      next_value_of_Row_15 = Var_58;
      Row_15 = next_value_of_Row_15;
      continue;
    }
    break;
  }
}

static void MR_CALL 
mercury_drive__cd_asic_cols_16_p_0(
  MR_Integer Col_17,
  MR_Integer Width_18,
  MR_Integer PY_19,
  MR_Integer XOff_20,
  MR_Integer X_21,
  MR_Integer Y_22,
  MR_Integer DX_23,
  MR_Integer DY_24,
  MR_Integer RPT_25,
  MR_Integer STS_26,
  MR_Integer SMS_27,
  MR_Integer MapBase_28,
  MR_Integer VCells_29,
  MR_Integer ImgBase_30)
{
  while (MR_TRUE)
  {
    MR_bool succeeded = (Col_17 < Width_18);

    // setup for model_det tailcalls optimized into a loop
    ;
    if (succeeded)
    {
      MR_Integer XI_32;
      MR_Integer YI_33;
      MR_Integer MapDim_34;
      MR_Integer Pix_35;
      MR_Integer PX_55;
      MR_Integer DestTile_56;
      MR_Integer DestByte_57;
      MR_Integer Old_58;
      MR_Integer New_59;
      MR_Integer Var_62 = (MR_Integer) 11;
      MR_Integer Var_63;
      MR_Integer Var_127;
      MR_Integer Var_128;
      MR_Integer Var_129;
      MR_Integer Var_130;
      MR_Integer Var_131;
      MR_Integer Var_132;
      MR_Integer Var_133;
      MR_Integer Var_134;
      MR_Integer Var_135;
      MR_Integer Var_136;
      MR_Integer Var_137;
      MR_Integer Var_138;
      MR_Integer Var_139;
      MR_Integer Var_140;
      MR_Integer Var_141;
      MR_Integer Var_142;
      MR_Integer Var_143;
      MR_Integer Var_144;
      MR_Integer Var_145;
      MR_Integer Var_146;
      MR_Integer Var_148;
      MR_Integer Var_157;
      MR_Integer Var_159;
      MR_Integer Var_160;
      MR_Integer Var_161;
      MR_Integer Var_162;
      MR_Integer Var_164;
      MR_Integer Var_149;
      MR_Integer Var_150;
      MR_Integer next_value_of_Col_17;
      MR_Integer next_value_of_X_21;
      MR_Integer next_value_of_Y_22;

      XI_32 = (X_21 >> Var_62);
      Var_63 = (MR_Integer) 11;
      YI_33 = (Y_22 >> Var_63);
      succeeded = (SMS_27 == (MR_Integer) 0);
      if (succeeded)
        MapDim_34 = (MR_Integer) 256;
      else
        MapDim_34 = (MR_Integer) 4096;
      succeeded = (RPT_25 == (MR_Integer) 0);
      if (succeeded)
      {
        {
          MR_Integer Var_65 = (MR_Integer) 0;

          succeeded = (XI_32 < Var_65);
        }
        if (!(succeeded))
        {
          succeeded = (XI_32 >= MapDim_34);
          if (!(succeeded))
          {
            {
              MR_Integer Var_64 = (MR_Integer) 0;

              succeeded = (YI_33 < Var_64);
            }
            if (!(succeeded))
              succeeded = (YI_33 >= MapDim_34);
          }
        }
      }
      if (succeeded)
        Pix_35 = (MR_Integer) 0;
      else
      {
        MR_Integer MX_36;
        MR_Integer MY_37;
        MR_Integer SShift_38;
        MR_Integer SSize_39;
        MR_Integer STilesDim_40;
        MR_Integer MapCols_41;
        MR_Integer MAddr_42;
        MR_Integer Entry_43;
        MR_Integer StampId_44;
        MR_Integer Var_66;
        MR_Integer Var_67 = (MR_Integer) 1;
        MR_Integer Var_68;
        MR_Integer Var_69;
        MR_Integer Var_70;
        MR_Integer Var_71;
        MR_Integer Var_72;
        MR_Integer Var_73;
        MR_Integer Var_74;
        MR_Integer Var_75;
        MR_Integer Var_77;

        Var_66 = (MR_Integer) ((MR_Unsigned) MapDim_34 - (MR_Unsigned) Var_67);
        MX_36 = (XI_32 & Var_66);
        Var_69 = (MR_Integer) 1;
        Var_68 = (MR_Integer) ((MR_Unsigned) MapDim_34 - (MR_Unsigned) Var_69);
        MY_37 = (YI_33 & Var_68);
        succeeded = (STS_26 == (MR_Integer) 0);
        if (succeeded)
          SShift_38 = (MR_Integer) 4;
        else
          SShift_38 = (MR_Integer) 5;
        succeeded = (STS_26 == (MR_Integer) 0);
        if (succeeded)
          SSize_39 = (MR_Integer) 16;
        else
          SSize_39 = (MR_Integer) 32;
        succeeded = (STS_26 == (MR_Integer) 0);
        if (succeeded)
          STilesDim_40 = (MR_Integer) 2;
        else
          STilesDim_40 = (MR_Integer) 4;
        MapCols_41 = mercury__int__f_62_62_2_f_0(MapDim_34, SShift_38);
        Var_73 = mercury__int__f_62_62_2_f_0(MY_37, SShift_38);
        Var_72 = (MR_Integer) ((MR_Unsigned) Var_73 * (MR_Unsigned) MapCols_41);
        Var_74 = mercury__int__f_62_62_2_f_0(MX_36, SShift_38);
        Var_71 = (MR_Integer) ((MR_Unsigned) Var_72 + (MR_Unsigned) Var_74);
        Var_75 = (MR_Integer) 1;
        Var_70 = (Var_71 << Var_75);
        MAddr_42 = (MR_Integer) ((MR_Unsigned) MapBase_28 + (MR_Unsigned) Var_70);
        mercury_drive__wrword_wordram_4_p_0(MAddr_42, &Entry_43);
        Var_77 = (MR_Integer) 2047;
        StampId_44 = (Entry_43 & Var_77);
        succeeded = (StampId_44 == (MR_Integer) 0);
        if (succeeded)
          Pix_35 = (MR_Integer) 0;
        else
        {
          MR_Integer StampAddr_45;
          MR_Integer SX_46;
          MR_Integer SY_47;
          MR_Integer SX1_48;
          MR_Integer Rot_49;
          MR_Integer RX_50;
          MR_Integer RY_51;
          MR_Integer TileIdx_52;
          MR_Integer BAddr_53;
          MR_Integer Pair_54;
          MR_Integer Var_82;
          MR_Integer Var_83;
          MR_Integer Var_84;
          MR_Integer Var_85;
          MR_Integer Var_90;
          MR_Integer Var_91;
          MR_Integer Var_92;
          MR_Integer Var_101;
          MR_Integer Var_102;
          MR_Integer Var_103;
          MR_Integer Var_104;
          MR_Integer Var_105;
          MR_Integer Var_106;
          MR_Integer Var_107;
          MR_Integer Var_108;
          MR_Integer Var_109;
          MR_Integer Var_110;
          MR_Integer Var_111;
          MR_Integer Var_112;
          MR_Integer Var_113;
          MR_Integer Var_114;
          MR_Integer Var_115;
          MR_Integer Var_116;
          MR_Integer Var_117;
          MR_Integer Var_118;
          MR_Integer Var_119;
          MR_Integer Var_120;
          MR_Integer Var_122;
          MR_Integer Var_86;
          MR_Integer Var_87;
          MR_Integer Var_123;
          MR_Integer Var_124;

          succeeded = (STS_26 == (MR_Integer) 0);
          if (succeeded)
          {
            MR_Integer Var_78 = (MR_Integer) 7;

            StampAddr_45 = (StampId_44 << Var_78);
          }
          else
          {
            MR_Integer Var_79;
            MR_Integer Var_80 = (MR_Integer) 2044;
            MR_Integer Var_81;

            Var_79 = (StampId_44 & Var_80);
            Var_81 = (MR_Integer) 7;
            StampAddr_45 = (Var_79 << Var_81);
          }
          Var_83 = (MR_Integer) 1;
          Var_82 = (MR_Integer) ((MR_Unsigned) SSize_39 - (MR_Unsigned) Var_83);
          SX_46 = (MX_36 & Var_82);
          Var_85 = (MR_Integer) 1;
          Var_84 = (MR_Integer) ((MR_Unsigned) SSize_39 - (MR_Unsigned) Var_85);
          SY_47 = (MY_37 & Var_84);
          Var_87 = (MR_Integer) 32768;
          Var_86 = (Entry_43 & Var_87);
          succeeded = (Var_86 != (MR_Integer) 0);
          if (succeeded)
          {
            MR_Integer Var_88;
            MR_Integer Var_89 = (MR_Integer) 1;

            Var_88 = (MR_Integer) ((MR_Unsigned) SSize_39 - (MR_Unsigned) Var_89);
            SX1_48 = (MR_Integer) ((MR_Unsigned) Var_88 - (MR_Unsigned) SX_46);
          }
          else
            SX1_48 = SX_46;
          Var_91 = (MR_Integer) 13;
          Var_90 = (Entry_43 >> Var_91);
          Var_92 = (MR_Integer) 3;
          Rot_49 = (Var_90 & Var_92);
          succeeded = (Rot_49 == (MR_Integer) 0);
          if (succeeded)
          {
            RX_50 = SX1_48;
            RY_51 = SY_47;
          }
          else
          {
            succeeded = (Rot_49 == (MR_Integer) 1);
            if (succeeded)
            {
              MR_Integer Var_93;
              MR_Integer Var_94;

              RX_50 = SY_47;
              Var_94 = (MR_Integer) 1;
              Var_93 = (MR_Integer) ((MR_Unsigned) SSize_39 - (MR_Unsigned) Var_94);
              RY_51 = (MR_Integer) ((MR_Unsigned) Var_93 - (MR_Unsigned) SX1_48);
            }
            else
            {
              succeeded = (Rot_49 == (MR_Integer) 2);
              if (succeeded)
              {
                MR_Integer Var_95;
                MR_Integer Var_96 = (MR_Integer) 1;
                MR_Integer Var_97;
                MR_Integer Var_98;

                Var_95 = (MR_Integer) ((MR_Unsigned) SSize_39 - (MR_Unsigned) Var_96);
                RX_50 = (MR_Integer) ((MR_Unsigned) Var_95 - (MR_Unsigned) SX1_48);
                Var_98 = (MR_Integer) 1;
                Var_97 = (MR_Integer) ((MR_Unsigned) SSize_39 - (MR_Unsigned) Var_98);
                RY_51 = (MR_Integer) ((MR_Unsigned) Var_97 - (MR_Unsigned) SY_47);
              }
              else
              {
                MR_Integer Var_99;
                MR_Integer Var_100 = (MR_Integer) 1;

                Var_99 = (MR_Integer) ((MR_Unsigned) SSize_39 - (MR_Unsigned) Var_100);
                RX_50 = (MR_Integer) ((MR_Unsigned) Var_99 - (MR_Unsigned) SY_47);
                RY_51 = SX1_48;
              }
            }
          }
          Var_103 = (MR_Integer) 3;
          Var_102 = (RX_50 >> Var_103);
          Var_101 = (MR_Integer) ((MR_Unsigned) Var_102 * (MR_Unsigned) STilesDim_40);
          Var_105 = (MR_Integer) 3;
          Var_104 = (RY_51 >> Var_105);
          TileIdx_52 = (MR_Integer) ((MR_Unsigned) Var_101 + (MR_Unsigned) Var_104);
          Var_110 = (MR_Integer) 32;
          Var_109 = (MR_Integer) ((MR_Unsigned) TileIdx_52 * (MR_Unsigned) Var_110);
          Var_108 = (MR_Integer) ((MR_Unsigned) StampAddr_45 + (MR_Unsigned) Var_109);
          Var_113 = (MR_Integer) 7;
          Var_112 = (RY_51 & Var_113);
          Var_114 = (MR_Integer) 4;
          Var_111 = (MR_Integer) ((MR_Unsigned) Var_112 * (MR_Unsigned) Var_114);
          Var_107 = (MR_Integer) ((MR_Unsigned) Var_108 + (MR_Unsigned) Var_111);
          Var_117 = (MR_Integer) 7;
          Var_116 = (RX_50 & Var_117);
          Var_118 = (MR_Integer) 1;
          Var_115 = (Var_116 >> Var_118);
          Var_106 = (MR_Integer) ((MR_Unsigned) Var_107 + (MR_Unsigned) Var_115);
          Var_119 = (MR_Integer) 262143;
          BAddr_53 = (Var_106 & Var_119);
          Var_122 = mercury_drive__cd_word_0_f_0();
          Var_120 = (MR_Integer) ((MR_Unsigned) Var_122 + (MR_Unsigned) BAddr_53);
          mercury_drive__rd_4_p_0(Var_120, &Pair_54);
          Var_124 = (MR_Integer) 1;
          Var_123 = (RX_50 & Var_124);
          succeeded = (Var_123 == (MR_Integer) 0);
          if (succeeded)
          {
            MR_Integer Var_125 = (MR_Integer) 4;

            Pix_35 = (Pair_54 >> Var_125);
          }
          else
          {
            MR_Integer Var_126 = (MR_Integer) 15;

            Pix_35 = (Pair_54 & Var_126);
          }
        }
      }
      PX_55 = (MR_Integer) ((MR_Unsigned) Col_17 + (MR_Unsigned) XOff_20);
      Var_129 = (MR_Integer) 3;
      Var_128 = (PX_55 >> Var_129);
      Var_127 = (MR_Integer) ((MR_Unsigned) Var_128 * (MR_Unsigned) VCells_29);
      Var_131 = (MR_Integer) 3;
      Var_130 = (PY_19 >> Var_131);
      DestTile_56 = (MR_Integer) ((MR_Unsigned) Var_127 + (MR_Unsigned) Var_130);
      Var_136 = (MR_Integer) 32;
      Var_135 = (MR_Integer) ((MR_Unsigned) DestTile_56 * (MR_Unsigned) Var_136);
      Var_134 = (MR_Integer) ((MR_Unsigned) ImgBase_30 + (MR_Unsigned) Var_135);
      Var_139 = (MR_Integer) 7;
      Var_138 = (PY_19 & Var_139);
      Var_140 = (MR_Integer) 4;
      Var_137 = (MR_Integer) ((MR_Unsigned) Var_138 * (MR_Unsigned) Var_140);
      Var_133 = (MR_Integer) ((MR_Unsigned) Var_134 + (MR_Unsigned) Var_137);
      Var_143 = (MR_Integer) 7;
      Var_142 = (PX_55 & Var_143);
      Var_144 = (MR_Integer) 1;
      Var_141 = (Var_142 >> Var_144);
      Var_132 = (MR_Integer) ((MR_Unsigned) Var_133 + (MR_Unsigned) Var_141);
      Var_145 = (MR_Integer) 262143;
      DestByte_57 = (Var_132 & Var_145);
      Var_148 = mercury_drive__cd_word_0_f_0();
      Var_146 = (MR_Integer) ((MR_Unsigned) Var_148 + (MR_Unsigned) DestByte_57);
      mercury_drive__rd_4_p_0(Var_146, &Old_58);
      Var_150 = (MR_Integer) 1;
      Var_149 = (PX_55 & Var_150);
      succeeded = (Var_149 == (MR_Integer) 0);
      if (succeeded)
      {
        MR_Integer Var_151;
        MR_Integer Var_152 = (MR_Integer) 15;
        MR_Integer Var_153;
        MR_Integer Var_154;

        Var_151 = (Old_58 & Var_152);
        Var_154 = (MR_Integer) 4;
        Var_153 = (Pix_35 << Var_154);
        New_59 = (Var_151 | Var_153);
      }
      else
      {
        MR_Integer Var_155;
        MR_Integer Var_156 = (MR_Integer) 240;

        Var_155 = (Old_58 & Var_156);
        New_59 = (Var_155 | Pix_35);
      }
      Var_159 = mercury_drive__cd_word_0_f_0();
      Var_157 = (MR_Integer) ((MR_Unsigned) Var_159 + (MR_Unsigned) DestByte_57);
      mercury_drive__wr_4_p_0(Var_157, New_59);
      Var_164 = (MR_Integer) 1;
      Var_160 = (MR_Integer) ((MR_Unsigned) Col_17 + (MR_Unsigned) Var_164);
      Var_161 = (MR_Integer) ((MR_Unsigned) X_21 + (MR_Unsigned) DX_23);
      Var_162 = (MR_Integer) ((MR_Unsigned) Y_22 + (MR_Unsigned) DY_24);
      // direct tailcall eliminated
      ;
      next_value_of_Col_17 = Var_160;
      next_value_of_X_21 = Var_161;
      next_value_of_Y_22 = Var_162;
      Col_17 = next_value_of_Col_17;
      X_21 = next_value_of_X_21;
      Y_22 = next_value_of_Y_22;
      continue;
    }
    break;
  }
}

static void MR_CALL 
mercury_drive__wrword_wordram_4_p_0(
  MR_Integer Off_5,
  MR_Integer * V_6)
{
  {
    MR_Integer H_8;
    MR_Integer L_9;
    MR_Integer Var_12;
    MR_Integer Var_14 = (MR_Integer) 827392;
    MR_Integer Var_15;
    MR_Integer Var_16 = (MR_Integer) 262143;
    MR_Integer Var_17;
    MR_Integer Var_19;
    MR_Integer Var_20;
    MR_Integer Var_21;
    MR_Integer Var_22;
    MR_Integer Var_23;
    MR_Integer Var_24;
    MR_Integer Var_25;

    Var_15 = (Off_5 & Var_16);
    Var_12 = (MR_Integer) ((MR_Unsigned) Var_14 + (MR_Unsigned) Var_15);
{
#define MR_PROC_LABEL mercury_drive__wrword_wordram_4_p_0

	MR_Integer I;
	MR_Integer V;
	MR_Word IO0;
	MR_Word IO;

	I = Var_12 ;
	IO0 = (MR_Word)(MR_Integer) 0 ;
		{
V = md_cells[(unsigned) I]; IO = IO0;

		;}
#undef MR_PROC_LABEL
	 H_8  = V;
}
    Var_19 = (MR_Integer) 827392;
    Var_22 = (MR_Integer) 1;
    Var_21 = (MR_Integer) ((MR_Unsigned) Off_5 + (MR_Unsigned) Var_22);
    Var_23 = (MR_Integer) 262143;
    Var_20 = (Var_21 & Var_23);
    Var_17 = (MR_Integer) ((MR_Unsigned) Var_19 + (MR_Unsigned) Var_20);
{
#define MR_PROC_LABEL mercury_drive__wrword_wordram_4_p_0

	MR_Integer I;
	MR_Integer V;
	MR_Word IO0;
	MR_Word IO;

	I = Var_17 ;
	IO0 = (MR_Word)(MR_Integer) 0 ;
		{
V = md_cells[(unsigned) I]; IO = IO0;

		;}
#undef MR_PROC_LABEL
	 L_9  = V;
}
    Var_25 = (MR_Integer) 8;
    Var_24 = (H_8 << Var_25);
    *V_6 = (Var_24 | L_9);
  }
}

static void MR_CALL 
mercury_drive__cd_cdc_dma_2_p_0(void)
{
  {
    MR_bool succeeded;
    MR_Integer LBA_4;
    MR_Integer Cnt_5;
    MR_Integer DHi_6;
    MR_Integer DLo_7;
    MR_Integer Dst_8;
    MR_Integer Bytes_9;
    MR_Integer Src_10;
    MR_Integer Var_15;
    MR_Integer Var_17 = (MR_Integer) 299008;
    MR_Integer Var_18 = (MR_Integer) 84;
    MR_Integer Var_19;
    MR_Integer Var_21;
    MR_Integer Var_22;
    MR_Integer Var_23;
    MR_Integer Var_25;
    MR_Integer Var_26;
    MR_Integer Var_27;
    MR_Integer Var_29;
    MR_Integer Var_30;
    MR_Integer Var_31;
    MR_Integer Var_32;
    MR_Integer Var_33;
    MR_Integer Var_34;
    MR_Integer Var_35;
    MR_Integer Var_36;
    MR_Integer Var_37;
    MR_Integer Var_38;
    MR_Integer Var_39;
    MR_Integer Var_40;

    Var_15 = (MR_Integer) ((MR_Unsigned) Var_17 + (MR_Unsigned) Var_18);
{
#define MR_PROC_LABEL mercury_drive__cd_cdc_dma_2_p_0

	MR_Integer I;
	MR_Integer V;
	MR_Word IO0;
	MR_Word IO;

	I = Var_15 ;
	IO0 = (MR_Word)(MR_Integer) 0 ;
		{
V = md_cells[(unsigned) I]; IO = IO0;

		;}
#undef MR_PROC_LABEL
	 LBA_4  = V;
}
    Var_21 = (MR_Integer) 299008;
    Var_22 = (MR_Integer) 85;
    Var_19 = (MR_Integer) ((MR_Unsigned) Var_21 + (MR_Unsigned) Var_22);
{
#define MR_PROC_LABEL mercury_drive__cd_cdc_dma_2_p_0

	MR_Integer I;
	MR_Integer V;
	MR_Word IO0;
	MR_Word IO;

	I = Var_19 ;
	IO0 = (MR_Word)(MR_Integer) 0 ;
		{
V = md_cells[(unsigned) I]; IO = IO0;

		;}
#undef MR_PROC_LABEL
	 Cnt_5  = V;
}
    Var_25 = (MR_Integer) 299008;
    Var_26 = (MR_Integer) 86;
    Var_23 = (MR_Integer) ((MR_Unsigned) Var_25 + (MR_Unsigned) Var_26);
{
#define MR_PROC_LABEL mercury_drive__cd_cdc_dma_2_p_0

	MR_Integer I;
	MR_Integer V;
	MR_Word IO0;
	MR_Word IO;

	I = Var_23 ;
	IO0 = (MR_Word)(MR_Integer) 0 ;
		{
V = md_cells[(unsigned) I]; IO = IO0;

		;}
#undef MR_PROC_LABEL
	 DHi_6  = V;
}
    Var_29 = (MR_Integer) 299008;
    Var_30 = (MR_Integer) 87;
    Var_27 = (MR_Integer) ((MR_Unsigned) Var_29 + (MR_Unsigned) Var_30);
{
#define MR_PROC_LABEL mercury_drive__cd_cdc_dma_2_p_0

	MR_Integer I;
	MR_Integer V;
	MR_Word IO0;
	MR_Word IO;

	I = Var_27 ;
	IO0 = (MR_Word)(MR_Integer) 0 ;
		{
V = md_cells[(unsigned) I]; IO = IO0;

		;}
#undef MR_PROC_LABEL
	 DLo_7  = V;
}
    Var_33 = (MR_Integer) 255;
    Var_32 = (DHi_6 & Var_33);
    Var_34 = (MR_Integer) 16;
    Var_31 = (Var_32 << Var_34);
    Var_36 = (MR_Integer) 65535;
    Var_35 = (DLo_7 & Var_36);
    Dst_8 = (Var_31 | Var_35);
    Var_37 = (MR_Integer) 2048;
    Bytes_9 = (MR_Integer) ((MR_Unsigned) Cnt_5 * (MR_Unsigned) Var_37);
    Var_38 = (MR_Integer) 2048;
    Src_10 = (MR_Integer) ((MR_Unsigned) LBA_4 * (MR_Unsigned) Var_38);
    Var_39 = (MR_Integer) 16719872;
    succeeded = (Dst_8 >= Var_39);
    if (succeeded)
    {
      Var_40 = (MR_Integer) 16728064;
      succeeded = (Dst_8 < Var_40);
    }
    if (succeeded)
    {
      MR_Integer Bank_11;
      MR_Integer POff_12;
      MR_Integer Var_41;
      MR_Integer Var_43 = (MR_Integer) 299136;
      MR_Integer Var_44 = (MR_Integer) 2;
      MR_Integer Var_45;
      MR_Integer Var_46;
      MR_Integer Var_47;
      MR_Integer Var_48;
      MR_Integer Var_49;
      MR_Integer Var_50;
      MR_Integer Var_51;
      MR_Integer Var_52;

      Var_41 = (MR_Integer) ((MR_Unsigned) Var_43 + (MR_Unsigned) Var_44);
{
#define MR_PROC_LABEL mercury_drive__cd_cdc_dma_2_p_0

	MR_Integer I;
	MR_Integer V;
	MR_Word IO0;
	MR_Word IO;

	I = Var_41 ;
	IO0 = (MR_Word)(MR_Integer) 0 ;
		{
V = md_cells[(unsigned) I]; IO = IO0;

		;}
#undef MR_PROC_LABEL
	 Bank_11  = V;
}
      Var_47 = (MR_Integer) 15;
      Var_46 = (Bank_11 & Var_47);
      Var_48 = (MR_Integer) 12;
      Var_45 = (Var_46 << Var_48);
      Var_51 = (MR_Integer) 16719872;
      Var_50 = (MR_Integer) ((MR_Unsigned) Dst_8 - (MR_Unsigned) Var_51);
      Var_52 = (MR_Integer) 1;
      Var_49 = (Var_50 >> Var_52);
      POff_12 = (MR_Integer) ((MR_Unsigned) Var_45 + (MR_Unsigned) Var_49);
      mercury_drive__cd_copy_pcm_5_p_0(Src_10, POff_12, Bytes_9);
    }
    else
    {
      MR_Integer Var_54 = (MR_Integer) 524288;
      MR_Integer Var_55;

      succeeded = (Dst_8 >= Var_54);
      if (succeeded)
      {
        Var_55 = (MR_Integer) 917504;
        succeeded = (Dst_8 < Var_55);
      }
      if (succeeded)
      {
        MR_Integer Var_56;
        MR_Integer Var_57;
        MR_Integer Var_59 = (MR_Integer) 827392;
        MR_Integer Var_60;
        MR_Integer Var_61 = (MR_Integer) 262143;
        MR_Integer Var_62;
        MR_Integer Var_63;
        MR_Integer Var_64;
        MR_Integer Var_65;

        Var_60 = (Dst_8 & Var_61);
        Var_56 = (MR_Integer) ((MR_Unsigned) Var_59 + (MR_Unsigned) Var_60);
        Var_63 = (MR_Integer) 262144;
        Var_65 = (MR_Integer) 262143;
        Var_64 = (Dst_8 & Var_65);
        Var_62 = (MR_Integer) ((MR_Unsigned) Var_63 - (MR_Unsigned) Var_64);
        Var_57 = mercury__int__min_2_f_0(Bytes_9, Var_62);
        mercury_drive__copy_cart_to_cells_5_p_0(Src_10, Var_56, Var_57);
      }
      else
      {
        MR_Integer Var_66 = (MR_Integer) 524288;

        succeeded = (Dst_8 < Var_66);
        if (succeeded)
        {
          MR_Integer Var_67;
          MR_Integer Var_68;
          MR_Integer Var_70 = (MR_Integer) 303104;
          MR_Integer Var_71;
          MR_Integer Var_72;

          Var_67 = (MR_Integer) ((MR_Unsigned) Var_70 + (MR_Unsigned) Dst_8);
          Var_72 = (MR_Integer) 524288;
          Var_71 = (MR_Integer) ((MR_Unsigned) Var_72 - (MR_Unsigned) Dst_8);
          Var_68 = mercury__int__min_2_f_0(Bytes_9, Var_71);
          mercury_drive__copy_cart_to_cells_5_p_0(Src_10, Var_67, Var_68);
        }
      }
    }
  }
}

static void MR_CALL 
mercury_drive__cd_copy_pcm_5_p_0(
  MR_Integer Src_6,
  MR_Integer Dst_7,
  MR_Integer N_8)
{
  while (MR_TRUE)
  {
    MR_bool succeeded;
    MR_Integer Var_12 = (MR_Integer) 0;

    // setup for model_det tailcalls optimized into a loop
    ;
    succeeded = (N_8 > Var_12);
    if (succeeded)
    {
      MR_Integer Var_13;
      MR_Integer Var_14;
      MR_Integer Var_16 = (MR_Integer) 1089536;
      MR_Integer Var_17;
      MR_Integer Var_18 = (MR_Integer) 65535;
      MR_Integer Var_19;
      MR_Integer Var_20;
      MR_Integer Var_21;
      MR_Integer Var_23;
      MR_Integer Var_24;
      MR_Integer Var_25;
      MR_Integer next_value_of_Src_6;
      MR_Integer next_value_of_Dst_7;
      MR_Integer next_value_of_N_8;

      Var_17 = (Dst_7 & Var_18);
      Var_13 = (MR_Integer) ((MR_Unsigned) Var_16 + (MR_Unsigned) Var_17);
{
#define MR_PROC_LABEL mercury_drive__cd_copy_pcm_5_p_0

	MR_Integer I;
	MR_Integer V;

	I = Src_6 ;
		{
V = (unsigned long long) I < md_rom_size ? md_rom[(unsigned)I] : 255;

		;}
#undef MR_PROC_LABEL
	 Var_14  = V;
}
{
#define MR_PROC_LABEL mercury_drive__cd_copy_pcm_5_p_0

	MR_Integer I;
	MR_Integer V;
	MR_Word IO0;
	MR_Word IO;

	I = Var_13 ;
	V = Var_14 ;
	IO0 = (MR_Word)(MR_Integer) 0 ;
		{
md_cells[(unsigned) I] = (unsigned) V; IO = IO0;

		;}
#undef MR_PROC_LABEL
}
      Var_23 = (MR_Integer) 1;
      Var_19 = (MR_Integer) ((MR_Unsigned) Src_6 + (MR_Unsigned) Var_23);
      Var_24 = (MR_Integer) 1;
      Var_20 = (MR_Integer) ((MR_Unsigned) Dst_7 + (MR_Unsigned) Var_24);
      Var_25 = (MR_Integer) 1;
      Var_21 = (MR_Integer) ((MR_Unsigned) N_8 - (MR_Unsigned) Var_25);
      // direct tailcall eliminated
      ;
      next_value_of_Src_6 = Var_19;
      next_value_of_Dst_7 = Var_20;
      next_value_of_N_8 = Var_21;
      Src_6 = next_value_of_Src_6;
      Dst_7 = next_value_of_Dst_7;
      N_8 = next_value_of_N_8;
      continue;
    }
    break;
  }
}

static void MR_CALL 
mercury_drive__bus_write_5_p_0(
  MR_Integer A0_6,
  MR_Integer S_7,
  MR_Integer V0_8)
{
  while (MR_TRUE)
  {
    MR_bool succeeded;
    MR_Integer A_10;
    MR_Integer V_11;
    MR_Integer Var_16 = (MR_Integer) 16777215;
    MR_Integer Var_17;

    // setup for model_det tailcalls optimized into a loop
    ;
    A_10 = (A0_6 & Var_16);
    Var_17 = mercury_drive__mask_1_f_0(S_7);
    V_11 = (V0_8 & Var_17);
    succeeded = (S_7 == (MR_Integer) 4);
    if (succeeded)
    {
      MR_Integer Var_18 = (MR_Integer) 2;
      MR_Integer Var_19;
      MR_Integer Var_21 = (MR_Integer) 16;
      MR_Integer Var_22;
      MR_Integer Var_23;
      MR_Integer Var_25;
      MR_Integer next_value_of_A0_6;
      MR_Integer next_value_of_S_7;
      MR_Integer next_value_of_V0_8;

      Var_19 = (V_11 >> Var_21);
      mercury_drive__bus_write_5_p_0(A_10, Var_18, Var_19);
      Var_25 = (MR_Integer) 2;
      Var_22 = (MR_Integer) ((MR_Unsigned) A_10 + (MR_Unsigned) Var_25);
      Var_23 = (MR_Integer) 2;
      // direct tailcall eliminated
      ;
      next_value_of_A0_6 = Var_22;
      next_value_of_S_7 = Var_23;
      next_value_of_V0_8 = V_11;
      A0_6 = next_value_of_A0_6;
      S_7 = next_value_of_S_7;
      V0_8 = next_value_of_V0_8;
      continue;
    }
    else
    {
      MR_Integer Hw_12;
      MR_Integer Var_26 = (MR_Integer) 55;
      MR_Integer Var_28;

      mercury_drive__rd_4_p_0(Var_26, &Hw_12);
      succeeded = (Hw_12 == (MR_Integer) 1);
      if (succeeded)
      {
        Var_28 = (MR_Integer) 4194304;
        succeeded = (A_10 < Var_28);
      }
      if (succeeded)
        mercury_drive__cd_main_write_5_p_0(A_10, S_7, V_11);
      else
      {
        MR_Integer Var_30;
        MR_Integer Var_31;

        succeeded = (Hw_12 == (MR_Integer) 1);
        if (succeeded)
        {
          Var_30 = (MR_Integer) 10559488;
          succeeded = (A_10 >= Var_30);
          if (succeeded)
          {
            Var_31 = (MR_Integer) 10559536;
            succeeded = (A_10 < Var_31);
          }
        }
        if (succeeded)
          mercury_drive__cd_ga_main_write_5_p_0(A_10, S_7, V_11);
        else
        {
          MR_Integer Var_33;
          MR_Integer Var_34;

          succeeded = (Hw_12 == (MR_Integer) 2);
          if (succeeded)
          {
            Var_33 = (MR_Integer) 8650752;
            succeeded = (A_10 >= Var_33);
            if (succeeded)
            {
              Var_34 = (MR_Integer) 8912896;
              succeeded = (A_10 < Var_34);
            }
          }
          if (succeeded)
            mercury_drive__x32_68k_write_fb_5_p_0(A_10, S_7, V_11);
          else
          {
            MR_Integer Var_36;
            MR_Integer Var_37;

            succeeded = (Hw_12 == (MR_Integer) 2);
            if (succeeded)
            {
              Var_36 = (MR_Integer) 10572032;
              succeeded = (A_10 >= Var_36);
              if (succeeded)
              {
                Var_37 = (MR_Integer) 10572800;
                succeeded = (A_10 < Var_37);
              }
            }
            if (succeeded)
              mercury_drive__x32_68k_reg_write_5_p_0(A_10, S_7, V_11);
            else
            {
              MR_Integer Var_39 = (MR_Integer) 14680064;

              succeeded = (A_10 >= Var_39);
              if (succeeded)
              {
                succeeded = (S_7 == (MR_Integer) 1);
                if (succeeded)
                {
                  MR_Integer Var_40;
                  MR_Integer Var_42;
                  MR_Integer Var_43;
                  MR_Integer Var_44;

                  Var_42 = mercury_drive__ram_0_f_0();
                  Var_44 = (MR_Integer) 65535;
                  Var_43 = (A_10 & Var_44);
                  Var_40 = (MR_Integer) ((MR_Unsigned) Var_42 + (MR_Unsigned) Var_43);
                  mercury_drive__wr_4_p_0(Var_40, V_11);
                }
                else
                {
                  MR_Integer Var_45;
                  MR_Integer Var_46;
                  MR_Integer Var_48;
                  MR_Integer Var_49;
                  MR_Integer Var_50;
                  MR_Integer Var_51;
                  MR_Integer Var_52;
                  MR_Integer Var_53;
                  MR_Integer Var_55;
                  MR_Integer Var_56;
                  MR_Integer Var_57;
                  MR_Integer Var_58;
                  MR_Integer Var_59;
                  MR_Integer Var_60;

                  Var_48 = mercury_drive__ram_0_f_0();
                  Var_50 = (MR_Integer) 65535;
                  Var_49 = (A_10 & Var_50);
                  Var_45 = (MR_Integer) ((MR_Unsigned) Var_48 + (MR_Unsigned) Var_49);
                  Var_51 = (MR_Integer) 8;
                  Var_46 = (V_11 >> Var_51);
                  mercury_drive__wr_4_p_0(Var_45, Var_46);
                  Var_55 = mercury_drive__ram_0_f_0();
                  Var_58 = (MR_Integer) 1;
                  Var_57 = (MR_Integer) ((MR_Unsigned) A_10 + (MR_Unsigned) Var_58);
                  Var_59 = (MR_Integer) 65535;
                  Var_56 = (Var_57 & Var_59);
                  Var_52 = (MR_Integer) ((MR_Unsigned) Var_55 + (MR_Unsigned) Var_56);
                  Var_60 = (MR_Integer) 255;
                  Var_53 = (V_11 & Var_60);
                  mercury_drive__wr_4_p_0(Var_52, Var_53);
                }
              }
              else
              {
                MR_Integer Var_61 = (MR_Integer) 12582912;
                MR_Integer Var_62;

                succeeded = (A_10 >= Var_61);
                if (succeeded)
                {
                  Var_62 = (MR_Integer) 14680064;
                  succeeded = (A_10 < Var_62);
                }
                if (succeeded)
                {
                  MR_Integer P_13;
                  MR_Integer Var_63 = (MR_Integer) 31;
                  MR_Integer Var_64;

                  P_13 = (A_10 & Var_63);
                  Var_64 = (MR_Integer) 4;
                  succeeded = (P_13 < Var_64);
                  if (succeeded)
                    mercury_drive__vdp_data_3_p_0(V_11);
                  else
                  {
                    MR_Integer Var_66 = (MR_Integer) 8;

                    succeeded = (P_13 < Var_66);
                    if (succeeded)
                      mercury_drive__vdp_control_3_p_0(V_11);
                    else
                    {
                      MR_Integer Var_68 = (MR_Integer) 16;
                      MR_Integer Var_69;

                      succeeded = (P_13 >= Var_68);
                      if (succeeded)
                      {
                        Var_69 = (MR_Integer) 23;
                        succeeded = (P_13 <= Var_69);
                      }
                      if (succeeded)
                      {
                        MR_Integer Var_70;
                        MR_Integer Var_72 = (MR_Integer) 255;

                        Var_70 = (V_11 & Var_72);
                        mercury_drive__psg_write_3_p_0(Var_70);
                      }
                    }
                  }
                }
                else
                {
                  succeeded = (A_10 == (MR_Integer) 10551299);
                  if (succeeded)
                  {
                    MR_Integer Var_73 = (MR_Integer) 31;
                    MR_Integer Var_74;
                    MR_Integer Var_76 = (MR_Integer) 127;

                    Var_74 = (V_11 & Var_76);
                    mercury_drive__wr_4_p_0(Var_73, Var_74);
                  }
                  else
                  {
                    succeeded = (A_10 == (MR_Integer) 10551305);
                    if (succeeded)
                    {
                      MR_Integer Var_77 = (MR_Integer) 32;
                      MR_Integer Var_78;
                      MR_Integer Var_80 = (MR_Integer) 127;

                      Var_78 = (V_11 & Var_80);
                      mercury_drive__wr_4_p_0(Var_77, Var_78);
                    }
                    else
                    {
                      succeeded = (A_10 == (MR_Integer) 10555648);
                      if (succeeded)
                      {
                        MR_Integer Var_81 = (MR_Integer) 41;
                        MR_Integer Var_82;

                        succeeded = (V_11 == (MR_Integer) 0);
                        if (succeeded)
                          Var_82 = (MR_Integer) 0;
                        else
                          Var_82 = (MR_Integer) 1;
                        mercury_drive__wr_4_p_0(Var_81, Var_82);
                      }
                      else
                      {
                        succeeded = (A_10 == (MR_Integer) 10555904);
                        if (succeeded)
                        {
                          MR_Integer Var_84 = (MR_Integer) 42;
                          MR_Integer Var_85;

                          succeeded = (V_11 == (MR_Integer) 0);
                          if (succeeded)
                            Var_85 = (MR_Integer) 0;
                          else
                            Var_85 = (MR_Integer) 1;
                          mercury_drive__wr_4_p_0(Var_84, Var_85);
                          succeeded = (V_11 == (MR_Integer) 0);
                          if (succeeded)
                          {
                            MR_Integer Var_87;
                            MR_Integer Var_88;
                            MR_Integer Var_90;
                            MR_Integer Var_91;
                            MR_Integer Var_92;
                            MR_Integer Var_93;
                            MR_Integer Var_95;
                            MR_Integer Var_96;

                            Var_87 = mercury_drive__z_0_f_0();
                            Var_90 = mercury_drive__z_0_f_0();
                            Var_91 = (MR_Integer) 41;
                            Var_88 = (MR_Integer) ((MR_Unsigned) Var_90 + (MR_Unsigned) Var_91);
                            mercury_drive__clear_4_p_0(Var_87, Var_88);
                            Var_95 = mercury_drive__z_0_f_0();
                            Var_96 = (MR_Integer) 10;
                            Var_92 = (MR_Integer) ((MR_Unsigned) Var_95 + (MR_Unsigned) Var_96);
                            Var_93 = (MR_Integer) 65535;
                            mercury_drive__wr_4_p_0(Var_92, Var_93);
                          }
                        }
                        else
                        {
                          MR_Integer Var_97 = (MR_Integer) 10485760;
                          MR_Integer Var_98;

                          succeeded = (A_10 >= Var_97);
                          if (succeeded)
                          {
                            Var_98 = (MR_Integer) 10493952;
                            succeeded = (A_10 < Var_98);
                          }
                          if (succeeded)
                          {
                            MR_Integer Var_99;
                            MR_Integer Var_100;
                            MR_Integer Var_102;
                            MR_Integer Var_103;
                            MR_Integer Var_104;

                            Var_102 = mercury_drive__zram_0_f_0();
                            Var_104 = (MR_Integer) 8191;
                            Var_103 = (A_10 & Var_104);
                            Var_99 = (MR_Integer) ((MR_Unsigned) Var_102 + (MR_Unsigned) Var_103);
                            succeeded = (S_7 == (MR_Integer) 2);
                            if (succeeded)
                            {
                              MR_Integer Var_105 = (MR_Integer) 8;

                              Var_100 = (V_11 >> Var_105);
                            }
                            else
                              Var_100 = V_11;
                            mercury_drive__wr_4_p_0(Var_99, Var_100);
                          }
                          else
                          {
                            MR_Integer Var_106 = (MR_Integer) 10502144;
                            MR_Integer Var_107;

                            succeeded = (A_10 >= Var_106);
                            if (succeeded)
                            {
                              Var_107 = (MR_Integer) 10502147;
                              succeeded = (A_10 <= Var_107);
                            }
                            if (succeeded)
                            {
                              MR_Integer Var_108;
                              MR_Integer Var_109;
                              MR_Integer Var_111 = (MR_Integer) 3;
                              MR_Integer Var_112;

                              Var_108 = (A_10 & Var_111);
                              Var_112 = (MR_Integer) 255;
                              Var_109 = (V_11 & Var_112);
                              mercury_drive__ym_write_4_p_0(Var_108, Var_109);
                            }
                          }
                        }
                      }
                    }
                  }
                }
              }
            }
          }
        }
      }
    }
    break;
  }
}

static void MR_CALL 
mercury_drive__x32_68k_reg_write_5_p_0(
  MR_Integer A_6,
  MR_Integer S_7,
  MR_Integer V_8)
{
  {
    MR_bool succeeded;
    MR_Integer Off_10;
    MR_Integer Var_15 = (MR_Integer) 10571776;

    Off_10 = (MR_Integer) ((MR_Unsigned) A_6 - (MR_Unsigned) Var_15);
    succeeded = (S_7 == (MR_Integer) 2);
    if (succeeded)
    {
      MR_Integer Var_16 = (MR_Integer) 2;
      MR_Integer Var_17;
      MR_Integer Var_19 = (MR_Integer) 1022;

      Var_17 = (Off_10 & Var_19);
      mercury_drive__x32_reg_write16_5_p_0(Var_16, Var_17, V_8);
    }
    else
    {
      MR_Integer Old_11;
      MR_Integer NW_12;
      MR_Integer Var_20;
      MR_Integer Var_22 = (MR_Integer) 1022;
      MR_Integer Var_35;
      MR_Integer Var_36;
      MR_Integer Var_38;
      MR_Integer Var_23;
      MR_Integer Var_24;

      Var_20 = (Off_10 & Var_22);
      mercury_drive__x32_reg_read16_4_p_0(Var_20, &Old_11);
      Var_24 = (MR_Integer) 1;
      Var_23 = (A_6 & Var_24);
      succeeded = (Var_23 == (MR_Integer) 0);
      if (succeeded)
      {
        MR_Integer Var_25;
        MR_Integer Var_26 = (MR_Integer) 255;
        MR_Integer Var_27;
        MR_Integer Var_28;
        MR_Integer Var_29;
        MR_Integer Var_30;

        Var_25 = (Old_11 & Var_26);
        Var_29 = (MR_Integer) 255;
        Var_28 = (V_8 & Var_29);
        Var_30 = (MR_Integer) 8;
        Var_27 = (Var_28 << Var_30);
        NW_12 = (Var_25 | Var_27);
      }
      else
      {
        MR_Integer Var_31;
        MR_Integer Var_32 = (MR_Integer) 65280;
        MR_Integer Var_33;
        MR_Integer Var_34;

        Var_31 = (Old_11 & Var_32);
        Var_34 = (MR_Integer) 255;
        Var_33 = (V_8 & Var_34);
        NW_12 = (Var_31 | Var_33);
      }
      Var_35 = (MR_Integer) 2;
      Var_38 = (MR_Integer) 1022;
      Var_36 = (Off_10 & Var_38);
      mercury_drive__x32_reg_write16_5_p_0(Var_35, Var_36, NW_12);
    }
  }
}

static void MR_CALL 
mercury_drive__x32_reg_write16_5_p_0(
  MR_Integer Who_6,
  MR_Integer Off_7,
  MR_Integer V0_8)
{
  {
    MR_bool succeeded;
    MR_Integer V_10;
    MR_Integer Var_18 = (MR_Integer) 65535;

    V_10 = (V0_8 & Var_18);
    succeeded = (Off_7 == (MR_Integer) 256);
    if (succeeded)
    {
      MR_Integer Old_11;
      MR_Integer Var_19;
      MR_Integer Var_21;
      MR_Integer Var_22;

      Var_21 = mercury_drive__x32_0_f_0();
      Var_22 = (MR_Integer) 0;
      Var_19 = (MR_Integer) ((MR_Unsigned) Var_21 + (MR_Unsigned) Var_22);
      mercury_drive__rd_4_p_0(Var_19, &Old_11);
      succeeded = (Who_6 == (MR_Integer) 2);
      if (succeeded)
      {
        MR_Integer Var_23;
        MR_Integer Var_24;
        MR_Integer Var_26;
        MR_Integer Var_27;
        MR_Integer Var_28;
        MR_Integer Var_29;
        MR_Integer Var_30;
        MR_Integer Var_31;

        Var_26 = mercury_drive__x32_0_f_0();
        Var_27 = (MR_Integer) 0;
        Var_23 = (MR_Integer) ((MR_Unsigned) Var_26 + (MR_Unsigned) Var_27);
        Var_29 = (MR_Integer) 252;
        Var_28 = (Old_11 & Var_29);
        Var_31 = (MR_Integer) 32771;
        Var_30 = (V_10 & Var_31);
        Var_24 = (Var_28 | Var_30);
        mercury_drive__wr_4_p_0(Var_23, Var_24);
      }
      else
      {
        MR_Integer Var_32;
        MR_Integer Var_33;
        MR_Integer Var_35;
        MR_Integer Var_36;
        MR_Integer Var_37;
        MR_Integer Var_38;
        MR_Integer Var_39;
        MR_Integer Var_40;
        MR_Integer Var_41;
        MR_Integer Var_42;
        MR_Integer Var_44;
        MR_Integer Var_45;
        MR_Integer Var_46;
        MR_Integer Var_47;

        Var_35 = mercury_drive__x32_0_f_0();
        Var_36 = (MR_Integer) 0;
        Var_32 = (MR_Integer) ((MR_Unsigned) Var_35 + (MR_Unsigned) Var_36);
        Var_38 = (MR_Integer) 255;
        Var_37 = (Old_11 & Var_38);
        Var_40 = (MR_Integer) 32768;
        Var_39 = (V_10 & Var_40);
        Var_33 = (Var_37 | Var_39);
        mercury_drive__wr_4_p_0(Var_32, Var_33);
        Var_45 = mercury_drive__x32_0_f_0();
        Var_46 = (MR_Integer) 3;
        Var_44 = (MR_Integer) ((MR_Unsigned) Var_45 + (MR_Unsigned) Var_46);
        Var_41 = (MR_Integer) ((MR_Unsigned) Var_44 + (MR_Unsigned) Who_6);
        Var_47 = (MR_Integer) 15;
        Var_42 = (V_10 & Var_47);
        mercury_drive__wr_4_p_0(Var_41, Var_42);
      }
    }
    else
    {
      succeeded = (Off_7 == (MR_Integer) 258);
      if (succeeded)
      {
        MR_Integer Var_48;
        MR_Integer Var_50;
        MR_Integer Var_51;

        Var_50 = mercury_drive__x32_0_f_0();
        Var_51 = (MR_Integer) 1;
        Var_48 = (MR_Integer) ((MR_Unsigned) Var_50 + (MR_Unsigned) Var_51);
        mercury_drive__wr_4_p_0(Var_48, V_10);
        succeeded = (Who_6 == (MR_Integer) 2);
        if (succeeded)
        {
          MR_Integer Var_52;
          MR_Integer Var_53 = (MR_Integer) 1;
          MR_Integer Var_57;
          MR_Integer Var_58;

          Var_52 = (V_10 & Var_53);
          succeeded = (Var_52 != (MR_Integer) 0);
          if (succeeded)
          {
            MR_Integer Var_54 = (MR_Integer) 0;
            MR_Integer Var_55 = (MR_Integer) 1;

            mercury_drive__x32_fire_irq_4_p_0(Var_54, Var_55);
          }
          Var_58 = (MR_Integer) 2;
          Var_57 = (V_10 & Var_58);
          succeeded = (Var_57 != (MR_Integer) 0);
          if (succeeded)
          {
            MR_Integer Var_59 = (MR_Integer) 1;
            MR_Integer Var_60 = (MR_Integer) 1;

            mercury_drive__x32_fire_irq_4_p_0(Var_59, Var_60);
          }
        }
      }
      else
      {
        succeeded = (Off_7 == (MR_Integer) 260);
        if (succeeded)
        {
          MR_Integer Var_62;
          MR_Integer Var_63;
          MR_Integer Var_65;
          MR_Integer Var_66;
          MR_Integer Var_67;

          Var_65 = mercury_drive__x32_0_f_0();
          Var_66 = (MR_Integer) 2;
          Var_62 = (MR_Integer) ((MR_Unsigned) Var_65 + (MR_Unsigned) Var_66);
          Var_67 = (MR_Integer) 3;
          Var_63 = (V_10 & Var_67);
          mercury_drive__wr_4_p_0(Var_62, Var_63);
        }
        else
        {
          MR_Integer Var_68 = (MR_Integer) 2;
          MR_Integer Var_69;
          MR_Integer Var_70;

          succeeded = (Who_6 < Var_68);
          if (succeeded)
          {
            Var_69 = (MR_Integer) 276;
            succeeded = (Off_7 >= Var_69);
            if (succeeded)
            {
              Var_70 = (MR_Integer) 284;
              succeeded = (Off_7 <= Var_70);
            }
          }
          if (succeeded)
          {
            MR_Integer Bit_12;
            MR_Integer P_13;
            MR_Integer Var_71;
            MR_Integer Var_73;
            MR_Integer Var_74;
            MR_Integer Var_75;
            MR_Integer Var_76;
            MR_Integer Var_77;
            MR_Integer Var_79;
            MR_Integer Var_80;
            MR_Integer Var_81;
            MR_Integer Var_82;
            MR_Integer Var_83;
            MR_Integer Var_84;

            succeeded = (Off_7 == (MR_Integer) 278);
            if (succeeded)
              Bit_12 = (MR_Integer) 3;
            else
            {
              succeeded = (Off_7 == (MR_Integer) 280);
              if (succeeded)
                Bit_12 = (MR_Integer) 2;
              else
              {
                succeeded = (Off_7 == (MR_Integer) 282);
                if (succeeded)
                  Bit_12 = (MR_Integer) 1;
                else
                  Bit_12 = (MR_Integer) 0;
              }
            }
            Var_74 = mercury_drive__x32_0_f_0();
            Var_75 = (MR_Integer) 5;
            Var_73 = (MR_Integer) ((MR_Unsigned) Var_74 + (MR_Unsigned) Var_75);
            Var_71 = (MR_Integer) ((MR_Unsigned) Var_73 + (MR_Unsigned) Who_6);
            mercury_drive__rd_4_p_0(Var_71, &P_13);
            Var_80 = mercury_drive__x32_0_f_0();
            Var_81 = (MR_Integer) 5;
            Var_79 = (MR_Integer) ((MR_Unsigned) Var_80 + (MR_Unsigned) Var_81);
            Var_76 = (MR_Integer) ((MR_Unsigned) Var_79 + (MR_Unsigned) Who_6);
            Var_84 = (MR_Integer) 1;
            Var_83 = mercury__int__f_60_60_2_f_0(Var_84, Bit_12);
            Var_82 = ~(Var_83);
            Var_77 = (P_13 & Var_82);
            mercury_drive__wr_4_p_0(Var_76, Var_77);
          }
          else
          {
            MR_Integer Var_85 = (MR_Integer) 288;
            MR_Integer Var_86;

            succeeded = (Off_7 >= Var_85);
            if (succeeded)
            {
              Var_86 = (MR_Integer) 304;
              succeeded = (Off_7 < Var_86);
            }
            if (succeeded)
            {
              MR_Integer Var_87;
              MR_Integer Var_89;
              MR_Integer Var_90;
              MR_Integer Var_91;
              MR_Integer Var_92;
              MR_Integer Var_93;
              MR_Integer Var_94;
              MR_Integer Var_95;

              Var_90 = mercury_drive__x32_0_f_0();
              Var_91 = (MR_Integer) 8;
              Var_89 = (MR_Integer) ((MR_Unsigned) Var_90 + (MR_Unsigned) Var_91);
              Var_94 = (MR_Integer) 288;
              Var_93 = (MR_Integer) ((MR_Unsigned) Off_7 - (MR_Unsigned) Var_94);
              Var_95 = (MR_Integer) 1;
              Var_92 = (Var_93 >> Var_95);
              Var_87 = (MR_Integer) ((MR_Unsigned) Var_89 + (MR_Unsigned) Var_92);
              mercury_drive__wr_4_p_0(Var_87, V_10);
            }
            else
            {
              succeeded = (Off_7 == (MR_Integer) 304);
              if (succeeded)
              {
                MR_Integer Var_96;
                MR_Integer Var_98;
                MR_Integer Var_99;

                Var_98 = mercury_drive__x32_0_f_0();
                Var_99 = (MR_Integer) 32;
                Var_96 = (MR_Integer) ((MR_Unsigned) Var_98 + (MR_Unsigned) Var_99);
                mercury_drive__wr_4_p_0(Var_96, V_10);
              }
              else
              {
                succeeded = (Off_7 == (MR_Integer) 306);
                if (succeeded)
                {
                  MR_Integer Var_100;
                  MR_Integer Var_101;
                  MR_Integer Var_103;
                  MR_Integer Var_104;
                  MR_Integer Var_105;
                  MR_Integer Var_106;
                  MR_Integer Var_107;

                  Var_103 = mercury_drive__x32_0_f_0();
                  Var_104 = (MR_Integer) 33;
                  Var_100 = (MR_Integer) ((MR_Unsigned) Var_103 + (MR_Unsigned) Var_104);
                  Var_105 = (MR_Integer) 4;
                  Var_107 = (MR_Integer) 4095;
                  Var_106 = (V_10 & Var_107);
                  Var_101 = mercury__int__max_2_f_0(Var_105, Var_106);
                  mercury_drive__wr_4_p_0(Var_100, Var_101);
                }
                else
                {
                  succeeded = (Off_7 == (MR_Integer) 308);
                  if (succeeded)
                  {
                    MR_Integer Var_108;
                    MR_Integer Var_110;
                    MR_Integer Var_111;
                    MR_Integer Var_112;
                    MR_Integer Var_113;
                    MR_Integer Var_115;
                    MR_Integer Var_116;

                    Var_110 = mercury_drive__x32_0_f_0();
                    Var_111 = (MR_Integer) 34;
                    Var_108 = (MR_Integer) ((MR_Unsigned) Var_110 + (MR_Unsigned) Var_111);
                    mercury_drive__wr_4_p_0(Var_108, V_10);
                    Var_115 = mercury_drive__x32_0_f_0();
                    Var_116 = (MR_Integer) 38;
                    Var_112 = (MR_Integer) ((MR_Unsigned) Var_115 + (MR_Unsigned) Var_116);
                    Var_113 = (MR_Integer) 1;
                    mercury_drive__wr_4_p_0(Var_112, Var_113);
                    mercury_drive__x32_pwm_commit_2_p_0();
                  }
                  else
                  {
                    succeeded = (Off_7 == (MR_Integer) 310);
                    if (succeeded)
                    {
                      MR_Integer Var_118;
                      MR_Integer Var_120;
                      MR_Integer Var_121;
                      MR_Integer Var_122;
                      MR_Integer Var_123;
                      MR_Integer Var_125;
                      MR_Integer Var_126;

                      Var_120 = mercury_drive__x32_0_f_0();
                      Var_121 = (MR_Integer) 35;
                      Var_118 = (MR_Integer) ((MR_Unsigned) Var_120 + (MR_Unsigned) Var_121);
                      mercury_drive__wr_4_p_0(Var_118, V_10);
                      Var_125 = mercury_drive__x32_0_f_0();
                      Var_126 = (MR_Integer) 39;
                      Var_122 = (MR_Integer) ((MR_Unsigned) Var_125 + (MR_Unsigned) Var_126);
                      Var_123 = (MR_Integer) 1;
                      mercury_drive__wr_4_p_0(Var_122, Var_123);
                      mercury_drive__x32_pwm_commit_2_p_0();
                    }
                    else
                    {
                      succeeded = (Off_7 == (MR_Integer) 312);
                      if (succeeded)
                      {
                        MR_Integer Var_128;
                        MR_Integer Var_130;
                        MR_Integer Var_131;
                        MR_Integer Var_132;
                        MR_Integer Var_134;
                        MR_Integer Var_135;
                        MR_Integer Var_136;
                        MR_Integer Var_137;
                        MR_Integer Var_139;
                        MR_Integer Var_140;
                        MR_Integer Var_141;
                        MR_Integer Var_142;
                        MR_Integer Var_144;
                        MR_Integer Var_145;

                        Var_130 = mercury_drive__x32_0_f_0();
                        Var_131 = (MR_Integer) 34;
                        Var_128 = (MR_Integer) ((MR_Unsigned) Var_130 + (MR_Unsigned) Var_131);
                        mercury_drive__wr_4_p_0(Var_128, V_10);
                        Var_134 = mercury_drive__x32_0_f_0();
                        Var_135 = (MR_Integer) 35;
                        Var_132 = (MR_Integer) ((MR_Unsigned) Var_134 + (MR_Unsigned) Var_135);
                        mercury_drive__wr_4_p_0(Var_132, V_10);
                        Var_139 = mercury_drive__x32_0_f_0();
                        Var_140 = (MR_Integer) 38;
                        Var_136 = (MR_Integer) ((MR_Unsigned) Var_139 + (MR_Unsigned) Var_140);
                        Var_137 = (MR_Integer) 1;
                        mercury_drive__wr_4_p_0(Var_136, Var_137);
                        Var_144 = mercury_drive__x32_0_f_0();
                        Var_145 = (MR_Integer) 39;
                        Var_141 = (MR_Integer) ((MR_Unsigned) Var_144 + (MR_Unsigned) Var_145);
                        Var_142 = (MR_Integer) 1;
                        mercury_drive__wr_4_p_0(Var_141, Var_142);
                        mercury_drive__x32_pwm_commit_2_p_0();
                      }
                      else
                      {
                        succeeded = (Off_7 == (MR_Integer) 384);
                        if (succeeded)
                        {
                          MR_Integer Var_147;
                          MR_Integer Var_149;
                          MR_Integer Var_150;

                          Var_149 = mercury_drive__x32_0_f_0();
                          Var_150 = (MR_Integer) 16;
                          Var_147 = (MR_Integer) ((MR_Unsigned) Var_149 + (MR_Unsigned) Var_150);
                          mercury_drive__wr_4_p_0(Var_147, V_10);
                        }
                        else
                        {
                          succeeded = (Off_7 == (MR_Integer) 386);
                          if (succeeded)
                          {
                            MR_Integer Var_151;
                            MR_Integer Var_153;
                            MR_Integer Var_154;

                            Var_153 = mercury_drive__x32_0_f_0();
                            Var_154 = (MR_Integer) 17;
                            Var_151 = (MR_Integer) ((MR_Unsigned) Var_153 + (MR_Unsigned) Var_154);
                            mercury_drive__wr_4_p_0(Var_151, V_10);
                          }
                          else
                          {
                            succeeded = (Off_7 == (MR_Integer) 388);
                            if (succeeded)
                            {
                              MR_Integer Var_155;
                              MR_Integer Var_156;
                              MR_Integer Var_158;
                              MR_Integer Var_159;
                              MR_Integer Var_160;

                              Var_158 = mercury_drive__x32_0_f_0();
                              Var_159 = (MR_Integer) 18;
                              Var_155 = (MR_Integer) ((MR_Unsigned) Var_158 + (MR_Unsigned) Var_159);
                              Var_160 = (MR_Integer) 255;
                              Var_156 = (V_10 & Var_160);
                              mercury_drive__wr_4_p_0(Var_155, Var_156);
                            }
                            else
                            {
                              succeeded = (Off_7 == (MR_Integer) 390);
                              if (succeeded)
                              {
                                MR_Integer Var_161;
                                MR_Integer Var_163;
                                MR_Integer Var_164;

                                Var_163 = mercury_drive__x32_0_f_0();
                                Var_164 = (MR_Integer) 19;
                                Var_161 = (MR_Integer) ((MR_Unsigned) Var_163 + (MR_Unsigned) Var_164);
                                mercury_drive__wr_4_p_0(Var_161, V_10);
                              }
                              else
                              {
                                succeeded = (Off_7 == (MR_Integer) 392);
                                if (succeeded)
                                {
                                  MR_Integer Var_165;
                                  MR_Integer Var_167;
                                  MR_Integer Var_168;

                                  Var_167 = mercury_drive__x32_0_f_0();
                                  Var_168 = (MR_Integer) 20;
                                  Var_165 = (MR_Integer) ((MR_Unsigned) Var_167 + (MR_Unsigned) Var_168);
                                  mercury_drive__wr_4_p_0(Var_165, V_10);
                                  mercury_drive__x32_autofill_3_p_0(V_10);
                                }
                                else
                                {
                                  succeeded = (Off_7 == (MR_Integer) 394);
                                  if (succeeded)
                                  {
                                    MR_Integer FC_14;
                                    MR_Integer Mode_15;
                                    MR_Integer Var_170;
                                    MR_Integer Var_172;
                                    MR_Integer Var_173;
                                    MR_Integer Var_174;
                                    MR_Integer Var_176;
                                    MR_Integer Var_177;
                                    MR_Integer Var_178;
                                    MR_Integer Var_179;
                                    MR_Integer Var_181;
                                    MR_Integer Var_182;
                                    MR_Integer Var_183;

                                    Var_172 = mercury_drive__x32_0_f_0();
                                    Var_173 = (MR_Integer) 21;
                                    Var_170 = (MR_Integer) ((MR_Unsigned) Var_172 + (MR_Unsigned) Var_173);
                                    mercury_drive__rd_4_p_0(Var_170, &FC_14);
                                    Var_176 = mercury_drive__x32_0_f_0();
                                    Var_177 = (MR_Integer) 16;
                                    Var_174 = (MR_Integer) ((MR_Unsigned) Var_176 + (MR_Unsigned) Var_177);
                                    mercury_drive__rd_4_p_0(Var_174, &Mode_15);
                                    Var_181 = mercury_drive__x32_0_f_0();
                                    Var_182 = (MR_Integer) 22;
                                    Var_178 = (MR_Integer) ((MR_Unsigned) Var_181 + (MR_Unsigned) Var_182);
                                    Var_183 = (MR_Integer) 1;
                                    Var_179 = (V_10 & Var_183);
                                    mercury_drive__wr_4_p_0(Var_178, Var_179);
                                    {
                                      MR_Integer Var_186;
                                      MR_Integer Var_187 = (MR_Integer) 32768;

                                      Var_186 = (FC_14 & Var_187);
                                      succeeded = (Var_186 != (MR_Integer) 0);
                                    }
                                    if (!(succeeded))
                                    {
                                      MR_Integer Var_184;
                                      MR_Integer Var_185 = (MR_Integer) 3;

                                      Var_184 = (Mode_15 & Var_185);
                                      succeeded = (Var_184 == (MR_Integer) 0);
                                    }
                                    if (succeeded)
                                    {
                                      MR_Integer Var_188;
                                      MR_Integer Var_189;
                                      MR_Integer Var_191;
                                      MR_Integer Var_192;
                                      MR_Integer Var_193;
                                      MR_Integer Var_194;
                                      MR_Integer Var_195;
                                      MR_Integer Var_196;

                                      Var_191 = mercury_drive__x32_0_f_0();
                                      Var_192 = (MR_Integer) 21;
                                      Var_188 = (MR_Integer) ((MR_Unsigned) Var_191 + (MR_Unsigned) Var_192);
                                      Var_194 = (MR_Integer) 65534;
                                      Var_193 = (FC_14 & Var_194);
                                      Var_196 = (MR_Integer) 1;
                                      Var_195 = (V_10 & Var_196);
                                      Var_189 = (Var_193 | Var_195);
                                      mercury_drive__wr_4_p_0(Var_188, Var_189);
                                    }
                                  }
                                  else
                                  {
                                    MR_Integer Var_197 = (MR_Integer) 512;
                                    MR_Integer Var_198;

                                    succeeded = (Off_7 >= Var_197);
                                    if (succeeded)
                                    {
                                      Var_198 = (MR_Integer) 1024;
                                      succeeded = (Off_7 < Var_198);
                                    }
                                    if (succeeded)
                                    {
                                      MR_Integer Var_199;
                                      MR_Integer Var_201;
                                      MR_Integer Var_202 = (MR_Integer) 512;
                                      MR_Integer Var_203;

                                      Var_201 = (MR_Integer) ((MR_Unsigned) Off_7 - (MR_Unsigned) Var_202);
                                      Var_203 = (MR_Integer) 1;
                                      Var_199 = (Var_201 >> Var_203);
                                      mercury_drive__x32_update_cram_4_p_0(Var_199, V_10);
                                    }
                                  }
                                }
                              }
                            }
                          }
                        }
                      }
                    }
                  }
                }
              }
            }
          }
        }
      }
    }
  }
}

static void MR_CALL 
mercury_drive__x32_fire_irq_4_p_0(
  MR_Integer C_5,
  MR_Integer Bit_6)
{
  {
    MR_bool succeeded;
    MR_Integer Mask_8;
    MR_Integer Var_12;
    MR_Integer Var_14;
    MR_Integer Var_15 = (MR_Integer) 299392;
    MR_Integer Var_16 = (MR_Integer) 3;
    MR_Integer Var_17;
    MR_Integer Var_18;
    MR_Integer Var_19;

    Var_14 = (MR_Integer) ((MR_Unsigned) Var_15 + (MR_Unsigned) Var_16);
    Var_12 = (MR_Integer) ((MR_Unsigned) Var_14 + (MR_Unsigned) C_5);
{
#define MR_PROC_LABEL mercury_drive__x32_fire_irq_4_p_0

	MR_Integer I;
	MR_Integer V;
	MR_Word IO0;
	MR_Word IO;

	I = Var_12 ;
	IO0 = (MR_Word)(MR_Integer) 0 ;
		{
V = md_cells[(unsigned) I]; IO = IO0;

		;}
#undef MR_PROC_LABEL
	 Mask_8  = V;
}
    Var_19 = (MR_Integer) 1;
    Var_18 = mercury__int__f_60_60_2_f_0(Var_19, Bit_6);
    Var_17 = (Mask_8 & Var_18);
    succeeded = (Var_17 != (MR_Integer) 0);
    if (succeeded)
    {
      MR_Integer P_9;
      MR_Integer Var_20;
      MR_Integer Var_22;
      MR_Integer Var_23 = (MR_Integer) 299392;
      MR_Integer Var_24 = (MR_Integer) 5;
      MR_Integer Var_25;
      MR_Integer Var_26;
      MR_Integer Var_28;
      MR_Integer Var_29;
      MR_Integer Var_30;
      MR_Integer Var_31;
      MR_Integer Var_32;

      Var_22 = (MR_Integer) ((MR_Unsigned) Var_23 + (MR_Unsigned) Var_24);
      Var_20 = (MR_Integer) ((MR_Unsigned) Var_22 + (MR_Unsigned) C_5);
{
#define MR_PROC_LABEL mercury_drive__x32_fire_irq_4_p_0

	MR_Integer I;
	MR_Integer V;
	MR_Word IO0;
	MR_Word IO;

	I = Var_20 ;
	IO0 = (MR_Word)(MR_Integer) 0 ;
		{
V = md_cells[(unsigned) I]; IO = IO0;

		;}
#undef MR_PROC_LABEL
	 P_9  = V;
}
      Var_29 = (MR_Integer) 299392;
      Var_30 = (MR_Integer) 5;
      Var_28 = (MR_Integer) ((MR_Unsigned) Var_29 + (MR_Unsigned) Var_30);
      Var_25 = (MR_Integer) ((MR_Unsigned) Var_28 + (MR_Unsigned) C_5);
      Var_32 = (MR_Integer) 1;
      Var_31 = mercury__int__f_60_60_2_f_0(Var_32, Bit_6);
      Var_26 = (P_9 | Var_31);
{
#define MR_PROC_LABEL mercury_drive__x32_fire_irq_4_p_0

	MR_Integer I;
	MR_Integer V;
	MR_Word IO0;
	MR_Word IO;

	I = Var_25 ;
	V = Var_26 ;
	IO0 = (MR_Word)(MR_Integer) 0 ;
		{
md_cells[(unsigned) I] = (unsigned) V; IO = IO0;

		;}
#undef MR_PROC_LABEL
}
    }
  }
}

static void MR_CALL 
mercury_drive__x32_pwm_commit_2_p_0(void)
{
  {
    MR_bool succeeded;
    MR_Integer LP_4;
    MR_Integer RP_5;
    MR_Integer Var_11;
    MR_Integer Var_13 = (MR_Integer) 299392;
    MR_Integer Var_14 = (MR_Integer) 38;
    MR_Integer Var_15;
    MR_Integer Var_17;
    MR_Integer Var_18;

    Var_11 = (MR_Integer) ((MR_Unsigned) Var_13 + (MR_Unsigned) Var_14);
{
#define MR_PROC_LABEL mercury_drive__x32_pwm_commit_2_p_0

	MR_Integer I;
	MR_Integer V;
	MR_Word IO0;
	MR_Word IO;

	I = Var_11 ;
	IO0 = (MR_Word)(MR_Integer) 0 ;
		{
V = md_cells[(unsigned) I]; IO = IO0;

		;}
#undef MR_PROC_LABEL
	 LP_4  = V;
}
    Var_17 = (MR_Integer) 299392;
    Var_18 = (MR_Integer) 39;
    Var_15 = (MR_Integer) ((MR_Unsigned) Var_17 + (MR_Unsigned) Var_18);
{
#define MR_PROC_LABEL mercury_drive__x32_pwm_commit_2_p_0

	MR_Integer I;
	MR_Integer V;
	MR_Word IO0;
	MR_Word IO;

	I = Var_15 ;
	IO0 = (MR_Word)(MR_Integer) 0 ;
		{
V = md_cells[(unsigned) I]; IO = IO0;

		;}
#undef MR_PROC_LABEL
	 RP_5  = V;
}
    succeeded = (LP_4 == (MR_Integer) 1);
    if (succeeded)
      succeeded = (RP_5 == (MR_Integer) 1);
    if (succeeded)
    {
      MR_Integer Idx_6;
      MR_Integer Var_19;
      MR_Integer Var_20;
      MR_Integer Var_22 = (MR_Integer) 299392;
      MR_Integer Var_23 = (MR_Integer) 38;
      MR_Integer Var_24;
      MR_Integer Var_25;
      MR_Integer Var_27;
      MR_Integer Var_28;
      MR_Integer Var_29;
      MR_Integer Var_31;
      MR_Integer Var_32;
      MR_Integer Var_33;

      Var_19 = (MR_Integer) ((MR_Unsigned) Var_22 + (MR_Unsigned) Var_23);
      Var_20 = (MR_Integer) 0;
{
#define MR_PROC_LABEL mercury_drive__x32_pwm_commit_2_p_0

	MR_Integer I;
	MR_Integer V;
	MR_Word IO0;
	MR_Word IO;

	I = Var_19 ;
	V = Var_20 ;
	IO0 = (MR_Word)(MR_Integer) 0 ;
		{
md_cells[(unsigned) I] = (unsigned) V; IO = IO0;

		;}
#undef MR_PROC_LABEL
}
      Var_27 = (MR_Integer) 299392;
      Var_28 = (MR_Integer) 39;
      Var_24 = (MR_Integer) ((MR_Unsigned) Var_27 + (MR_Unsigned) Var_28);
      Var_25 = (MR_Integer) 0;
{
#define MR_PROC_LABEL mercury_drive__x32_pwm_commit_2_p_0

	MR_Integer I;
	MR_Integer V;
	MR_Word IO0;
	MR_Word IO;

	I = Var_24 ;
	V = Var_25 ;
	IO0 = (MR_Word)(MR_Integer) 0 ;
		{
md_cells[(unsigned) I] = (unsigned) V; IO = IO0;

		;}
#undef MR_PROC_LABEL
}
      Var_31 = (MR_Integer) 299392;
      Var_32 = (MR_Integer) 36;
      Var_29 = (MR_Integer) ((MR_Unsigned) Var_31 + (MR_Unsigned) Var_32);
{
#define MR_PROC_LABEL mercury_drive__x32_pwm_commit_2_p_0

	MR_Integer I;
	MR_Integer V;
	MR_Word IO0;
	MR_Word IO;

	I = Var_29 ;
	IO0 = (MR_Word)(MR_Integer) 0 ;
		{
V = md_cells[(unsigned) I]; IO = IO0;

		;}
#undef MR_PROC_LABEL
	 Idx_6  = V;
}
      Var_33 = (MR_Integer) 4096;
      succeeded = (Idx_6 < Var_33);
      if (succeeded)
      {
        MR_Integer L_7;
        MR_Integer R_8;
        MR_Integer Var_34;
        MR_Integer Var_36 = (MR_Integer) 299392;
        MR_Integer Var_37 = (MR_Integer) 34;
        MR_Integer Var_38;
        MR_Integer Var_40;
        MR_Integer Var_41;
        MR_Integer Var_42;
        MR_Integer Var_44;
        MR_Integer Var_45;
        MR_Integer Var_46;
        MR_Integer Var_47;
        MR_Integer Var_49;
        MR_Integer Var_50;
        MR_Integer Var_51;
        MR_Integer Var_52;
        MR_Integer Var_53;
        MR_Integer Var_54;
        MR_Integer Var_55;
        MR_Integer Var_57;
        MR_Integer Var_58;
        MR_Integer Var_59;

        Var_34 = (MR_Integer) ((MR_Unsigned) Var_36 + (MR_Unsigned) Var_37);
{
#define MR_PROC_LABEL mercury_drive__x32_pwm_commit_2_p_0

	MR_Integer I;
	MR_Integer V;
	MR_Word IO0;
	MR_Word IO;

	I = Var_34 ;
	IO0 = (MR_Word)(MR_Integer) 0 ;
		{
V = md_cells[(unsigned) I]; IO = IO0;

		;}
#undef MR_PROC_LABEL
	 L_7  = V;
}
        Var_40 = (MR_Integer) 299392;
        Var_41 = (MR_Integer) 35;
        Var_38 = (MR_Integer) ((MR_Unsigned) Var_40 + (MR_Unsigned) Var_41);
{
#define MR_PROC_LABEL mercury_drive__x32_pwm_commit_2_p_0

	MR_Integer I;
	MR_Integer V;
	MR_Word IO0;
	MR_Word IO;

	I = Var_38 ;
	IO0 = (MR_Word)(MR_Integer) 0 ;
		{
V = md_cells[(unsigned) I]; IO = IO0;

		;}
#undef MR_PROC_LABEL
	 R_8  = V;
}
        Var_44 = (MR_Integer) 696320;
        Var_46 = (MR_Integer) 2;
        Var_45 = (MR_Integer) ((MR_Unsigned) Var_46 * (MR_Unsigned) Idx_6);
        Var_42 = (MR_Integer) ((MR_Unsigned) Var_44 + (MR_Unsigned) Var_45);
{
#define MR_PROC_LABEL mercury_drive__x32_pwm_commit_2_p_0

	MR_Integer I;
	MR_Integer V;
	MR_Word IO0;
	MR_Word IO;

	I = Var_42 ;
	V = L_7 ;
	IO0 = (MR_Word)(MR_Integer) 0 ;
		{
md_cells[(unsigned) I] = (unsigned) V; IO = IO0;

		;}
#undef MR_PROC_LABEL
}
        Var_50 = (MR_Integer) 696320;
        Var_52 = (MR_Integer) 2;
        Var_51 = (MR_Integer) ((MR_Unsigned) Var_52 * (MR_Unsigned) Idx_6);
        Var_49 = (MR_Integer) ((MR_Unsigned) Var_50 + (MR_Unsigned) Var_51);
        Var_53 = (MR_Integer) 1;
        Var_47 = (MR_Integer) ((MR_Unsigned) Var_49 + (MR_Unsigned) Var_53);
{
#define MR_PROC_LABEL mercury_drive__x32_pwm_commit_2_p_0

	MR_Integer I;
	MR_Integer V;
	MR_Word IO0;
	MR_Word IO;

	I = Var_47 ;
	V = R_8 ;
	IO0 = (MR_Word)(MR_Integer) 0 ;
		{
md_cells[(unsigned) I] = (unsigned) V; IO = IO0;

		;}
#undef MR_PROC_LABEL
}
        Var_57 = (MR_Integer) 299392;
        Var_58 = (MR_Integer) 36;
        Var_54 = (MR_Integer) ((MR_Unsigned) Var_57 + (MR_Unsigned) Var_58);
        Var_59 = (MR_Integer) 1;
        Var_55 = (MR_Integer) ((MR_Unsigned) Idx_6 + (MR_Unsigned) Var_59);
{
#define MR_PROC_LABEL mercury_drive__x32_pwm_commit_2_p_0

	MR_Integer I;
	MR_Integer V;
	MR_Word IO0;
	MR_Word IO;

	I = Var_54 ;
	V = Var_55 ;
	IO0 = (MR_Word)(MR_Integer) 0 ;
		{
md_cells[(unsigned) I] = (unsigned) V; IO = IO0;

		;}
#undef MR_PROC_LABEL
}
      }
    }
  }
}

static void MR_CALL 
mercury_drive__x32_autofill_3_p_0(
  MR_Integer Data_4)
{
  {
    MR_Integer Len0_6;
    MR_Integer Addr0_7;
    MR_Integer FC_8;
    MR_Integer DrawFB_9;
    MR_Integer NextAddr_10;
    MR_Integer Var_13;
    MR_Integer Var_15 = (MR_Integer) 299392;
    MR_Integer Var_16 = (MR_Integer) 18;
    MR_Integer Var_17;
    MR_Integer Var_19;
    MR_Integer Var_20;
    MR_Integer Var_21;
    MR_Integer Var_23;
    MR_Integer Var_24;
    MR_Integer Var_25;
    MR_Integer Var_26;
    MR_Integer Var_27;
    MR_Integer Var_28;
    MR_Integer Var_30;
    MR_Integer Var_31;
    MR_Integer Var_32;
    MR_Integer Var_33;
    MR_Integer Var_34;
    MR_Integer Var_35;
    MR_Integer Var_36;
    MR_Integer Var_37;
    MR_Integer Var_38;
    MR_Integer Var_40;
    MR_Integer Var_41;

    Var_13 = (MR_Integer) ((MR_Unsigned) Var_15 + (MR_Unsigned) Var_16);
{
#define MR_PROC_LABEL mercury_drive__x32_autofill_3_p_0

	MR_Integer I;
	MR_Integer V;
	MR_Word IO0;
	MR_Word IO;

	I = Var_13 ;
	IO0 = (MR_Word)(MR_Integer) 0 ;
		{
V = md_cells[(unsigned) I]; IO = IO0;

		;}
#undef MR_PROC_LABEL
	 Len0_6  = V;
}
    Var_19 = (MR_Integer) 299392;
    Var_20 = (MR_Integer) 19;
    Var_17 = (MR_Integer) ((MR_Unsigned) Var_19 + (MR_Unsigned) Var_20);
{
#define MR_PROC_LABEL mercury_drive__x32_autofill_3_p_0

	MR_Integer I;
	MR_Integer V;
	MR_Word IO0;
	MR_Word IO;

	I = Var_17 ;
	IO0 = (MR_Word)(MR_Integer) 0 ;
		{
V = md_cells[(unsigned) I]; IO = IO0;

		;}
#undef MR_PROC_LABEL
	 Addr0_7  = V;
}
    Var_23 = (MR_Integer) 299392;
    Var_24 = (MR_Integer) 21;
    Var_21 = (MR_Integer) ((MR_Unsigned) Var_23 + (MR_Unsigned) Var_24);
{
#define MR_PROC_LABEL mercury_drive__x32_autofill_3_p_0

	MR_Integer I;
	MR_Integer V;
	MR_Word IO0;
	MR_Word IO;

	I = Var_21 ;
	IO0 = (MR_Word)(MR_Integer) 0 ;
		{
V = md_cells[(unsigned) I]; IO = IO0;

		;}
#undef MR_PROC_LABEL
	 FC_8  = V;
}
    Var_25 = (MR_Integer) 1;
    Var_27 = (MR_Integer) 1;
    Var_26 = (FC_8 & Var_27);
    DrawFB_9 = (MR_Integer) ((MR_Unsigned) Var_25 - (MR_Unsigned) Var_26);
    Var_30 = (MR_Integer) 1;
    Var_28 = (MR_Integer) ((MR_Unsigned) Len0_6 + (MR_Unsigned) Var_30);
    mercury_drive__x32_autofill_loop_6_p_0(Var_28, DrawFB_9, Addr0_7, Data_4);
    Var_32 = (MR_Integer) 65280;
    Var_31 = (Addr0_7 & Var_32);
    Var_35 = (MR_Integer) ((MR_Unsigned) Addr0_7 + (MR_Unsigned) Len0_6);
    Var_36 = (MR_Integer) 1;
    Var_34 = (MR_Integer) ((MR_Unsigned) Var_35 + (MR_Unsigned) Var_36);
    Var_37 = (MR_Integer) 255;
    Var_33 = (Var_34 & Var_37);
    NextAddr_10 = (Var_31 | Var_33);
    Var_40 = (MR_Integer) 299392;
    Var_41 = (MR_Integer) 19;
    Var_38 = (MR_Integer) ((MR_Unsigned) Var_40 + (MR_Unsigned) Var_41);
{
#define MR_PROC_LABEL mercury_drive__x32_autofill_3_p_0

	MR_Integer I;
	MR_Integer V;
	MR_Word IO0;
	MR_Word IO;

	I = Var_38 ;
	V = NextAddr_10 ;
	IO0 = (MR_Word)(MR_Integer) 0 ;
		{
md_cells[(unsigned) I] = (unsigned) V; IO = IO0;

		;}
#undef MR_PROC_LABEL
}
  }
}

static void MR_CALL 
mercury_drive__x32_autofill_loop_6_p_0(
  MR_Integer N_7,
  MR_Integer FB_8,
  MR_Integer Addr_9,
  MR_Integer Data_10)
{
  while (MR_TRUE)
  {
    MR_bool succeeded;
    MR_Integer Var_15 = (MR_Integer) 0;

    // setup for model_det tailcalls optimized into a loop
    ;
    succeeded = (N_7 > Var_15);
    if (succeeded)
    {
      MR_Integer Next_12;
      MR_Integer Var_16;
      MR_Integer Var_18;
      MR_Integer Var_19;
      MR_Integer Var_20;
      MR_Integer Var_21;
      MR_Integer Var_22;
      MR_Integer Var_23;
      MR_Integer Var_24;
      MR_Integer Var_25;
      MR_Integer Var_26;
      MR_Integer Var_27;
      MR_Integer Var_29;
      MR_Integer next_value_of_N_7;
      MR_Integer next_value_of_Addr_9;

      succeeded = (FB_8 == (MR_Integer) 0);
      if (succeeded)
        Var_18 = (MR_Integer) 565248;
      else
        Var_18 = (MR_Integer) 630784;
      Var_20 = (MR_Integer) 65535;
      Var_19 = (Addr_9 & Var_20);
      Var_16 = (MR_Integer) ((MR_Unsigned) Var_18 + (MR_Unsigned) Var_19);
{
#define MR_PROC_LABEL mercury_drive__x32_autofill_loop_6_p_0

	MR_Integer I;
	MR_Integer V;
	MR_Word IO0;
	MR_Word IO;

	I = Var_16 ;
	V = Data_10 ;
	IO0 = (MR_Word)(MR_Integer) 0 ;
		{
md_cells[(unsigned) I] = (unsigned) V; IO = IO0;

		;}
#undef MR_PROC_LABEL
}
      Var_22 = (MR_Integer) 65280;
      Var_21 = (Addr_9 & Var_22);
      Var_25 = (MR_Integer) 1;
      Var_24 = (MR_Integer) ((MR_Unsigned) Addr_9 + (MR_Unsigned) Var_25);
      Var_26 = (MR_Integer) 255;
      Var_23 = (Var_24 & Var_26);
      Next_12 = (Var_21 | Var_23);
      Var_29 = (MR_Integer) 1;
      Var_27 = (MR_Integer) ((MR_Unsigned) N_7 - (MR_Unsigned) Var_29);
      // direct tailcall eliminated
      ;
      next_value_of_N_7 = Var_27;
      next_value_of_Addr_9 = Next_12;
      N_7 = next_value_of_N_7;
      Addr_9 = next_value_of_Addr_9;
      continue;
    }
    break;
  }
}

static void MR_CALL 
mercury_drive__x32_update_cram_4_p_0(
  MR_Integer Idx_5,
  MR_Integer W_6)
{
  {
    MR_Integer R_8;
    MR_Integer G_9;
    MR_Integer B_10;
    MR_Integer Var_13;
    MR_Integer Var_14;
    MR_Integer Var_16 = (MR_Integer) 299520;
    MR_Integer Var_17;
    MR_Integer Var_18;
    MR_Integer Var_19;
    MR_Integer Var_20;
    MR_Integer Var_21;
    MR_Integer Var_22;
    MR_Integer Var_23;
    MR_Integer Var_24;
    MR_Integer Var_25;
    MR_Integer Var_26;
    MR_Integer Var_27;
    MR_Integer Var_28;
    MR_Integer Var_29;
    MR_Integer Var_30;
    MR_Integer Var_31;
    MR_Integer Var_32;
    MR_Integer Var_33;
    MR_Integer Var_34;
    MR_Integer Var_35;
    MR_Integer Var_36;
    MR_Integer Var_37;
    MR_Integer Var_38;
    MR_Integer Var_40;
    MR_Integer Var_41;
    MR_Integer Var_42;
    MR_Integer Var_43;
    MR_Integer Var_44;
    MR_Integer Var_45;
    MR_Integer Var_46;
    MR_Integer Var_47;

    Var_13 = (MR_Integer) ((MR_Unsigned) Var_16 + (MR_Unsigned) Idx_5);
    Var_17 = (MR_Integer) 65535;
    Var_14 = (W_6 & Var_17);
{
#define MR_PROC_LABEL mercury_drive__x32_update_cram_4_p_0

	MR_Integer I;
	MR_Integer V;
	MR_Word IO0;
	MR_Word IO;

	I = Var_13 ;
	V = Var_14 ;
	IO0 = (MR_Word)(MR_Integer) 0 ;
		{
md_cells[(unsigned) I] = (unsigned) V; IO = IO0;

		;}
#undef MR_PROC_LABEL
}
    Var_20 = (MR_Integer) 31;
    Var_19 = (W_6 & Var_20);
    Var_21 = (MR_Integer) 255;
    Var_18 = (MR_Integer) ((MR_Unsigned) Var_19 * (MR_Unsigned) Var_21);
    Var_22 = (MR_Integer) 31;
    R_8 = (Var_18 / Var_22);
    Var_26 = (MR_Integer) 5;
    Var_25 = (W_6 >> Var_26);
    Var_27 = (MR_Integer) 31;
    Var_24 = (Var_25 & Var_27);
    Var_28 = (MR_Integer) 255;
    Var_23 = (MR_Integer) ((MR_Unsigned) Var_24 * (MR_Unsigned) Var_28);
    Var_29 = (MR_Integer) 31;
    G_9 = (Var_23 / Var_29);
    Var_33 = (MR_Integer) 10;
    Var_32 = (W_6 >> Var_33);
    Var_34 = (MR_Integer) 31;
    Var_31 = (Var_32 & Var_34);
    Var_35 = (MR_Integer) 255;
    Var_30 = (MR_Integer) ((MR_Unsigned) Var_31 * (MR_Unsigned) Var_35);
    Var_36 = (MR_Integer) 31;
    B_10 = (Var_30 / Var_36);
    Var_40 = (MR_Integer) 299776;
    Var_37 = (MR_Integer) ((MR_Unsigned) Var_40 + (MR_Unsigned) Idx_5);
    Var_43 = (MR_Integer) 4278190080;
    Var_45 = (MR_Integer) 16;
    Var_44 = (B_10 << Var_45);
    Var_42 = (Var_43 | Var_44);
    Var_47 = (MR_Integer) 8;
    Var_46 = (G_9 << Var_47);
    Var_41 = (Var_42 | Var_46);
    Var_38 = (Var_41 | R_8);
{
#define MR_PROC_LABEL mercury_drive__x32_update_cram_4_p_0

	MR_Integer I;
	MR_Integer V;
	MR_Word IO0;
	MR_Word IO;

	I = Var_37 ;
	V = Var_38 ;
	IO0 = (MR_Word)(MR_Integer) 0 ;
		{
md_cells[(unsigned) I] = (unsigned) V; IO = IO0;

		;}
#undef MR_PROC_LABEL
}
  }
}

static void MR_CALL 
mercury_drive__x32_68k_write_fb_5_p_0(
  MR_Integer A_6,
  MR_Integer S_7,
  MR_Integer V_8)
{
  {
    MR_bool succeeded;
    MR_Integer FC_10;
    MR_Integer DrawFB_11;
    MR_Integer Var_14;
    MR_Integer Var_16 = (MR_Integer) 299392;
    MR_Integer Var_17 = (MR_Integer) 21;
    MR_Integer Var_18;
    MR_Integer Var_19;
    MR_Integer Var_20;
    MR_Integer Var_21;

    Var_14 = (MR_Integer) ((MR_Unsigned) Var_16 + (MR_Unsigned) Var_17);
{
#define MR_PROC_LABEL mercury_drive__x32_68k_write_fb_5_p_0

	MR_Integer I;
	MR_Integer V;
	MR_Word IO0;
	MR_Word IO;

	I = Var_14 ;
	IO0 = (MR_Word)(MR_Integer) 0 ;
		{
V = md_cells[(unsigned) I]; IO = IO0;

		;}
#undef MR_PROC_LABEL
	 FC_10  = V;
}
    Var_18 = (MR_Integer) 1;
    Var_20 = (MR_Integer) 1;
    Var_19 = (FC_10 & Var_20);
    DrawFB_11 = (MR_Integer) ((MR_Unsigned) Var_18 - (MR_Unsigned) Var_19);
    Var_21 = (MR_Integer) 8781824;
    succeeded = (A_6 >= Var_21);
    if (succeeded)
    {
      MR_Integer Var_22 = (MR_Integer) 1;
      MR_Integer Var_23;
      MR_Integer Var_25 = (MR_Integer) 131071;

      Var_23 = (A_6 & Var_25);
      mercury_drive__x32_fb_write_7_p_0(DrawFB_11, Var_22, Var_23, S_7, V_8);
    }
    else
    {
      MR_Integer Var_26 = (MR_Integer) 0;
      MR_Integer Var_27;
      MR_Integer Var_29 = (MR_Integer) 131071;

      Var_27 = (A_6 & Var_29);
      mercury_drive__x32_fb_write_7_p_0(DrawFB_11, Var_26, Var_27, S_7, V_8);
    }
  }
}

static void MR_CALL 
mercury_drive__x32_fb_write_7_p_0(
  MR_Integer FB_8,
  MR_Integer Over_9,
  MR_Integer Off_10,
  MR_Integer S_11,
  MR_Integer V_12)
{
  while (MR_TRUE)
  {
    MR_bool succeeded = (S_11 == (MR_Integer) 4);

    // setup for model_det tailcalls optimized into a loop
    ;
    if (succeeded)
    {
      MR_Integer Var_23 = (MR_Integer) 2;
      MR_Integer Var_24;
      MR_Integer Var_26;
      MR_Integer Var_27 = (MR_Integer) 16;
      MR_Integer Var_28;
      MR_Integer Var_29;
      MR_Integer Var_30;
      MR_Integer Var_31;
      MR_Integer Var_33;
      MR_Integer Var_34;
      MR_Integer next_value_of_Off_10;
      MR_Integer next_value_of_S_11;
      MR_Integer next_value_of_V_12;

      Var_26 = (V_12 >> Var_27);
      Var_28 = (MR_Integer) 65535;
      Var_24 = (Var_26 & Var_28);
      mercury_drive__x32_fb_write_7_p_0(FB_8, Over_9, Off_10, Var_23, Var_24);
      Var_33 = (MR_Integer) 2;
      Var_29 = (MR_Integer) ((MR_Unsigned) Off_10 + (MR_Unsigned) Var_33);
      Var_30 = (MR_Integer) 2;
      Var_34 = (MR_Integer) 65535;
      Var_31 = (V_12 & Var_34);
      // direct tailcall eliminated
      ;
      next_value_of_Off_10 = Var_29;
      next_value_of_S_11 = Var_30;
      next_value_of_V_12 = Var_31;
      Off_10 = next_value_of_Off_10;
      S_11 = next_value_of_S_11;
      V_12 = next_value_of_V_12;
      continue;
    }
    else
    {
      MR_Integer WIdx_14;
      MR_Integer Var_35;
      MR_Integer Var_36 = (MR_Integer) 131071;
      MR_Integer Var_37;

      Var_35 = (Off_10 & Var_36);
      Var_37 = (MR_Integer) 1;
      WIdx_14 = (Var_35 >> Var_37);
      succeeded = (S_11 == (MR_Integer) 2);
      if (succeeded)
      {
        succeeded = (Over_9 == (MR_Integer) 0);
        if (succeeded)
        {
          MR_Integer Var_38;
          MR_Integer Var_39;
          MR_Integer Var_41;
          MR_Integer Var_42;

          succeeded = (FB_8 == (MR_Integer) 0);
          if (succeeded)
            Var_41 = (MR_Integer) 565248;
          else
            Var_41 = (MR_Integer) 630784;
          Var_38 = (MR_Integer) ((MR_Unsigned) Var_41 + (MR_Unsigned) WIdx_14);
          Var_42 = (MR_Integer) 65535;
          Var_39 = (V_12 & Var_42);
{
#define MR_PROC_LABEL mercury_drive__x32_fb_write_7_p_0

	MR_Integer I;
	MR_Integer V;
	MR_Word IO0;
	MR_Word IO;

	I = Var_38 ;
	V = Var_39 ;
	IO0 = (MR_Word)(MR_Integer) 0 ;
		{
md_cells[(unsigned) I] = (unsigned) V; IO = IO0;

		;}
#undef MR_PROC_LABEL
}
        }
        else
        {
          MR_Integer Old_15;
          MR_Integer HI_16;
          MR_Integer LO_17;
          MR_Integer N1_18;
          MR_Integer N2_19;
          MR_Integer Var_43;
          MR_Integer Var_45;
          MR_Integer Var_46;
          MR_Integer Var_47;
          MR_Integer Var_50;
          MR_Integer Var_51;
          MR_Integer Var_53;

          succeeded = (FB_8 == (MR_Integer) 0);
          if (succeeded)
            Var_45 = (MR_Integer) 565248;
          else
            Var_45 = (MR_Integer) 630784;
          Var_43 = (MR_Integer) ((MR_Unsigned) Var_45 + (MR_Unsigned) WIdx_14);
{
#define MR_PROC_LABEL mercury_drive__x32_fb_write_7_p_0

	MR_Integer I;
	MR_Integer V;
	MR_Word IO0;
	MR_Word IO;

	I = Var_43 ;
	IO0 = (MR_Word)(MR_Integer) 0 ;
		{
V = md_cells[(unsigned) I]; IO = IO0;

		;}
#undef MR_PROC_LABEL
	 Old_15  = V;
}
          Var_46 = (MR_Integer) 65280;
          HI_16 = (V_12 & Var_46);
          Var_47 = (MR_Integer) 255;
          LO_17 = (V_12 & Var_47);
          succeeded = (HI_16 == (MR_Integer) 0);
          if (succeeded)
          {
            MR_Integer Var_48 = (MR_Integer) 65280;

            N1_18 = (Old_15 & Var_48);
          }
          else
            N1_18 = HI_16;
          succeeded = (LO_17 == (MR_Integer) 0);
          if (succeeded)
          {
            MR_Integer Var_49 = (MR_Integer) 255;

            N2_19 = (Old_15 & Var_49);
          }
          else
            N2_19 = LO_17;
          succeeded = (FB_8 == (MR_Integer) 0);
          if (succeeded)
            Var_53 = (MR_Integer) 565248;
          else
            Var_53 = (MR_Integer) 630784;
          Var_50 = (MR_Integer) ((MR_Unsigned) Var_53 + (MR_Unsigned) WIdx_14);
          Var_51 = (N1_18 | N2_19);
{
#define MR_PROC_LABEL mercury_drive__x32_fb_write_7_p_0

	MR_Integer I;
	MR_Integer V;
	MR_Word IO0;
	MR_Word IO;

	I = Var_50 ;
	V = Var_51 ;
	IO0 = (MR_Word)(MR_Integer) 0 ;
		{
md_cells[(unsigned) I] = (unsigned) V; IO = IO0;

		;}
#undef MR_PROC_LABEL
}
        }
      }
      else
      {
        MR_Integer B_20;
        MR_Integer Var_54 = (MR_Integer) 255;

        B_20 = (V_12 & Var_54);
        succeeded = (Over_9 == (MR_Integer) 1);
        if (succeeded)
          succeeded = (B_20 == (MR_Integer) 0);
        if (!(succeeded))
        {
          MR_Integer Var_55;
          MR_Integer Var_57;
          MR_Integer Old_74;
          MR_Integer Var_58;
          MR_Integer Var_59;

          succeeded = (FB_8 == (MR_Integer) 0);
          if (succeeded)
            Var_57 = (MR_Integer) 565248;
          else
            Var_57 = (MR_Integer) 630784;
          Var_55 = (MR_Integer) ((MR_Unsigned) Var_57 + (MR_Unsigned) WIdx_14);
{
#define MR_PROC_LABEL mercury_drive__x32_fb_write_7_p_0

	MR_Integer I;
	MR_Integer V;
	MR_Word IO0;
	MR_Word IO;

	I = Var_55 ;
	IO0 = (MR_Word)(MR_Integer) 0 ;
		{
V = md_cells[(unsigned) I]; IO = IO0;

		;}
#undef MR_PROC_LABEL
	 Old_74  = V;
}
          Var_59 = (MR_Integer) 1;
          Var_58 = (Off_10 & Var_59);
          succeeded = (Var_58 == (MR_Integer) 0);
          if (succeeded)
          {
            MR_Integer Var_60;
            MR_Integer Var_61;
            MR_Integer Var_63;
            MR_Integer Var_64;
            MR_Integer Var_65;
            MR_Integer Var_66;
            MR_Integer Var_67;

            succeeded = (FB_8 == (MR_Integer) 0);
            if (succeeded)
              Var_63 = (MR_Integer) 565248;
            else
              Var_63 = (MR_Integer) 630784;
            Var_60 = (MR_Integer) ((MR_Unsigned) Var_63 + (MR_Unsigned) WIdx_14);
            Var_65 = (MR_Integer) 255;
            Var_64 = (Old_74 & Var_65);
            Var_67 = (MR_Integer) 8;
            Var_66 = (B_20 << Var_67);
            Var_61 = (Var_64 | Var_66);
{
#define MR_PROC_LABEL mercury_drive__x32_fb_write_7_p_0

	MR_Integer I;
	MR_Integer V;
	MR_Word IO0;
	MR_Word IO;

	I = Var_60 ;
	V = Var_61 ;
	IO0 = (MR_Word)(MR_Integer) 0 ;
		{
md_cells[(unsigned) I] = (unsigned) V; IO = IO0;

		;}
#undef MR_PROC_LABEL
}
          }
          else
          {
            MR_Integer Var_68;
            MR_Integer Var_69;
            MR_Integer Var_71;
            MR_Integer Var_72;
            MR_Integer Var_73;

            succeeded = (FB_8 == (MR_Integer) 0);
            if (succeeded)
              Var_71 = (MR_Integer) 565248;
            else
              Var_71 = (MR_Integer) 630784;
            Var_68 = (MR_Integer) ((MR_Unsigned) Var_71 + (MR_Unsigned) WIdx_14);
            Var_73 = (MR_Integer) 65280;
            Var_72 = (Old_74 & Var_73);
            Var_69 = (Var_72 | B_20);
{
#define MR_PROC_LABEL mercury_drive__x32_fb_write_7_p_0

	MR_Integer I;
	MR_Integer V;
	MR_Word IO0;
	MR_Word IO;

	I = Var_68 ;
	V = Var_69 ;
	IO0 = (MR_Word)(MR_Integer) 0 ;
		{
md_cells[(unsigned) I] = (unsigned) V; IO = IO0;

		;}
#undef MR_PROC_LABEL
}
          }
        }
      }
    }
    break;
  }
}

static void MR_CALL 
mercury_drive__cd_ga_main_write_5_p_0(
  MR_Integer A_6,
  MR_Integer S_7,
  MR_Integer V_8)
{
  {
    MR_bool succeeded;
    MR_Integer Off_10;
    MR_Integer Var_20 = (MR_Integer) 62;

    Off_10 = (A_6 & Var_20);
    succeeded = (Off_10 == (MR_Integer) 0);
    if (succeeded)
    {
      MR_Integer Old_11;
      MR_Integer Var_21;
      MR_Integer Var_23;
      MR_Integer Var_24;
      MR_Integer Var_25;
      MR_Integer Var_26;

      Var_23 = mercury_drive__cd_0_f_0();
      Var_24 = (MR_Integer) 60;
      Var_21 = (MR_Integer) ((MR_Unsigned) Var_23 + (MR_Unsigned) Var_24);
      mercury_drive__rd_4_p_0(Var_21, &Old_11);
      succeeded = (S_7 == (MR_Integer) 1);
      if (succeeded)
      {
        Var_26 = (MR_Integer) 1;
        Var_25 = (A_6 & Var_26);
        succeeded = (Var_25 == (MR_Integer) 0);
      }
      if (succeeded)
      {
        MR_Integer Var_27;
        MR_Integer Var_28 = (MR_Integer) 1;

        Var_27 = (V_8 & Var_28);
        succeeded = (Var_27 != (MR_Integer) 0);
        if (succeeded)
        {
          MR_Integer Var_29 = (MR_Integer) 2;

          mercury_drive__cd_raise_irq_3_p_0(Var_29);
        }
      }
      else
      {
        MR_Integer Var_31;
        MR_Integer Var_32;

        succeeded = (S_7 == (MR_Integer) 2);
        if (succeeded)
        {
          Var_32 = (MR_Integer) 256;
          Var_31 = (V_8 & Var_32);
          succeeded = (Var_31 != (MR_Integer) 0);
        }
        if (succeeded)
        {
          MR_Integer Var_33 = (MR_Integer) 2;

          mercury_drive__cd_raise_irq_3_p_0(Var_33);
        }
        succeeded = (S_7 == (MR_Integer) 2);
        if (!(succeeded))
        {
          MR_Integer Var_35;
          MR_Integer Var_36 = (MR_Integer) 1;

          Var_35 = (A_6 & Var_36);
          succeeded = (Var_35 == (MR_Integer) 1);
        }
        if (succeeded)
        {
          MR_Integer New_12;
          MR_Integer Var_37 = (MR_Integer) 3;
          MR_Integer Var_43;
          MR_Integer Var_44;
          MR_Integer Var_46;
          MR_Integer Var_47;
          MR_Integer Var_48;
          MR_Integer Var_49;
          MR_Integer Var_38;
          MR_Integer Var_39;
          MR_Integer Var_40;
          MR_Integer Var_41;

          New_12 = (V_8 & Var_37);
          Var_39 = (MR_Integer) 1;
          Var_38 = (Old_11 & Var_39);
          succeeded = (Var_38 == (MR_Integer) 0);
          if (succeeded)
          {
            Var_41 = (MR_Integer) 1;
            Var_40 = (New_12 & Var_41);
            succeeded = (Var_40 == (MR_Integer) 1);
          }
          if (succeeded)
            mercury_drive__cd_reset_subcpu_2_p_0();
          Var_46 = mercury_drive__cd_0_f_0();
          Var_47 = (MR_Integer) 60;
          Var_43 = (MR_Integer) ((MR_Unsigned) Var_46 + (MR_Unsigned) Var_47);
          Var_49 = (MR_Integer) 4;
          Var_48 = (Old_11 & Var_49);
          Var_44 = (Var_48 | New_12);
          mercury_drive__wr_4_p_0(Var_43, Var_44);
        }
      }
    }
    else
    {
      succeeded = (Off_10 == (MR_Integer) 2);
      if (succeeded)
      {
        MR_Integer Var_50;
        MR_Integer Var_51;

        succeeded = (S_7 == (MR_Integer) 1);
        if (succeeded)
        {
          Var_51 = (MR_Integer) 1;
          Var_50 = (A_6 & Var_51);
          succeeded = (Var_50 == (MR_Integer) 0);
        }
        if (succeeded)
        {
          MR_Integer Var_52;
          MR_Integer Var_54;
          MR_Integer Var_55;

          Var_54 = mercury_drive__cd_0_f_0();
          Var_55 = (MR_Integer) 62;
          Var_52 = (MR_Integer) ((MR_Unsigned) Var_54 + (MR_Unsigned) Var_55);
          mercury_drive__wr_4_p_0(Var_52, V_8);
        }
        else
        {
          MR_Integer OldM_13;
          MR_Integer BK_14;
          MR_Integer Var_62;
          MR_Integer Var_64;
          MR_Integer Var_65;
          MR_Integer Var_66;
          MR_Integer Var_67;
          MR_Integer Var_68;
          MR_Integer Var_69;
          MR_Integer Var_70;

          succeeded = (S_7 == (MR_Integer) 2);
          if (succeeded)
          {
            MR_Integer Var_56;
            MR_Integer Var_57;
            MR_Integer Var_59;
            MR_Integer Var_60;
            MR_Integer Var_61;

            Var_59 = mercury_drive__cd_0_f_0();
            Var_60 = (MR_Integer) 62;
            Var_56 = (MR_Integer) ((MR_Unsigned) Var_59 + (MR_Unsigned) Var_60);
            Var_61 = (MR_Integer) 8;
            Var_57 = (V_8 >> Var_61);
            mercury_drive__wr_4_p_0(Var_56, Var_57);
          }
          Var_64 = mercury_drive__cd_0_f_0();
          Var_65 = (MR_Integer) 61;
          Var_62 = (MR_Integer) ((MR_Unsigned) Var_64 + (MR_Unsigned) Var_65);
          mercury_drive__rd_4_p_0(Var_62, &OldM_13);
          Var_66 = (MR_Integer) 192;
          BK_14 = (V_8 & Var_66);
          Var_68 = (MR_Integer) 4;
          Var_67 = (OldM_13 & Var_68);
          succeeded = (Var_67 == (MR_Integer) 0);
          if (succeeded)
          {
            Var_70 = (MR_Integer) 2;
            Var_69 = (V_8 & Var_70);
            succeeded = (Var_69 != (MR_Integer) 0);
          }
          if (succeeded)
          {
            MR_Integer Var_71;
            MR_Integer Var_72;
            MR_Integer Var_74;
            MR_Integer Var_75;
            MR_Integer Var_76;
            MR_Integer Var_77;
            MR_Integer Var_78;
            MR_Integer Var_79;

            Var_74 = mercury_drive__cd_0_f_0();
            Var_75 = (MR_Integer) 61;
            Var_71 = (MR_Integer) ((MR_Unsigned) Var_74 + (MR_Unsigned) Var_75);
            Var_78 = (MR_Integer) 60;
            Var_77 = (OldM_13 & Var_78);
            Var_76 = (Var_77 | BK_14);
            Var_79 = (MR_Integer) 2;
            Var_72 = (Var_76 | Var_79);
            mercury_drive__wr_4_p_0(Var_71, Var_72);
          }
          else
          {
            MR_Integer Var_80;
            MR_Integer Var_81;
            MR_Integer Var_83;
            MR_Integer Var_84;
            MR_Integer Var_85;
            MR_Integer Var_86;

            Var_83 = mercury_drive__cd_0_f_0();
            Var_84 = (MR_Integer) 61;
            Var_80 = (MR_Integer) ((MR_Unsigned) Var_83 + (MR_Unsigned) Var_84);
            Var_86 = (MR_Integer) 63;
            Var_85 = (OldM_13 & Var_86);
            Var_81 = (Var_85 | BK_14);
            mercury_drive__wr_4_p_0(Var_80, Var_81);
          }
        }
      }
      else
      {
        succeeded = (Off_10 == (MR_Integer) 14);
        if (succeeded)
        {
          MR_Integer CF_15;
          MR_Integer F_16;
          MR_Integer Var_87;
          MR_Integer Var_89;
          MR_Integer Var_90;
          MR_Integer Var_94;
          MR_Integer Var_95;
          MR_Integer Var_97;
          MR_Integer Var_98;
          MR_Integer Var_99;
          MR_Integer Var_100;
          MR_Integer Var_101;
          MR_Integer Var_102;
          MR_Integer Var_103;
          MR_Integer Var_104;
          MR_Integer Var_91;
          MR_Integer Var_92;

          Var_89 = mercury_drive__cd_0_f_0();
          Var_90 = (MR_Integer) 63;
          Var_87 = (MR_Integer) ((MR_Unsigned) Var_89 + (MR_Unsigned) Var_90);
          mercury_drive__rd_4_p_0(Var_87, &CF_15);
          succeeded = (S_7 == (MR_Integer) 1);
          if (succeeded)
          {
            Var_92 = (MR_Integer) 1;
            Var_91 = (A_6 & Var_92);
            succeeded = (Var_91 == (MR_Integer) 1);
          }
          if (succeeded)
            F_16 = V_8;
          else
          {
            succeeded = (S_7 == (MR_Integer) 2);
            if (succeeded)
            {
              MR_Integer Var_93 = (MR_Integer) 8;

              F_16 = (V_8 >> Var_93);
            }
            else
              F_16 = V_8;
          }
          Var_97 = mercury_drive__cd_0_f_0();
          Var_98 = (MR_Integer) 63;
          Var_94 = (MR_Integer) ((MR_Unsigned) Var_97 + (MR_Unsigned) Var_98);
          Var_100 = (MR_Integer) 255;
          Var_99 = (CF_15 & Var_100);
          Var_103 = (MR_Integer) 255;
          Var_102 = (F_16 & Var_103);
          Var_104 = (MR_Integer) 8;
          Var_101 = (Var_102 << Var_104);
          Var_95 = (Var_99 | Var_101);
          mercury_drive__wr_4_p_0(Var_94, Var_95);
        }
        else
        {
          MR_Integer Var_105 = (MR_Integer) 16;
          MR_Integer Var_106;

          succeeded = (Off_10 >= Var_105);
          if (succeeded)
          {
            Var_106 = (MR_Integer) 32;
            succeeded = (Off_10 < Var_106);
          }
          if (succeeded)
          {
            MR_Integer Idx_17;
            MR_Integer Var_107 = (MR_Integer) 64;
            MR_Integer Var_108;
            MR_Integer Var_109;
            MR_Integer Var_110 = (MR_Integer) 16;
            MR_Integer Var_111;

            Var_109 = (MR_Integer) ((MR_Unsigned) Off_10 - (MR_Unsigned) Var_110);
            Var_111 = (MR_Integer) 1;
            Var_108 = (Var_109 >> Var_111);
            Idx_17 = (MR_Integer) ((MR_Unsigned) Var_107 + (MR_Unsigned) Var_108);
            succeeded = (S_7 == (MR_Integer) 2);
            if (succeeded)
            {
              MR_Integer Var_112;
              MR_Integer Var_114;

              Var_114 = mercury_drive__cd_0_f_0();
              Var_112 = (MR_Integer) ((MR_Unsigned) Var_114 + (MR_Unsigned) Idx_17);
              mercury_drive__wr_4_p_0(Var_112, V_8);
            }
            else
            {
              MR_Integer Var_115;
              MR_Integer Var_117;
              MR_Integer Old_134;
              MR_Integer Var_118;
              MR_Integer Var_119;

              Var_117 = mercury_drive__cd_0_f_0();
              Var_115 = (MR_Integer) ((MR_Unsigned) Var_117 + (MR_Unsigned) Idx_17);
              mercury_drive__rd_4_p_0(Var_115, &Old_134);
              Var_119 = (MR_Integer) 1;
              Var_118 = (A_6 & Var_119);
              succeeded = (Var_118 == (MR_Integer) 0);
              if (succeeded)
              {
                MR_Integer Var_120;
                MR_Integer Var_121;
                MR_Integer Var_123;
                MR_Integer Var_124;
                MR_Integer Var_125;
                MR_Integer Var_126;
                MR_Integer Var_127;

                Var_123 = mercury_drive__cd_0_f_0();
                Var_120 = (MR_Integer) ((MR_Unsigned) Var_123 + (MR_Unsigned) Idx_17);
                Var_125 = (MR_Integer) 255;
                Var_124 = (Old_134 & Var_125);
                Var_127 = (MR_Integer) 8;
                Var_126 = (V_8 << Var_127);
                Var_121 = (Var_124 | Var_126);
                mercury_drive__wr_4_p_0(Var_120, Var_121);
              }
              else
              {
                MR_Integer Var_128;
                MR_Integer Var_129;
                MR_Integer Var_131;
                MR_Integer Var_132;
                MR_Integer Var_133;

                Var_131 = mercury_drive__cd_0_f_0();
                Var_128 = (MR_Integer) ((MR_Unsigned) Var_131 + (MR_Unsigned) Idx_17);
                Var_133 = (MR_Integer) 65280;
                Var_132 = (Old_134 & Var_133);
                Var_129 = (Var_132 | V_8);
                mercury_drive__wr_4_p_0(Var_128, Var_129);
              }
            }
          }
        }
      }
    }
  }
}

static void MR_CALL 
mercury_drive__cd_raise_irq_3_p_0(
  MR_Integer Level_4)
{
  {
    MR_bool succeeded;
    MR_Integer Mask_6;
    MR_Integer Var_10;
    MR_Integer Var_12 = (MR_Integer) 299008;
    MR_Integer Var_13 = (MR_Integer) 82;
    MR_Integer Var_14;
    MR_Integer Var_15;
    MR_Integer Var_16;

    Var_10 = (MR_Integer) ((MR_Unsigned) Var_12 + (MR_Unsigned) Var_13);
{
#define MR_PROC_LABEL mercury_drive__cd_raise_irq_3_p_0

	MR_Integer I;
	MR_Integer V;
	MR_Word IO0;
	MR_Word IO;

	I = Var_10 ;
	IO0 = (MR_Word)(MR_Integer) 0 ;
		{
V = md_cells[(unsigned) I]; IO = IO0;

		;}
#undef MR_PROC_LABEL
	 Mask_6  = V;
}
    Var_16 = (MR_Integer) 1;
    Var_15 = mercury__int__f_60_60_2_f_0(Var_16, Level_4);
    Var_14 = (Mask_6 & Var_15);
    succeeded = (Var_14 != (MR_Integer) 0);
    if (succeeded)
    {
      MR_Integer Pend_7;
      MR_Integer Var_17;
      MR_Integer Var_19 = (MR_Integer) 299008;
      MR_Integer Var_20 = (MR_Integer) 98;
      MR_Integer Var_21;
      MR_Integer Var_22;
      MR_Integer Var_24;
      MR_Integer Var_25;
      MR_Integer Var_26;
      MR_Integer Var_27;

      Var_17 = (MR_Integer) ((MR_Unsigned) Var_19 + (MR_Unsigned) Var_20);
{
#define MR_PROC_LABEL mercury_drive__cd_raise_irq_3_p_0

	MR_Integer I;
	MR_Integer V;
	MR_Word IO0;
	MR_Word IO;

	I = Var_17 ;
	IO0 = (MR_Word)(MR_Integer) 0 ;
		{
V = md_cells[(unsigned) I]; IO = IO0;

		;}
#undef MR_PROC_LABEL
	 Pend_7  = V;
}
      Var_24 = (MR_Integer) 299008;
      Var_25 = (MR_Integer) 98;
      Var_21 = (MR_Integer) ((MR_Unsigned) Var_24 + (MR_Unsigned) Var_25);
      Var_27 = (MR_Integer) 1;
      Var_26 = mercury__int__f_60_60_2_f_0(Var_27, Level_4);
      Var_22 = (Pend_7 | Var_26);
{
#define MR_PROC_LABEL mercury_drive__cd_raise_irq_3_p_0

	MR_Integer I;
	MR_Integer V;
	MR_Word IO0;
	MR_Word IO;

	I = Var_21 ;
	V = Var_22 ;
	IO0 = (MR_Word)(MR_Integer) 0 ;
		{
md_cells[(unsigned) I] = (unsigned) V; IO = IO0;

		;}
#undef MR_PROC_LABEL
}
    }
  }
}

static void MR_CALL 
mercury_drive__cd_reset_subcpu_2_p_0(void)
{
  {
    MR_Integer SP_4;
    MR_Integer PC_5;
    MR_Integer Var_8 = (MR_Integer) 299008;
    MR_Integer Var_9;
    MR_Integer Var_11 = (MR_Integer) 299008;
    MR_Integer Var_12 = (MR_Integer) 21;
    MR_Integer Var_13;
    MR_Integer Var_14;
    MR_Integer Var_16;
    MR_Integer Var_17;
    MR_Integer Var_19;
    MR_Integer Var_21;
    MR_Integer Var_22;
    MR_Integer Var_23;
    MR_Integer Var_25;
    MR_Integer Var_26;
    MR_Integer Var_27;
    MR_Integer Var_28;
    MR_Integer Var_30;
    MR_Integer Var_31;
    MR_Integer Var_32;
    MR_Integer Var_33;
    MR_Integer Var_35;
    MR_Integer Var_36;

    Var_9 = (MR_Integer) ((MR_Unsigned) Var_11 + (MR_Unsigned) Var_12);
    mercury_drive__clear_4_p_0(Var_8, Var_9);
    Var_13 = (MR_Integer) 0;
    Var_14 = (MR_Integer) 4;
    mercury_drive__sub_read_5_p_0(Var_13, Var_14, &SP_4);
    Var_16 = (MR_Integer) 4;
    Var_17 = (MR_Integer) 4;
    mercury_drive__sub_read_5_p_0(Var_16, Var_17, &PC_5);
    Var_21 = (MR_Integer) 299008;
    Var_22 = (MR_Integer) 15;
    Var_19 = (MR_Integer) ((MR_Unsigned) Var_21 + (MR_Unsigned) Var_22);
{
#define MR_PROC_LABEL mercury_drive__cd_reset_subcpu_2_p_0

	MR_Integer I;
	MR_Integer V;
	MR_Word IO0;
	MR_Word IO;

	I = Var_19 ;
	V = SP_4 ;
	IO0 = (MR_Word)(MR_Integer) 0 ;
		{
md_cells[(unsigned) I] = (unsigned) V; IO = IO0;

		;}
#undef MR_PROC_LABEL
}
    Var_25 = (MR_Integer) 299008;
    Var_26 = (MR_Integer) 16;
    Var_23 = (MR_Integer) ((MR_Unsigned) Var_25 + (MR_Unsigned) Var_26);
{
#define MR_PROC_LABEL mercury_drive__cd_reset_subcpu_2_p_0

	MR_Integer I;
	MR_Integer V;
	MR_Word IO0;
	MR_Word IO;

	I = Var_23 ;
	V = PC_5 ;
	IO0 = (MR_Word)(MR_Integer) 0 ;
		{
md_cells[(unsigned) I] = (unsigned) V; IO = IO0;

		;}
#undef MR_PROC_LABEL
}
    Var_30 = (MR_Integer) 299008;
    Var_31 = (MR_Integer) 17;
    Var_27 = (MR_Integer) ((MR_Unsigned) Var_30 + (MR_Unsigned) Var_31);
    Var_28 = (MR_Integer) 9984;
{
#define MR_PROC_LABEL mercury_drive__cd_reset_subcpu_2_p_0

	MR_Integer I;
	MR_Integer V;
	MR_Word IO0;
	MR_Word IO;

	I = Var_27 ;
	V = Var_28 ;
	IO0 = (MR_Word)(MR_Integer) 0 ;
		{
md_cells[(unsigned) I] = (unsigned) V; IO = IO0;

		;}
#undef MR_PROC_LABEL
}
    Var_35 = (MR_Integer) 299008;
    Var_36 = (MR_Integer) 18;
    Var_32 = (MR_Integer) ((MR_Unsigned) Var_35 + (MR_Unsigned) Var_36);
    Var_33 = (MR_Integer) 0;
{
#define MR_PROC_LABEL mercury_drive__cd_reset_subcpu_2_p_0

	MR_Integer I;
	MR_Integer V;
	MR_Word IO0;
	MR_Word IO;

	I = Var_32 ;
	V = Var_33 ;
	IO0 = (MR_Word)(MR_Integer) 0 ;
		{
md_cells[(unsigned) I] = (unsigned) V; IO = IO0;

		;}
#undef MR_PROC_LABEL
}
  }
}

static void MR_CALL 
mercury_drive__cd_main_write_5_p_0(
  MR_Integer A_6,
  MR_Integer S_7,
  MR_Integer V_8)
{
  {
    MR_bool succeeded;
    MR_Integer Var_17 = (MR_Integer) 131072;
    MR_Integer Var_18;

    succeeded = (A_6 >= Var_17);
    if (succeeded)
    {
      Var_18 = (MR_Integer) 262144;
      succeeded = (A_6 < Var_18);
    }
    if (succeeded)
    {
      MR_Integer Mem_10;
      MR_Integer Bk_11;
      MR_Integer Off_12;
      MR_Integer Var_19;
      MR_Integer Var_21 = (MR_Integer) 299008;
      MR_Integer Var_22 = (MR_Integer) 61;
      MR_Integer Var_23;
      MR_Integer Var_24;
      MR_Integer Var_25;
      MR_Integer Var_26;
      MR_Integer Var_27;
      MR_Integer Var_28;
      MR_Integer Var_29;
      MR_Integer Var_30;
      MR_Integer Var_31;

      Var_19 = (MR_Integer) ((MR_Unsigned) Var_21 + (MR_Unsigned) Var_22);
{
#define MR_PROC_LABEL mercury_drive__cd_main_write_5_p_0

	MR_Integer I;
	MR_Integer V;
	MR_Word IO0;
	MR_Word IO;

	I = Var_19 ;
	IO0 = (MR_Word)(MR_Integer) 0 ;
		{
V = md_cells[(unsigned) I]; IO = IO0;

		;}
#undef MR_PROC_LABEL
	 Mem_10  = V;
}
      Var_24 = (MR_Integer) 6;
      Var_23 = (Mem_10 >> Var_24);
      Var_25 = (MR_Integer) 3;
      Bk_11 = (Var_23 & Var_25);
      Var_28 = (MR_Integer) 17;
      Var_27 = (Bk_11 << Var_28);
      Var_30 = (MR_Integer) 131071;
      Var_29 = (A_6 & Var_30);
      Var_26 = (Var_27 | Var_29);
      Var_31 = (MR_Integer) 524287;
      Off_12 = (Var_26 & Var_31);
      succeeded = (S_7 == (MR_Integer) 1);
      if (succeeded)
      {
        MR_Integer Var_32;
        MR_Integer Var_34 = (MR_Integer) 303104;

        Var_32 = (MR_Integer) ((MR_Unsigned) Var_34 + (MR_Unsigned) Off_12);
{
#define MR_PROC_LABEL mercury_drive__cd_main_write_5_p_0

	MR_Integer I;
	MR_Integer V;
	MR_Word IO0;
	MR_Word IO;

	I = Var_32 ;
	V = V_8 ;
	IO0 = (MR_Word)(MR_Integer) 0 ;
		{
md_cells[(unsigned) I] = (unsigned) V; IO = IO0;

		;}
#undef MR_PROC_LABEL
}
      }
      else
      {
        MR_Integer Var_35;
        MR_Integer Var_36;
        MR_Integer Var_38 = (MR_Integer) 303104;
        MR_Integer Var_39;
        MR_Integer Var_40;
        MR_Integer Var_41;
        MR_Integer Var_43;
        MR_Integer Var_44;
        MR_Integer Var_45;
        MR_Integer Var_46;
        MR_Integer Var_47;
        MR_Integer Var_48;

        Var_35 = (MR_Integer) ((MR_Unsigned) Var_38 + (MR_Unsigned) Off_12);
        Var_39 = (MR_Integer) 8;
        Var_36 = (V_8 >> Var_39);
{
#define MR_PROC_LABEL mercury_drive__cd_main_write_5_p_0

	MR_Integer I;
	MR_Integer V;
	MR_Word IO0;
	MR_Word IO;

	I = Var_35 ;
	V = Var_36 ;
	IO0 = (MR_Word)(MR_Integer) 0 ;
		{
md_cells[(unsigned) I] = (unsigned) V; IO = IO0;

		;}
#undef MR_PROC_LABEL
}
        Var_43 = (MR_Integer) 303104;
        Var_46 = (MR_Integer) 1;
        Var_45 = (MR_Integer) ((MR_Unsigned) Off_12 + (MR_Unsigned) Var_46);
        Var_47 = (MR_Integer) 524287;
        Var_44 = (Var_45 & Var_47);
        Var_40 = (MR_Integer) ((MR_Unsigned) Var_43 + (MR_Unsigned) Var_44);
        Var_48 = (MR_Integer) 255;
        Var_41 = (V_8 & Var_48);
{
#define MR_PROC_LABEL mercury_drive__cd_main_write_5_p_0

	MR_Integer I;
	MR_Integer V;
	MR_Word IO0;
	MR_Word IO;

	I = Var_40 ;
	V = Var_41 ;
	IO0 = (MR_Word)(MR_Integer) 0 ;
		{
md_cells[(unsigned) I] = (unsigned) V; IO = IO0;

		;}
#undef MR_PROC_LABEL
}
      }
    }
    else
    {
      MR_Integer Var_49 = (MR_Integer) 2097152;
      MR_Integer Var_50;

      succeeded = (A_6 >= Var_49);
      if (succeeded)
      {
        Var_50 = (MR_Integer) 2359296;
        succeeded = (A_6 < Var_50);
      }
      if (succeeded)
      {
        MR_Integer Mode_13;
        MR_Integer Ret_14;
        MR_Integer Var_51;
        MR_Integer Var_53 = (MR_Integer) 299008;
        MR_Integer Var_54 = (MR_Integer) 61;
        MR_Integer Var_55;
        MR_Integer Var_56;
        MR_Integer Var_57;
        MR_Integer Var_58;
        MR_Integer Mem_83;
        MR_Integer Off_84;

        Var_51 = (MR_Integer) ((MR_Unsigned) Var_53 + (MR_Unsigned) Var_54);
{
#define MR_PROC_LABEL mercury_drive__cd_main_write_5_p_0

	MR_Integer I;
	MR_Integer V;
	MR_Word IO0;
	MR_Word IO;

	I = Var_51 ;
	IO0 = (MR_Word)(MR_Integer) 0 ;
		{
V = md_cells[(unsigned) I]; IO = IO0;

		;}
#undef MR_PROC_LABEL
	 Mem_83  = V;
}
        Var_56 = (MR_Integer) 2;
        Var_55 = (Mem_83 >> Var_56);
        Var_57 = (MR_Integer) 1;
        Mode_13 = (Var_55 & Var_57);
        Var_58 = (MR_Integer) 1;
        Ret_14 = (Mem_83 & Var_58);
        succeeded = (Mode_13 == (MR_Integer) 0);
        if (succeeded)
        {
          MR_Integer Var_59 = (MR_Integer) 262143;

          Off_84 = (A_6 & Var_59);
        }
        else
        {
          MR_Integer Var_60;
          MR_Integer Var_61;
          MR_Integer Var_62 = (MR_Integer) 1;
          MR_Integer Var_63;
          MR_Integer Var_64;
          MR_Integer Var_65;

          Var_61 = (MR_Integer) ((MR_Unsigned) Var_62 - (MR_Unsigned) Ret_14);
          Var_63 = (MR_Integer) 17;
          Var_60 = (Var_61 << Var_63);
          Var_65 = (MR_Integer) 131071;
          Var_64 = (A_6 & Var_65);
          Off_84 = (Var_60 | Var_64);
        }
        succeeded = (S_7 == (MR_Integer) 1);
        if (succeeded)
        {
          MR_Integer Var_66;
          MR_Integer Var_68 = (MR_Integer) 827392;

          Var_66 = (MR_Integer) ((MR_Unsigned) Var_68 + (MR_Unsigned) Off_84);
{
#define MR_PROC_LABEL mercury_drive__cd_main_write_5_p_0

	MR_Integer I;
	MR_Integer V;
	MR_Word IO0;
	MR_Word IO;

	I = Var_66 ;
	V = V_8 ;
	IO0 = (MR_Word)(MR_Integer) 0 ;
		{
md_cells[(unsigned) I] = (unsigned) V; IO = IO0;

		;}
#undef MR_PROC_LABEL
}
        }
        else
        {
          MR_Integer Var_69;
          MR_Integer Var_70;
          MR_Integer Var_72 = (MR_Integer) 827392;
          MR_Integer Var_73;
          MR_Integer Var_74;
          MR_Integer Var_75;
          MR_Integer Var_77;
          MR_Integer Var_78;
          MR_Integer Var_79;
          MR_Integer Var_80;
          MR_Integer Var_81;
          MR_Integer Var_82;

          Var_69 = (MR_Integer) ((MR_Unsigned) Var_72 + (MR_Unsigned) Off_84);
          Var_73 = (MR_Integer) 8;
          Var_70 = (V_8 >> Var_73);
{
#define MR_PROC_LABEL mercury_drive__cd_main_write_5_p_0

	MR_Integer I;
	MR_Integer V;
	MR_Word IO0;
	MR_Word IO;

	I = Var_69 ;
	V = Var_70 ;
	IO0 = (MR_Word)(MR_Integer) 0 ;
		{
md_cells[(unsigned) I] = (unsigned) V; IO = IO0;

		;}
#undef MR_PROC_LABEL
}
          Var_77 = (MR_Integer) 827392;
          Var_80 = (MR_Integer) 1;
          Var_79 = (MR_Integer) ((MR_Unsigned) Off_84 + (MR_Unsigned) Var_80);
          Var_81 = (MR_Integer) 262143;
          Var_78 = (Var_79 & Var_81);
          Var_74 = (MR_Integer) ((MR_Unsigned) Var_77 + (MR_Unsigned) Var_78);
          Var_82 = (MR_Integer) 255;
          Var_75 = (V_8 & Var_82);
{
#define MR_PROC_LABEL mercury_drive__cd_main_write_5_p_0

	MR_Integer I;
	MR_Integer V;
	MR_Word IO0;
	MR_Word IO;

	I = Var_74 ;
	V = Var_75 ;
	IO0 = (MR_Word)(MR_Integer) 0 ;
		{
md_cells[(unsigned) I] = (unsigned) V; IO = IO0;

		;}
#undef MR_PROC_LABEL
}
        }
      }
    }
  }
}

static MR_Integer MR_CALL 
mercury_drive__z_0_f_0(void)
{
  {
    MR_Integer HeadVar__1_1 = (MR_Integer) 133376;

    return HeadVar__1_1;
  }
}

static void MR_CALL 
mercury_drive__ym_write_4_p_0(
  MR_Integer P_5,
  MR_Integer B_6)
{
  {
    MR_bool succeeded;
    MR_Integer Bank_8;
    MR_Integer Var_13 = (MR_Integer) 1;
    MR_Integer Var_14;
    MR_Integer Var_15;

    Bank_8 = (P_5 >> Var_13);
    Var_15 = (MR_Integer) 1;
    Var_14 = (P_5 & Var_15);
    succeeded = (Var_14 == (MR_Integer) 0);
    if (succeeded)
    {
      MR_Integer Var_16;
      MR_Integer Var_18 = (MR_Integer) 45;

      Var_16 = (MR_Integer) ((MR_Unsigned) Var_18 + (MR_Unsigned) Bank_8);
{
#define MR_PROC_LABEL mercury_drive__ym_write_4_p_0

	MR_Integer I;
	MR_Integer V;
	MR_Word IO0;
	MR_Word IO;

	I = Var_16 ;
	V = B_6 ;
	IO0 = (MR_Word)(MR_Integer) 0 ;
		{
md_cells[(unsigned) I] = (unsigned) V; IO = IO0;

		;}
#undef MR_PROC_LABEL
}
    }
    else
    {
      MR_Integer R_9;
      MR_Integer Var_19;
      MR_Integer Var_21 = (MR_Integer) 45;
      MR_Integer Var_22;
      MR_Integer Var_24;
      MR_Integer Var_25;
      MR_Integer Var_26;
      MR_Integer Var_27;
      MR_Integer Var_28;
      MR_Integer Var_29;
      MR_Integer Var_30;

      Var_19 = (MR_Integer) ((MR_Unsigned) Var_21 + (MR_Unsigned) Bank_8);
{
#define MR_PROC_LABEL mercury_drive__ym_write_4_p_0

	MR_Integer I;
	MR_Integer V;
	MR_Word IO0;
	MR_Word IO;

	I = Var_19 ;
	IO0 = (MR_Word)(MR_Integer) 0 ;
		{
V = md_cells[(unsigned) I]; IO = IO0;

		;}
#undef MR_PROC_LABEL
	 R_9  = V;
}
      Var_25 = (MR_Integer) 132352;
      Var_27 = (MR_Integer) 256;
      Var_26 = (MR_Integer) ((MR_Unsigned) Bank_8 * (MR_Unsigned) Var_27);
      Var_24 = (MR_Integer) ((MR_Unsigned) Var_25 + (MR_Unsigned) Var_26);
      Var_22 = (MR_Integer) ((MR_Unsigned) Var_24 + (MR_Unsigned) R_9);
{
#define MR_PROC_LABEL mercury_drive__ym_write_4_p_0

	MR_Integer I;
	MR_Integer V;
	MR_Word IO0;
	MR_Word IO;

	I = Var_22 ;
	V = B_6 ;
	IO0 = (MR_Word)(MR_Integer) 0 ;
		{
md_cells[(unsigned) I] = (unsigned) V; IO = IO0;

		;}
#undef MR_PROC_LABEL
}
      succeeded = (Bank_8 == (MR_Integer) 0);
      if (succeeded)
      {
        succeeded = (R_9 == (MR_Integer) 40);
        if (succeeded)
        {
          Var_30 = (MR_Integer) 3;
          Var_28 = (B_6 & Var_30);
          Var_29 = (MR_Integer) 3;
          succeeded = (Var_28 < Var_29);
        }
      }
      if (succeeded)
      {
        MR_Integer Ch_10;
        MR_Integer Var_31;
        MR_Integer Var_32 = (MR_Integer) 3;
        MR_Integer Var_33;
        MR_Integer Var_36;
        MR_Integer Var_34;
        MR_Integer Var_35;

        Var_31 = (B_6 & Var_32);
        Var_35 = (MR_Integer) 4;
        Var_34 = (B_6 & Var_35);
        succeeded = (Var_34 == (MR_Integer) 0);
        if (succeeded)
          Var_33 = (MR_Integer) 0;
        else
          Var_33 = (MR_Integer) 3;
        Ch_10 = (MR_Integer) ((MR_Unsigned) Var_31 + (MR_Unsigned) Var_33);
        Var_36 = (MR_Integer) 0;
        mercury_drive__keys_5_p_0(Var_36, Ch_10, B_6);
      }
    }
  }
}

static void MR_CALL 
mercury_drive__keys_5_p_0(
  MR_Integer I_6,
  MR_Integer Ch_7,
  MR_Integer B_8)
{
  while (MR_TRUE)
  {
    MR_bool succeeded;
    MR_Integer Var_15 = (MR_Integer) 4;

    // setup for model_det tailcalls optimized into a loop
    ;
    succeeded = (I_6 < Var_15);
    if (succeeded)
    {
      MR_Integer A_10;
      MR_Integer K_11;
      MR_Integer Old_12;
      MR_Integer Var_16;
      MR_Integer Var_17 = (MR_Integer) 133120;
      MR_Integer Var_18;
      MR_Integer Var_19 = (MR_Integer) 32;
      MR_Integer Var_20;
      MR_Integer Var_21;
      MR_Integer Var_22;
      MR_Integer Var_23;
      MR_Integer Var_24;
      MR_Integer Var_25;
      MR_Integer Var_26;
      MR_Integer Var_28;
      MR_Integer Var_43;
      MR_Integer Var_45;
      MR_Integer Var_46;
      MR_Integer Var_48;
      MR_Integer next_value_of_I_6;

      Var_18 = (MR_Integer) ((MR_Unsigned) Ch_7 * (MR_Unsigned) Var_19);
      Var_16 = (MR_Integer) ((MR_Unsigned) Var_17 + (MR_Unsigned) Var_18);
      Var_21 = (MR_Integer) 6;
      Var_20 = (MR_Integer) ((MR_Unsigned) I_6 * (MR_Unsigned) Var_21);
      A_10 = (MR_Integer) ((MR_Unsigned) Var_16 + (MR_Unsigned) Var_20);
      Var_24 = (MR_Integer) 4;
      Var_23 = (MR_Integer) ((MR_Unsigned) I_6 + (MR_Unsigned) Var_24);
      Var_22 = mercury__int__f_62_62_2_f_0(B_8, Var_23);
      Var_25 = (MR_Integer) 1;
      K_11 = (Var_22 & Var_25);
      Var_28 = (MR_Integer) 3;
      Var_26 = (MR_Integer) ((MR_Unsigned) A_10 + (MR_Unsigned) Var_28);
{
#define MR_PROC_LABEL mercury_drive__keys_5_p_0

	MR_Integer I;
	MR_Integer V;
	MR_Word IO0;
	MR_Word IO;

	I = Var_26 ;
	IO0 = (MR_Word)(MR_Integer) 0 ;
		{
V = md_cells[(unsigned) I]; IO = IO0;

		;}
#undef MR_PROC_LABEL
	 Old_12  = V;
}
      succeeded = (K_11 == (MR_Integer) 1);
      if (succeeded)
        succeeded = (Old_12 == (MR_Integer) 0);
      if (succeeded)
      {
        MR_Integer Var_29 = (MR_Integer) 0;
        MR_Integer Var_31;
        MR_Integer Var_32;
        MR_Integer Var_34;
        MR_Integer Var_35;
        MR_Integer Var_36;
        MR_Integer Var_38;

{
#define MR_PROC_LABEL mercury_drive__keys_5_p_0

	MR_Integer I;
	MR_Integer V;
	MR_Word IO0;
	MR_Word IO;

	I = A_10 ;
	V = Var_29 ;
	IO0 = (MR_Word)(MR_Integer) 0 ;
		{
md_cells[(unsigned) I] = (unsigned) V; IO = IO0;

		;}
#undef MR_PROC_LABEL
}
        Var_34 = (MR_Integer) 1;
        Var_31 = (MR_Integer) ((MR_Unsigned) A_10 + (MR_Unsigned) Var_34);
        Var_32 = (MR_Integer) 1;
{
#define MR_PROC_LABEL mercury_drive__keys_5_p_0

	MR_Integer I;
	MR_Integer V;
	MR_Word IO0;
	MR_Word IO;

	I = Var_31 ;
	V = Var_32 ;
	IO0 = (MR_Word)(MR_Integer) 0 ;
		{
md_cells[(unsigned) I] = (unsigned) V; IO = IO0;

		;}
#undef MR_PROC_LABEL
}
        Var_38 = (MR_Integer) 2;
        Var_35 = (MR_Integer) ((MR_Unsigned) A_10 + (MR_Unsigned) Var_38);
        Var_36 = (MR_Integer) 1;
{
#define MR_PROC_LABEL mercury_drive__keys_5_p_0

	MR_Integer I;
	MR_Integer V;
	MR_Word IO0;
	MR_Word IO;

	I = Var_35 ;
	V = Var_36 ;
	IO0 = (MR_Word)(MR_Integer) 0 ;
		{
md_cells[(unsigned) I] = (unsigned) V; IO = IO0;

		;}
#undef MR_PROC_LABEL
}
      }
      else
      {
        succeeded = (K_11 == (MR_Integer) 0);
        if (succeeded)
          succeeded = (Old_12 == (MR_Integer) 1);
        if (succeeded)
        {
          MR_Integer Var_39;
          MR_Integer Var_40;
          MR_Integer Var_42 = (MR_Integer) 2;

          Var_39 = (MR_Integer) ((MR_Unsigned) A_10 + (MR_Unsigned) Var_42);
          Var_40 = (MR_Integer) 4;
{
#define MR_PROC_LABEL mercury_drive__keys_5_p_0

	MR_Integer I;
	MR_Integer V;
	MR_Word IO0;
	MR_Word IO;

	I = Var_39 ;
	V = Var_40 ;
	IO0 = (MR_Word)(MR_Integer) 0 ;
		{
md_cells[(unsigned) I] = (unsigned) V; IO = IO0;

		;}
#undef MR_PROC_LABEL
}
        }
      }
      Var_45 = (MR_Integer) 3;
      Var_43 = (MR_Integer) ((MR_Unsigned) A_10 + (MR_Unsigned) Var_45);
{
#define MR_PROC_LABEL mercury_drive__keys_5_p_0

	MR_Integer I;
	MR_Integer V;
	MR_Word IO0;
	MR_Word IO;

	I = Var_43 ;
	V = K_11 ;
	IO0 = (MR_Word)(MR_Integer) 0 ;
		{
md_cells[(unsigned) I] = (unsigned) V; IO = IO0;

		;}
#undef MR_PROC_LABEL
}
      Var_48 = (MR_Integer) 1;
      Var_46 = (MR_Integer) ((MR_Unsigned) I_6 + (MR_Unsigned) Var_48);
      // direct tailcall eliminated
      ;
      next_value_of_I_6 = Var_46;
      I_6 = next_value_of_I_6;
      continue;
    }
    break;
  }
}

static void MR_CALL 
mercury_drive__psg_write_3_p_0(
  MR_Integer B_4)
{
  {
    MR_bool succeeded;
    MR_Integer R_6;
    MR_Integer Var_11;
    MR_Integer Var_12 = (MR_Integer) 128;
    MR_Integer Var_24;
    MR_Integer Var_25;

    Var_11 = (B_4 & Var_12);
    succeeded = (Var_11 != (MR_Integer) 0);
    if (succeeded)
    {
      MR_Integer Var_13;
      MR_Integer Var_14 = (MR_Integer) 4;
      MR_Integer Var_15;
      MR_Integer Var_16;
      MR_Integer Var_18;
      MR_Integer Var_19;

      Var_13 = (B_4 >> Var_14);
      Var_15 = (MR_Integer) 7;
      R_6 = (Var_13 & Var_15);
      Var_18 = (MR_Integer) 132096;
      Var_19 = (MR_Integer) 8;
      Var_16 = (MR_Integer) ((MR_Unsigned) Var_18 + (MR_Unsigned) Var_19);
{
#define MR_PROC_LABEL mercury_drive__psg_write_3_p_0

	MR_Integer I;
	MR_Integer V;
	MR_Word IO0;
	MR_Word IO;

	I = Var_16 ;
	V = R_6 ;
	IO0 = (MR_Word)(MR_Integer) 0 ;
		{
md_cells[(unsigned) I] = (unsigned) V; IO = IO0;

		;}
#undef MR_PROC_LABEL
}
    }
    else
    {
      MR_Integer Var_20;
      MR_Integer Var_22 = (MR_Integer) 132096;
      MR_Integer Var_23 = (MR_Integer) 8;

      Var_20 = (MR_Integer) ((MR_Unsigned) Var_22 + (MR_Unsigned) Var_23);
{
#define MR_PROC_LABEL mercury_drive__psg_write_3_p_0

	MR_Integer I;
	MR_Integer V;
	MR_Word IO0;
	MR_Word IO;

	I = Var_20 ;
	IO0 = (MR_Word)(MR_Integer) 0 ;
		{
V = md_cells[(unsigned) I]; IO = IO0;

		;}
#undef MR_PROC_LABEL
	 R_6  = V;
}
    }
    Var_25 = (MR_Integer) 1;
    Var_24 = (R_6 & Var_25);
    succeeded = (Var_24 == (MR_Integer) 1);
    if (succeeded)
    {
      MR_Integer Var_26;
      MR_Integer Var_27;
      MR_Integer Var_29 = (MR_Integer) 132096;
      MR_Integer Var_30;

      Var_26 = (MR_Integer) ((MR_Unsigned) Var_29 + (MR_Unsigned) R_6);
      Var_30 = (MR_Integer) 15;
      Var_27 = (B_4 & Var_30);
{
#define MR_PROC_LABEL mercury_drive__psg_write_3_p_0

	MR_Integer I;
	MR_Integer V;
	MR_Word IO0;
	MR_Word IO;

	I = Var_26 ;
	V = Var_27 ;
	IO0 = (MR_Word)(MR_Integer) 0 ;
		{
md_cells[(unsigned) I] = (unsigned) V; IO = IO0;

		;}
#undef MR_PROC_LABEL
}
    }
    else
    {
      succeeded = (R_6 == (MR_Integer) 6);
      if (succeeded)
      {
        MR_Integer Var_31;
        MR_Integer Var_32;
        MR_Integer Var_34 = (MR_Integer) 132096;
        MR_Integer Var_35 = (MR_Integer) 6;
        MR_Integer Var_36;
        MR_Integer Var_37;
        MR_Integer Var_38;
        MR_Integer Var_40;
        MR_Integer Var_41;

        Var_31 = (MR_Integer) ((MR_Unsigned) Var_34 + (MR_Unsigned) Var_35);
        Var_36 = (MR_Integer) 7;
        Var_32 = (B_4 & Var_36);
{
#define MR_PROC_LABEL mercury_drive__psg_write_3_p_0

	MR_Integer I;
	MR_Integer V;
	MR_Word IO0;
	MR_Word IO;

	I = Var_31 ;
	V = Var_32 ;
	IO0 = (MR_Word)(MR_Integer) 0 ;
		{
md_cells[(unsigned) I] = (unsigned) V; IO = IO0;

		;}
#undef MR_PROC_LABEL
}
        Var_40 = (MR_Integer) 132096;
        Var_41 = (MR_Integer) 14;
        Var_37 = (MR_Integer) ((MR_Unsigned) Var_40 + (MR_Unsigned) Var_41);
        Var_38 = (MR_Integer) 32768;
{
#define MR_PROC_LABEL mercury_drive__psg_write_3_p_0

	MR_Integer I;
	MR_Integer V;
	MR_Word IO0;
	MR_Word IO;

	I = Var_37 ;
	V = Var_38 ;
	IO0 = (MR_Word)(MR_Integer) 0 ;
		{
md_cells[(unsigned) I] = (unsigned) V; IO = IO0;

		;}
#undef MR_PROC_LABEL
}
      }
      else
      {
        MR_Integer Old_7;
        MR_Integer New_8;
        MR_Integer Var_42;
        MR_Integer Var_44 = (MR_Integer) 132096;
        MR_Integer Var_57;
        MR_Integer Var_59;
        MR_Integer Var_45;
        MR_Integer Var_46;

        Var_42 = (MR_Integer) ((MR_Unsigned) Var_44 + (MR_Unsigned) R_6);
{
#define MR_PROC_LABEL mercury_drive__psg_write_3_p_0

	MR_Integer I;
	MR_Integer V;
	MR_Word IO0;
	MR_Word IO;

	I = Var_42 ;
	IO0 = (MR_Word)(MR_Integer) 0 ;
		{
V = md_cells[(unsigned) I]; IO = IO0;

		;}
#undef MR_PROC_LABEL
	 Old_7  = V;
}
        Var_46 = (MR_Integer) 128;
        Var_45 = (B_4 & Var_46);
        succeeded = (Var_45 != (MR_Integer) 0);
        if (succeeded)
        {
          MR_Integer Var_47;
          MR_Integer Var_48 = (MR_Integer) 1008;
          MR_Integer Var_49;
          MR_Integer Var_50;

          Var_47 = (Old_7 & Var_48);
          Var_50 = (MR_Integer) 15;
          Var_49 = (B_4 & Var_50);
          New_8 = (Var_47 | Var_49);
        }
        else
        {
          MR_Integer Var_51;
          MR_Integer Var_52 = (MR_Integer) 15;
          MR_Integer Var_53;
          MR_Integer Var_54;
          MR_Integer Var_55;
          MR_Integer Var_56;

          Var_51 = (Old_7 & Var_52);
          Var_55 = (MR_Integer) 63;
          Var_54 = (B_4 & Var_55);
          Var_56 = (MR_Integer) 4;
          Var_53 = (Var_54 << Var_56);
          New_8 = (Var_51 | Var_53);
        }
        Var_59 = (MR_Integer) 132096;
        Var_57 = (MR_Integer) ((MR_Unsigned) Var_59 + (MR_Unsigned) R_6);
{
#define MR_PROC_LABEL mercury_drive__psg_write_3_p_0

	MR_Integer I;
	MR_Integer V;
	MR_Word IO0;
	MR_Word IO;

	I = Var_57 ;
	V = New_8 ;
	IO0 = (MR_Word)(MR_Integer) 0 ;
		{
md_cells[(unsigned) I] = (unsigned) V; IO = IO0;

		;}
#undef MR_PROC_LABEL
}
      }
    }
  }
}

static void MR_CALL 
mercury_drive__vdp_control_3_p_0(
  MR_Integer W_4)
{
  {
    MR_bool succeeded;
    MR_Integer P_6;
    MR_Integer Var_13 = (MR_Integer) 26;
    MR_Integer Var_15;
    MR_Integer Var_16;

{
#define MR_PROC_LABEL mercury_drive__vdp_control_3_p_0

	MR_Integer I;
	MR_Integer V;
	MR_Word IO0;
	MR_Word IO;

	I = Var_13 ;
	IO0 = (MR_Word)(MR_Integer) 0 ;
		{
V = md_cells[(unsigned) I]; IO = IO0;

		;}
#undef MR_PROC_LABEL
	 P_6  = V;
}
    succeeded = (P_6 == (MR_Integer) 0);
    if (succeeded)
    {
      Var_16 = (MR_Integer) 49152;
      Var_15 = (W_4 & Var_16);
      succeeded = (Var_15 == (MR_Integer) 32768);
    }
    if (succeeded)
    {
      MR_Integer R_7;
      MR_Integer Var_17;
      MR_Integer Var_18 = (MR_Integer) 8;
      MR_Integer Var_19;
      MR_Integer Var_20;
      MR_Integer Var_21;
      MR_Integer Var_23;
      MR_Integer Var_24;
      MR_Integer Var_25;
      MR_Integer Var_26;

      Var_17 = (W_4 >> Var_18);
      Var_19 = (MR_Integer) 31;
      R_7 = (Var_17 & Var_19);
      Var_23 = (MR_Integer) 131712;
      Var_20 = (MR_Integer) ((MR_Unsigned) Var_23 + (MR_Unsigned) R_7);
      Var_24 = (MR_Integer) 255;
      Var_21 = (W_4 & Var_24);
{
#define MR_PROC_LABEL mercury_drive__vdp_control_3_p_0

	MR_Integer I;
	MR_Integer V;
	MR_Word IO0;
	MR_Word IO;

	I = Var_20 ;
	V = Var_21 ;
	IO0 = (MR_Word)(MR_Integer) 0 ;
		{
md_cells[(unsigned) I] = (unsigned) V; IO = IO0;

		;}
#undef MR_PROC_LABEL
}
      Var_25 = (MR_Integer) 25;
      Var_26 = (MR_Integer) 0;
{
#define MR_PROC_LABEL mercury_drive__vdp_control_3_p_0

	MR_Integer I;
	MR_Integer V;
	MR_Word IO0;
	MR_Word IO;

	I = Var_25 ;
	V = Var_26 ;
	IO0 = (MR_Word)(MR_Integer) 0 ;
		{
md_cells[(unsigned) I] = (unsigned) V; IO = IO0;

		;}
#undef MR_PROC_LABEL
}
    }
    else
    {
      succeeded = (P_6 == (MR_Integer) 0);
      if (succeeded)
      {
        MR_Integer Var_28 = (MR_Integer) 27;
        MR_Integer Var_30;
        MR_Integer Var_31;

{
#define MR_PROC_LABEL mercury_drive__vdp_control_3_p_0

	MR_Integer I;
	MR_Integer V;
	MR_Word IO0;
	MR_Word IO;

	I = Var_28 ;
	V = W_4 ;
	IO0 = (MR_Word)(MR_Integer) 0 ;
		{
md_cells[(unsigned) I] = (unsigned) V; IO = IO0;

		;}
#undef MR_PROC_LABEL
}
        Var_30 = (MR_Integer) 26;
        Var_31 = (MR_Integer) 1;
{
#define MR_PROC_LABEL mercury_drive__vdp_control_3_p_0

	MR_Integer I;
	MR_Integer V;
	MR_Word IO0;
	MR_Word IO;

	I = Var_30 ;
	V = Var_31 ;
	IO0 = (MR_Word)(MR_Integer) 0 ;
		{
md_cells[(unsigned) I] = (unsigned) V; IO = IO0;

		;}
#undef MR_PROC_LABEL
}
      }
      else
      {
        MR_Integer F_8;
        MR_Integer A_9;
        MR_Integer C_10;
        MR_Integer Var_33 = (MR_Integer) 27;
        MR_Integer Var_35;
        MR_Integer Var_36;
        MR_Integer Var_37;
        MR_Integer Var_38;
        MR_Integer Var_39;
        MR_Integer Var_40;
        MR_Integer Var_41;
        MR_Integer Var_42;
        MR_Integer Var_43;
        MR_Integer Var_44;
        MR_Integer Var_45;
        MR_Integer Var_46;
        MR_Integer Var_47;
        MR_Integer Var_48;
        MR_Integer Var_49;
        MR_Integer Var_51;
        MR_Integer Var_53;
        MR_Integer Var_54;
        MR_Integer Var_56;
        MR_Integer Var_57;

{
#define MR_PROC_LABEL mercury_drive__vdp_control_3_p_0

	MR_Integer I;
	MR_Integer V;
	MR_Word IO0;
	MR_Word IO;

	I = Var_33 ;
	IO0 = (MR_Word)(MR_Integer) 0 ;
		{
V = md_cells[(unsigned) I]; IO = IO0;

		;}
#undef MR_PROC_LABEL
	 F_8  = V;
}
        Var_36 = (MR_Integer) 16383;
        Var_35 = (F_8 & Var_36);
        Var_39 = (MR_Integer) 3;
        Var_38 = (W_4 & Var_39);
        Var_40 = (MR_Integer) 14;
        Var_37 = (Var_38 << Var_40);
        A_9 = (Var_35 | Var_37);
        Var_43 = (MR_Integer) 14;
        Var_42 = (F_8 >> Var_43);
        Var_44 = (MR_Integer) 3;
        Var_41 = (Var_42 & Var_44);
        Var_47 = (MR_Integer) 2;
        Var_46 = (W_4 >> Var_47);
        Var_48 = (MR_Integer) 60;
        Var_45 = (Var_46 & Var_48);
        C_10 = (Var_41 | Var_45);
        Var_49 = (MR_Integer) 24;
{
#define MR_PROC_LABEL mercury_drive__vdp_control_3_p_0

	MR_Integer I;
	MR_Integer V;
	MR_Word IO0;
	MR_Word IO;

	I = Var_49 ;
	V = A_9 ;
	IO0 = (MR_Word)(MR_Integer) 0 ;
		{
md_cells[(unsigned) I] = (unsigned) V; IO = IO0;

		;}
#undef MR_PROC_LABEL
}
        Var_51 = (MR_Integer) 25;
{
#define MR_PROC_LABEL mercury_drive__vdp_control_3_p_0

	MR_Integer I;
	MR_Integer V;
	MR_Word IO0;
	MR_Word IO;

	I = Var_51 ;
	V = C_10 ;
	IO0 = (MR_Word)(MR_Integer) 0 ;
		{
md_cells[(unsigned) I] = (unsigned) V; IO = IO0;

		;}
#undef MR_PROC_LABEL
}
        Var_53 = (MR_Integer) 26;
        Var_54 = (MR_Integer) 0;
{
#define MR_PROC_LABEL mercury_drive__vdp_control_3_p_0

	MR_Integer I;
	MR_Integer V;
	MR_Word IO0;
	MR_Word IO;

	I = Var_53 ;
	V = Var_54 ;
	IO0 = (MR_Word)(MR_Integer) 0 ;
		{
md_cells[(unsigned) I] = (unsigned) V; IO = IO0;

		;}
#undef MR_PROC_LABEL
}
        Var_57 = (MR_Integer) 32;
        Var_56 = (C_10 & Var_57);
        succeeded = (Var_56 != (MR_Integer) 0);
        if (succeeded)
          mercury_drive__vdp_dma_2_p_0();
      }
    }
  }
}

static void MR_CALL 
mercury_drive__vdp_dma_2_p_0(void)
{
  {
    MR_bool succeeded;
    MR_Integer H_4;
    MR_Integer En_5;
    MR_Integer Var_16;
    MR_Integer Var_18 = (MR_Integer) 131712;
    MR_Integer Var_19 = (MR_Integer) 23;
    MR_Integer Var_20;
    MR_Integer Var_22;
    MR_Integer Var_23;
    MR_Integer Var_24;
    MR_Integer Var_25;
    MR_Integer Var_26;

    Var_16 = (MR_Integer) ((MR_Unsigned) Var_18 + (MR_Unsigned) Var_19);
{
#define MR_PROC_LABEL mercury_drive__vdp_dma_2_p_0

	MR_Integer I;
	MR_Integer V;
	MR_Word IO0;
	MR_Word IO;

	I = Var_16 ;
	IO0 = (MR_Word)(MR_Integer) 0 ;
		{
V = md_cells[(unsigned) I]; IO = IO0;

		;}
#undef MR_PROC_LABEL
	 H_4  = V;
}
    Var_22 = (MR_Integer) 131712;
    Var_23 = (MR_Integer) 1;
    Var_20 = (MR_Integer) ((MR_Unsigned) Var_22 + (MR_Unsigned) Var_23);
{
#define MR_PROC_LABEL mercury_drive__vdp_dma_2_p_0

	MR_Integer I;
	MR_Integer V;
	MR_Word IO0;
	MR_Word IO;

	I = Var_20 ;
	IO0 = (MR_Word)(MR_Integer) 0 ;
		{
V = md_cells[(unsigned) I]; IO = IO0;

		;}
#undef MR_PROC_LABEL
	 En_5  = V;
}
    Var_24 = (MR_Integer) 128;
    succeeded = (H_4 < Var_24);
    if (succeeded)
    {
      Var_26 = (MR_Integer) 16;
      Var_25 = (En_5 & Var_26);
      succeeded = (Var_25 != (MR_Integer) 0);
    }
    if (succeeded)
    {
      MR_Integer L_6;
      MR_Integer M_7;
      MR_Integer N0_8;
      MR_Integer N1_9;
      MR_Integer Src_10;
      MR_Integer N_11;
      MR_Integer Count_12;
      MR_Integer End_13;
      MR_Integer Var_27;
      MR_Integer Var_29 = (MR_Integer) 131712;
      MR_Integer Var_30 = (MR_Integer) 21;
      MR_Integer Var_31;
      MR_Integer Var_33;
      MR_Integer Var_34;
      MR_Integer Var_35;
      MR_Integer Var_37;
      MR_Integer Var_38;
      MR_Integer Var_39;
      MR_Integer Var_41;
      MR_Integer Var_42;
      MR_Integer Var_43;
      MR_Integer Var_44;
      MR_Integer Var_45;
      MR_Integer Var_46;
      MR_Integer Var_47;
      MR_Integer Var_48;
      MR_Integer Var_49;
      MR_Integer Var_50;
      MR_Integer Var_52;
      MR_Integer Var_53;
      MR_Integer Var_54;
      MR_Integer Var_56;
      MR_Integer Var_57;
      MR_Integer Var_58;
      MR_Integer Var_59;
      MR_Integer Var_60;
      MR_Integer Var_62;
      MR_Integer Var_63;
      MR_Integer Var_64;
      MR_Integer Var_65;
      MR_Integer Var_66;
      MR_Integer Var_67;
      MR_Integer Var_68;
      MR_Integer Var_70;
      MR_Integer Var_71;
      MR_Integer Var_72;
      MR_Integer Var_73;
      MR_Integer Var_75;
      MR_Integer Var_76;

      Var_27 = (MR_Integer) ((MR_Unsigned) Var_29 + (MR_Unsigned) Var_30);
{
#define MR_PROC_LABEL mercury_drive__vdp_dma_2_p_0

	MR_Integer I;
	MR_Integer V;
	MR_Word IO0;
	MR_Word IO;

	I = Var_27 ;
	IO0 = (MR_Word)(MR_Integer) 0 ;
		{
V = md_cells[(unsigned) I]; IO = IO0;

		;}
#undef MR_PROC_LABEL
	 L_6  = V;
}
      Var_33 = (MR_Integer) 131712;
      Var_34 = (MR_Integer) 22;
      Var_31 = (MR_Integer) ((MR_Unsigned) Var_33 + (MR_Unsigned) Var_34);
{
#define MR_PROC_LABEL mercury_drive__vdp_dma_2_p_0

	MR_Integer I;
	MR_Integer V;
	MR_Word IO0;
	MR_Word IO;

	I = Var_31 ;
	IO0 = (MR_Word)(MR_Integer) 0 ;
		{
V = md_cells[(unsigned) I]; IO = IO0;

		;}
#undef MR_PROC_LABEL
	 M_7  = V;
}
      Var_37 = (MR_Integer) 131712;
      Var_38 = (MR_Integer) 19;
      Var_35 = (MR_Integer) ((MR_Unsigned) Var_37 + (MR_Unsigned) Var_38);
{
#define MR_PROC_LABEL mercury_drive__vdp_dma_2_p_0

	MR_Integer I;
	MR_Integer V;
	MR_Word IO0;
	MR_Word IO;

	I = Var_35 ;
	IO0 = (MR_Word)(MR_Integer) 0 ;
		{
V = md_cells[(unsigned) I]; IO = IO0;

		;}
#undef MR_PROC_LABEL
	 N0_8  = V;
}
      Var_41 = (MR_Integer) 131712;
      Var_42 = (MR_Integer) 20;
      Var_39 = (MR_Integer) ((MR_Unsigned) Var_41 + (MR_Unsigned) Var_42);
{
#define MR_PROC_LABEL mercury_drive__vdp_dma_2_p_0

	MR_Integer I;
	MR_Integer V;
	MR_Word IO0;
	MR_Word IO;

	I = Var_39 ;
	IO0 = (MR_Word)(MR_Integer) 0 ;
		{
V = md_cells[(unsigned) I]; IO = IO0;

		;}
#undef MR_PROC_LABEL
	 N1_9  = V;
}
      Var_45 = (MR_Integer) 16;
      Var_44 = (H_4 << Var_45);
      Var_47 = (MR_Integer) 8;
      Var_46 = (M_7 << Var_47);
      Var_43 = (Var_44 | Var_46);
      Src_10 = (Var_43 | L_6);
      Var_49 = (MR_Integer) 8;
      Var_48 = (N1_9 << Var_49);
      N_11 = (Var_48 | N0_8);
      succeeded = (N_11 == (MR_Integer) 0);
      if (succeeded)
        Count_12 = (MR_Integer) 65536;
      else
        Count_12 = N_11;
      Var_52 = (MR_Integer) 1;
      Var_50 = (Src_10 << Var_52);
      mercury_drive__dma_words_4_p_0(Count_12, Var_50);
      End_13 = (MR_Integer) ((MR_Unsigned) Src_10 + (MR_Unsigned) Count_12);
      Var_56 = (MR_Integer) 131712;
      Var_57 = (MR_Integer) 21;
      Var_53 = (MR_Integer) ((MR_Unsigned) Var_56 + (MR_Unsigned) Var_57);
      Var_58 = (MR_Integer) 255;
      Var_54 = (End_13 & Var_58);
{
#define MR_PROC_LABEL mercury_drive__vdp_dma_2_p_0

	MR_Integer I;
	MR_Integer V;
	MR_Word IO0;
	MR_Word IO;

	I = Var_53 ;
	V = Var_54 ;
	IO0 = (MR_Word)(MR_Integer) 0 ;
		{
md_cells[(unsigned) I] = (unsigned) V; IO = IO0;

		;}
#undef MR_PROC_LABEL
}
      Var_62 = (MR_Integer) 131712;
      Var_63 = (MR_Integer) 22;
      Var_59 = (MR_Integer) ((MR_Unsigned) Var_62 + (MR_Unsigned) Var_63);
      Var_65 = (MR_Integer) 8;
      Var_64 = (End_13 >> Var_65);
      Var_66 = (MR_Integer) 255;
      Var_60 = (Var_64 & Var_66);
{
#define MR_PROC_LABEL mercury_drive__vdp_dma_2_p_0

	MR_Integer I;
	MR_Integer V;
	MR_Word IO0;
	MR_Word IO;

	I = Var_59 ;
	V = Var_60 ;
	IO0 = (MR_Word)(MR_Integer) 0 ;
		{
md_cells[(unsigned) I] = (unsigned) V; IO = IO0;

		;}
#undef MR_PROC_LABEL
}
      Var_70 = (MR_Integer) 131712;
      Var_71 = (MR_Integer) 19;
      Var_67 = (MR_Integer) ((MR_Unsigned) Var_70 + (MR_Unsigned) Var_71);
      Var_68 = (MR_Integer) 0;
{
#define MR_PROC_LABEL mercury_drive__vdp_dma_2_p_0

	MR_Integer I;
	MR_Integer V;
	MR_Word IO0;
	MR_Word IO;

	I = Var_67 ;
	V = Var_68 ;
	IO0 = (MR_Word)(MR_Integer) 0 ;
		{
md_cells[(unsigned) I] = (unsigned) V; IO = IO0;

		;}
#undef MR_PROC_LABEL
}
      Var_75 = (MR_Integer) 131712;
      Var_76 = (MR_Integer) 20;
      Var_72 = (MR_Integer) ((MR_Unsigned) Var_75 + (MR_Unsigned) Var_76);
      Var_73 = (MR_Integer) 0;
{
#define MR_PROC_LABEL mercury_drive__vdp_dma_2_p_0

	MR_Integer I;
	MR_Integer V;
	MR_Word IO0;
	MR_Word IO;

	I = Var_72 ;
	V = Var_73 ;
	IO0 = (MR_Word)(MR_Integer) 0 ;
		{
md_cells[(unsigned) I] = (unsigned) V; IO = IO0;

		;}
#undef MR_PROC_LABEL
}
    }
  }
}

static void MR_CALL 
mercury_drive__dma_words_4_p_0(
  MR_Integer N_5,
  MR_Integer A_6)
{
  while (MR_TRUE)
  {
    MR_bool succeeded;
    MR_Integer Var_13 = (MR_Integer) 0;

    // setup for model_det tailcalls optimized into a loop
    ;
    succeeded = (N_5 > Var_13);
    if (succeeded)
    {
      MR_Integer AA_8;
      MR_Integer Hw_9;
      MR_Integer W_10;
      MR_Integer Var_14 = (MR_Integer) 16777215;
      MR_Integer Var_15;
      MR_Integer Var_33;
      MR_Integer Var_34;
      MR_Integer Var_36;
      MR_Integer Var_37;
      MR_Integer Var_17;
      MR_Integer next_value_of_N_5;
      MR_Integer next_value_of_A_6;

      AA_8 = (A_6 & Var_14);
      Var_15 = (MR_Integer) 55;
{
#define MR_PROC_LABEL mercury_drive__dma_words_4_p_0

	MR_Integer I;
	MR_Integer V;
	MR_Word IO0;
	MR_Word IO;

	I = Var_15 ;
	IO0 = (MR_Word)(MR_Integer) 0 ;
		{
V = md_cells[(unsigned) I]; IO = IO0;

		;}
#undef MR_PROC_LABEL
	 Hw_9  = V;
}
      succeeded = (Hw_9 == (MR_Integer) 1);
      if (succeeded)
      {
        Var_17 = (MR_Integer) 4194304;
        succeeded = (AA_8 < Var_17);
      }
      if (succeeded)
      {
        MR_Integer Var_18 = (MR_Integer) 2;

        mercury_drive__bus_read_5_p_0(AA_8, Var_18, &W_10);
      }
      else
      {
        MR_Integer Var_20 = (MR_Integer) 4194304;

        succeeded = (AA_8 < Var_20);
        if (succeeded)
        {
          MR_Integer Var_21;
          MR_Integer Var_22;
          MR_Integer Var_23;
          MR_Integer Var_24;
          MR_Integer Var_25;
          MR_Integer Var_26;
          MR_Integer Var_27;
          MR_Integer Var_28;

{
#define MR_PROC_LABEL mercury_drive__dma_words_4_p_0

	MR_Integer I;
	MR_Integer V;

	I = AA_8 ;
		{
V = (unsigned long long) I < md_rom_size ? md_rom[(unsigned)I] : 255;

		;}
#undef MR_PROC_LABEL
	 Var_22  = V;
}
          Var_23 = (MR_Integer) 8;
          Var_21 = (Var_22 << Var_23);
          Var_27 = (MR_Integer) 1;
          Var_26 = (MR_Integer) ((MR_Unsigned) A_6 + (MR_Unsigned) Var_27);
          Var_28 = (MR_Integer) 16777215;
          Var_25 = (Var_26 & Var_28);
{
#define MR_PROC_LABEL mercury_drive__dma_words_4_p_0

	MR_Integer I;
	MR_Integer V;

	I = Var_25 ;
		{
V = (unsigned long long) I < md_rom_size ? md_rom[(unsigned)I] : 255;

		;}
#undef MR_PROC_LABEL
	 Var_24  = V;
}
          W_10 = (Var_21 | Var_24);
        }
        else
        {
          MR_Integer Var_29 = (MR_Integer) 14680064;

          succeeded = (AA_8 >= Var_29);
          if (succeeded)
          {
            MR_Integer Var_30 = (MR_Integer) 2;

            mercury_drive__bus_read_5_p_0(AA_8, Var_30, &W_10);
          }
          else
            W_10 = (MR_Integer) 0;
        }
      }
      mercury_drive__vdp_data_3_p_0(W_10);
      Var_36 = (MR_Integer) 1;
      Var_33 = (MR_Integer) ((MR_Unsigned) N_5 - (MR_Unsigned) Var_36);
      Var_37 = (MR_Integer) 2;
      Var_34 = (MR_Integer) ((MR_Unsigned) A_6 + (MR_Unsigned) Var_37);
      // direct tailcall eliminated
      ;
      next_value_of_N_5 = Var_33;
      next_value_of_A_6 = Var_34;
      N_5 = next_value_of_N_5;
      A_6 = next_value_of_A_6;
      continue;
    }
    break;
  }
}

static void MR_CALL 
mercury_drive__vdp_data_3_p_0(
  MR_Integer V_4)
{
  {
    MR_bool succeeded;
    MR_Integer A_6;
    MR_Integer C_7;
    MR_Integer Code_8;
    MR_Integer Var_15 = (MR_Integer) 26;
    MR_Integer Var_16 = (MR_Integer) 0;
    MR_Integer Var_18;
    MR_Integer Var_20;
    MR_Integer Var_22;

{
#define MR_PROC_LABEL mercury_drive__vdp_data_3_p_0

	MR_Integer I;
	MR_Integer V;
	MR_Word IO0;
	MR_Word IO;

	I = Var_15 ;
	V = Var_16 ;
	IO0 = (MR_Word)(MR_Integer) 0 ;
		{
md_cells[(unsigned) I] = (unsigned) V; IO = IO0;

		;}
#undef MR_PROC_LABEL
}
    Var_18 = (MR_Integer) 24;
{
#define MR_PROC_LABEL mercury_drive__vdp_data_3_p_0

	MR_Integer I;
	MR_Integer V;
	MR_Word IO0;
	MR_Word IO;

	I = Var_18 ;
	IO0 = (MR_Word)(MR_Integer) 0 ;
		{
V = md_cells[(unsigned) I]; IO = IO0;

		;}
#undef MR_PROC_LABEL
	 A_6  = V;
}
    Var_20 = (MR_Integer) 25;
{
#define MR_PROC_LABEL mercury_drive__vdp_data_3_p_0

	MR_Integer I;
	MR_Integer V;
	MR_Word IO0;
	MR_Word IO;

	I = Var_20 ;
	IO0 = (MR_Word)(MR_Integer) 0 ;
		{
V = md_cells[(unsigned) I]; IO = IO0;

		;}
#undef MR_PROC_LABEL
	 C_7  = V;
}
    Var_22 = (MR_Integer) 15;
    Code_8 = (C_7 & Var_22);
    succeeded = (Code_8 == (MR_Integer) 1);
    if (succeeded)
    {
      MR_Integer Var_23;
      MR_Integer Var_24;
      MR_Integer Var_26 = (MR_Integer) 66048;
      MR_Integer Var_27;
      MR_Integer Var_28;
      MR_Integer Var_29;
      MR_Integer Var_31;
      MR_Integer Var_32;
      MR_Integer Var_33;
      MR_Integer Var_34;

      Var_23 = (MR_Integer) ((MR_Unsigned) Var_26 + (MR_Unsigned) A_6);
      Var_27 = (MR_Integer) 8;
      Var_24 = (V_4 >> Var_27);
{
#define MR_PROC_LABEL mercury_drive__vdp_data_3_p_0

	MR_Integer I;
	MR_Integer V;
	MR_Word IO0;
	MR_Word IO;

	I = Var_23 ;
	V = Var_24 ;
	IO0 = (MR_Word)(MR_Integer) 0 ;
		{
md_cells[(unsigned) I] = (unsigned) V; IO = IO0;

		;}
#undef MR_PROC_LABEL
}
      Var_31 = (MR_Integer) 66048;
      Var_33 = (MR_Integer) 1;
      Var_32 = (A_6 ^ Var_33);
      Var_28 = (MR_Integer) ((MR_Unsigned) Var_31 + (MR_Unsigned) Var_32);
      Var_34 = (MR_Integer) 255;
      Var_29 = (V_4 & Var_34);
{
#define MR_PROC_LABEL mercury_drive__vdp_data_3_p_0

	MR_Integer I;
	MR_Integer V;
	MR_Word IO0;
	MR_Word IO;

	I = Var_28 ;
	V = Var_29 ;
	IO0 = (MR_Word)(MR_Integer) 0 ;
		{
md_cells[(unsigned) I] = (unsigned) V; IO = IO0;

		;}
#undef MR_PROC_LABEL
}
    }
    else
    {
      succeeded = (Code_8 == (MR_Integer) 3);
      if (succeeded)
      {
        MR_Integer I_9;
        MR_Integer R_10;
        MR_Integer G_11;
        MR_Integer B_12;
        MR_Integer Var_35;
        MR_Integer Var_36 = (MR_Integer) 1;
        MR_Integer Var_37;
        MR_Integer Var_38;
        MR_Integer Var_39;
        MR_Integer Var_41;
        MR_Integer Var_42;
        MR_Integer Var_43;
        MR_Integer Var_44;
        MR_Integer Var_45;
        MR_Integer Var_46;
        MR_Integer Var_47;
        MR_Integer Var_48;
        MR_Integer Var_49;
        MR_Integer Var_50;
        MR_Integer Var_51;
        MR_Integer Var_52;
        MR_Integer Var_53;
        MR_Integer Var_54;
        MR_Integer Var_55;
        MR_Integer Var_56;
        MR_Integer Var_57;
        MR_Integer Var_58;
        MR_Integer Var_59;
        MR_Integer Var_60;
        MR_Integer Var_61;
        MR_Integer Var_62;
        MR_Integer Var_63;
        MR_Integer Var_64;
        MR_Integer Var_65;
        MR_Integer Var_67;
        MR_Integer Var_68;
        MR_Integer Var_69;
        MR_Integer Var_70;
        MR_Integer Var_71;
        MR_Integer Var_72;
        MR_Integer Var_73;
        MR_Integer Var_74;

        Var_35 = (A_6 >> Var_36);
        Var_37 = (MR_Integer) 63;
        I_9 = (Var_35 & Var_37);
        Var_41 = (MR_Integer) 131584;
        Var_38 = (MR_Integer) ((MR_Unsigned) Var_41 + (MR_Unsigned) I_9);
        Var_42 = (MR_Integer) 3822;
        Var_39 = (V_4 & Var_42);
{
#define MR_PROC_LABEL mercury_drive__vdp_data_3_p_0

	MR_Integer I;
	MR_Integer V;
	MR_Word IO0;
	MR_Word IO;

	I = Var_38 ;
	V = Var_39 ;
	IO0 = (MR_Word)(MR_Integer) 0 ;
		{
md_cells[(unsigned) I] = (unsigned) V; IO = IO0;

		;}
#undef MR_PROC_LABEL
}
        Var_46 = (MR_Integer) 1;
        Var_45 = (V_4 >> Var_46);
        Var_47 = (MR_Integer) 7;
        Var_44 = (Var_45 & Var_47);
        Var_48 = (MR_Integer) 255;
        Var_43 = (MR_Integer) ((MR_Unsigned) Var_44 * (MR_Unsigned) Var_48);
        Var_49 = (MR_Integer) 7;
        R_10 = (Var_43 / Var_49);
        Var_53 = (MR_Integer) 5;
        Var_52 = (V_4 >> Var_53);
        Var_54 = (MR_Integer) 7;
        Var_51 = (Var_52 & Var_54);
        Var_55 = (MR_Integer) 255;
        Var_50 = (MR_Integer) ((MR_Unsigned) Var_51 * (MR_Unsigned) Var_55);
        Var_56 = (MR_Integer) 7;
        G_11 = (Var_50 / Var_56);
        Var_60 = (MR_Integer) 9;
        Var_59 = (V_4 >> Var_60);
        Var_61 = (MR_Integer) 7;
        Var_58 = (Var_59 & Var_61);
        Var_62 = (MR_Integer) 255;
        Var_57 = (MR_Integer) ((MR_Unsigned) Var_58 * (MR_Unsigned) Var_62);
        Var_63 = (MR_Integer) 7;
        B_12 = (Var_57 / Var_63);
        Var_67 = (MR_Integer) 131840;
        Var_64 = (MR_Integer) ((MR_Unsigned) Var_67 + (MR_Unsigned) I_9);
        Var_70 = (MR_Integer) 4278190080;
        Var_72 = (MR_Integer) 16;
        Var_71 = (B_12 << Var_72);
        Var_69 = (Var_70 | Var_71);
        Var_74 = (MR_Integer) 8;
        Var_73 = (G_11 << Var_74);
        Var_68 = (Var_69 | Var_73);
        Var_65 = (Var_68 | R_10);
{
#define MR_PROC_LABEL mercury_drive__vdp_data_3_p_0

	MR_Integer I;
	MR_Integer V;
	MR_Word IO0;
	MR_Word IO;

	I = Var_64 ;
	V = Var_65 ;
	IO0 = (MR_Word)(MR_Integer) 0 ;
		{
md_cells[(unsigned) I] = (unsigned) V; IO = IO0;

		;}
#undef MR_PROC_LABEL
}
      }
      else
      {
        succeeded = (Code_8 == (MR_Integer) 5);
        if (succeeded)
        {
          MR_Integer Var_75;
          MR_Integer Var_76;
          MR_Integer Var_78 = (MR_Integer) 131648;
          MR_Integer Var_79;
          MR_Integer Var_80;
          MR_Integer Var_81 = (MR_Integer) 1;
          MR_Integer Var_82;
          MR_Integer Var_83;

          Var_80 = (A_6 >> Var_81);
          Var_82 = (MR_Integer) 63;
          Var_79 = (Var_80 & Var_82);
          Var_75 = (MR_Integer) ((MR_Unsigned) Var_78 + (MR_Unsigned) Var_79);
          Var_83 = (MR_Integer) 2047;
          Var_76 = (V_4 & Var_83);
{
#define MR_PROC_LABEL mercury_drive__vdp_data_3_p_0

	MR_Integer I;
	MR_Integer V;
	MR_Word IO0;
	MR_Word IO;

	I = Var_75 ;
	V = Var_76 ;
	IO0 = (MR_Word)(MR_Integer) 0 ;
		{
md_cells[(unsigned) I] = (unsigned) V; IO = IO0;

		;}
#undef MR_PROC_LABEL
}
        }
      }
    }
    mercury_drive__vdp_advance_3_p_0(A_6);
  }
}

static void MR_CALL 
mercury_drive__src_6_p_0(
  MR_Integer Cpu_7,
  MR_Integer E_8,
  MR_Integer S_9,
  MR_Integer * V_10)
{
  {
    MR_bool succeeded;
    MR_Integer Var_15 = (MR_Integer) 16777216;

    succeeded = (E_8 >= Var_15);
    if (succeeded)
    {
      MR_Integer T_12;
      MR_Integer Var_16;
      MR_Integer Var_18;
      MR_Integer Var_19;
      MR_Integer Var_20;
      MR_Integer Var_21;

      succeeded = (Cpu_7 == (MR_Integer) 0);
      if (succeeded)
        Var_19 = (MR_Integer) 0;
      else
        Var_19 = (MR_Integer) 299008;
      Var_18 = (MR_Integer) ((MR_Unsigned) Var_19 + (MR_Unsigned) E_8);
      Var_20 = (MR_Integer) 16777216;
      Var_16 = (MR_Integer) ((MR_Unsigned) Var_18 - (MR_Unsigned) Var_20);
{
#define MR_PROC_LABEL mercury_drive__src_6_p_0

	MR_Integer I;
	MR_Integer V;
	MR_Word IO0;
	MR_Word IO;

	I = Var_16 ;
	IO0 = (MR_Word)(MR_Integer) 0 ;
		{
V = md_cells[(unsigned) I]; IO = IO0;

		;}
#undef MR_PROC_LABEL
	 T_12  = V;
}
      Var_21 = mercury_drive__mask_1_f_0(S_9);
      *V_10 = (T_12 & Var_21);
    }
    else
    {
      succeeded = (Cpu_7 == (MR_Integer) 0);
      if (succeeded)
        mercury_drive__bus_read_5_p_0(E_8, S_9, V_10);
      else
        mercury_drive__sub_read_5_p_0(E_8, S_9, V_10);
    }
  }
}

static void MR_CALL 
mercury_drive__ea_7_p_0(
  MR_Integer Cpu_8,
  MR_Integer M_9,
  MR_Integer R_10,
  MR_Integer S_11,
  MR_Integer * E_12)
{
  {
    MR_bool succeeded = (Cpu_8 == (MR_Integer) 0);
    MR_Integer Base_14;
    MR_Integer Var_21;

    if (succeeded)
      Base_14 = (MR_Integer) 0;
    else
      Base_14 = (MR_Integer) 299008;
    Var_21 = (MR_Integer) 2;
    succeeded = (M_9 < Var_21);
    if (succeeded)
    {
      MR_Integer Var_22;
      MR_Integer Var_23 = (MR_Integer) 16777216;
      MR_Integer Var_24;
      MR_Integer Var_25 = (MR_Integer) 3;

      Var_24 = (M_9 << Var_25);
      Var_22 = (MR_Integer) ((MR_Unsigned) Var_23 + (MR_Unsigned) Var_24);
      *E_12 = (MR_Integer) ((MR_Unsigned) Var_22 + (MR_Unsigned) R_10);
    }
    else
    {
      MR_Integer Var_26 = (MR_Integer) 7;

      succeeded = (M_9 < Var_26);
      if (succeeded)
      {
        MR_Integer B_15;
        MR_Integer Step_16;
        MR_Integer Var_27;
        MR_Integer Var_29;
        MR_Integer Var_30 = (MR_Integer) 8;

        Var_29 = (MR_Integer) ((MR_Unsigned) Base_14 + (MR_Unsigned) Var_30);
        Var_27 = (MR_Integer) ((MR_Unsigned) Var_29 + (MR_Unsigned) R_10);
{
#define MR_PROC_LABEL mercury_drive__ea_7_p_0

	MR_Integer I;
	MR_Integer V;
	MR_Word IO0;
	MR_Word IO;

	I = Var_27 ;
	IO0 = (MR_Word)(MR_Integer) 0 ;
		{
V = md_cells[(unsigned) I]; IO = IO0;

		;}
#undef MR_PROC_LABEL
	 B_15  = V;
}
        succeeded = (R_10 == (MR_Integer) 7);
        if (succeeded)
          succeeded = (S_11 == (MR_Integer) 1);
        if (succeeded)
          Step_16 = (MR_Integer) 2;
        else
          Step_16 = S_11;
        succeeded = (M_9 == (MR_Integer) 2);
        if (succeeded)
        {
          MR_Integer Var_31 = (MR_Integer) 16777215;

          *E_12 = (B_15 & Var_31);
        }
        else
        {
          succeeded = (M_9 == (MR_Integer) 3);
          if (succeeded)
          {
            MR_Integer Var_32 = (MR_Integer) 16777215;
            MR_Integer Var_33;
            MR_Integer Var_34;
            MR_Integer Var_36;
            MR_Integer Var_37;

            *E_12 = (B_15 & Var_32);
            Var_37 = (MR_Integer) 8;
            Var_36 = (MR_Integer) ((MR_Unsigned) Base_14 + (MR_Unsigned) Var_37);
            Var_33 = (MR_Integer) ((MR_Unsigned) Var_36 + (MR_Unsigned) R_10);
            Var_34 = (MR_Integer) ((MR_Unsigned) B_15 + (MR_Unsigned) Step_16);
{
#define MR_PROC_LABEL mercury_drive__ea_7_p_0

	MR_Integer I;
	MR_Integer V;
	MR_Word IO0;
	MR_Word IO;

	I = Var_33 ;
	V = Var_34 ;
	IO0 = (MR_Word)(MR_Integer) 0 ;
		{
md_cells[(unsigned) I] = (unsigned) V; IO = IO0;

		;}
#undef MR_PROC_LABEL
}
          }
          else
          {
            succeeded = (M_9 == (MR_Integer) 4);
            if (succeeded)
            {
              MR_Integer Var_38 = (MR_Integer) ((MR_Unsigned) B_15 - (MR_Unsigned) Step_16);
              MR_Integer Var_39 = (MR_Integer) 16777215;
              MR_Integer Var_40;
              MR_Integer Var_41;
              MR_Integer Var_43;
              MR_Integer Var_44;

              *E_12 = (Var_38 & Var_39);
              Var_44 = (MR_Integer) 8;
              Var_43 = (MR_Integer) ((MR_Unsigned) Base_14 + (MR_Unsigned) Var_44);
              Var_40 = (MR_Integer) ((MR_Unsigned) Var_43 + (MR_Unsigned) R_10);
              Var_41 = (MR_Integer) ((MR_Unsigned) B_15 - (MR_Unsigned) Step_16);
{
#define MR_PROC_LABEL mercury_drive__ea_7_p_0

	MR_Integer I;
	MR_Integer V;
	MR_Word IO0;
	MR_Word IO;

	I = Var_40 ;
	V = Var_41 ;
	IO0 = (MR_Word)(MR_Integer) 0 ;
		{
md_cells[(unsigned) I] = (unsigned) V; IO = IO0;

		;}
#undef MR_PROC_LABEL
}
            }
            else
            {
              succeeded = (M_9 == (MR_Integer) 5);
              if (succeeded)
              {
                MR_Integer D_17;
                MR_Integer Var_46;
                MR_Integer Var_47;
                MR_Integer Var_48;
                MR_Integer Var_49;

                mercury_drive__fetch_4_p_0(Cpu_8, &D_17);
                Var_48 = (MR_Integer) 2;
                Var_47 = mercury_drive__signed_2_f_0(D_17, Var_48);
                Var_46 = (MR_Integer) ((MR_Unsigned) B_15 + (MR_Unsigned) Var_47);
                Var_49 = (MR_Integer) 16777215;
                *E_12 = (Var_46 & Var_49);
              }
              else
                mercury_drive__index_addr_5_p_0(Cpu_8, B_15, E_12);
            }
          }
        }
      }
      else
      {
        succeeded = (R_10 == (MR_Integer) 0);
        if (succeeded)
        {
          MR_Integer Var_52;
          MR_Integer Var_53;
          MR_Integer Var_54;
          MR_Integer D_76;

          mercury_drive__fetch_4_p_0(Cpu_8, &D_76);
          Var_53 = (MR_Integer) 2;
          Var_52 = mercury_drive__signed_2_f_0(D_76, Var_53);
          Var_54 = (MR_Integer) 16777215;
          *E_12 = (Var_52 & Var_54);
        }
        else
        {
          succeeded = (R_10 == (MR_Integer) 1);
          if (succeeded)
          {
            MR_Integer Var_56;
            MR_Integer D_77;

            mercury_drive__fetchlong_4_p_0(Cpu_8, &D_77);
            Var_56 = (MR_Integer) 16777215;
            *E_12 = (D_77 & Var_56);
          }
          else
          {
            succeeded = (R_10 == (MR_Integer) 2);
            if (succeeded)
            {
              MR_Integer P_18;
              MR_Integer Var_57;
              MR_Integer Var_59 = (MR_Integer) 16;
              MR_Integer Var_61;
              MR_Integer Var_62;
              MR_Integer Var_63;
              MR_Integer Var_64;
              MR_Integer D_78;

              Var_57 = (MR_Integer) ((MR_Unsigned) Base_14 + (MR_Unsigned) Var_59);
{
#define MR_PROC_LABEL mercury_drive__ea_7_p_0

	MR_Integer I;
	MR_Integer V;
	MR_Word IO0;
	MR_Word IO;

	I = Var_57 ;
	IO0 = (MR_Word)(MR_Integer) 0 ;
		{
V = md_cells[(unsigned) I]; IO = IO0;

		;}
#undef MR_PROC_LABEL
	 P_18  = V;
}
              mercury_drive__fetch_4_p_0(Cpu_8, &D_78);
              Var_63 = (MR_Integer) 2;
              Var_62 = mercury_drive__signed_2_f_0(D_78, Var_63);
              Var_61 = (MR_Integer) ((MR_Unsigned) P_18 + (MR_Unsigned) Var_62);
              Var_64 = (MR_Integer) 16777215;
              *E_12 = (Var_61 & Var_64);
            }
            else
            {
              succeeded = (R_10 == (MR_Integer) 3);
              if (succeeded)
              {
                MR_Integer Var_65;
                MR_Integer Var_67 = (MR_Integer) 16;
                MR_Integer P_79;

                Var_65 = (MR_Integer) ((MR_Unsigned) Base_14 + (MR_Unsigned) Var_67);
{
#define MR_PROC_LABEL mercury_drive__ea_7_p_0

	MR_Integer I;
	MR_Integer V;
	MR_Word IO0;
	MR_Word IO;

	I = Var_65 ;
	IO0 = (MR_Word)(MR_Integer) 0 ;
		{
V = md_cells[(unsigned) I]; IO = IO0;

		;}
#undef MR_PROC_LABEL
	 P_79  = V;
}
                mercury_drive__index_addr_5_p_0(Cpu_8, P_79, E_12);
              }
              else
              {
                MR_Integer Var_71;
                MR_Integer Var_73;
                MR_Integer Var_74;
                MR_Integer Var_75;
                MR_Integer D_80;

                succeeded = (S_11 == (MR_Integer) 4);
                if (succeeded)
                  mercury_drive__fetchlong_4_p_0(Cpu_8, &D_80);
                else
                  mercury_drive__fetch_4_p_0(Cpu_8, &D_80);
                Var_73 = (MR_Integer) 49;
                Var_71 = (MR_Integer) ((MR_Unsigned) Base_14 + (MR_Unsigned) Var_73);
{
#define MR_PROC_LABEL mercury_drive__ea_7_p_0

	MR_Integer I;
	MR_Integer V;
	MR_Word IO0;
	MR_Word IO;

	I = Var_71 ;
	V = D_80 ;
	IO0 = (MR_Word)(MR_Integer) 0 ;
		{
md_cells[(unsigned) I] = (unsigned) V; IO = IO0;

		;}
#undef MR_PROC_LABEL
}
                Var_74 = (MR_Integer) 16777216;
                Var_75 = (MR_Integer) 49;
                *E_12 = (MR_Integer) ((MR_Unsigned) Var_74 + (MR_Unsigned) Var_75);
              }
            }
          }
        }
      }
    }
  }
}

static void MR_CALL 
mercury_drive__index_addr_5_p_0(
  MR_Integer Cpu_6,
  MR_Integer BaseAddr_7,
  MR_Integer * A_8)
{
  {
    MR_bool succeeded = (Cpu_6 == (MR_Integer) 0);
    MR_Integer Base_10;
    MR_Integer E_11;
    MR_Integer X_12;
    MR_Integer I_13;
    MR_Integer Var_17;
    MR_Integer Var_19;
    MR_Integer Var_20;
    MR_Integer Var_21;
    MR_Integer Var_22;
    MR_Integer Var_27;
    MR_Integer Var_28;
    MR_Integer Var_29;
    MR_Integer Var_30;
    MR_Integer Var_31;
    MR_Integer Var_23;
    MR_Integer Var_24;

    if (succeeded)
      Base_10 = (MR_Integer) 0;
    else
      Base_10 = (MR_Integer) 299008;
    mercury_drive__fetch_4_p_0(Cpu_6, &E_11);
    Var_21 = (MR_Integer) 12;
    Var_20 = (E_11 >> Var_21);
    Var_22 = (MR_Integer) 15;
    Var_19 = (Var_20 & Var_22);
    Var_17 = (MR_Integer) ((MR_Unsigned) Base_10 + (MR_Unsigned) Var_19);
{
#define MR_PROC_LABEL mercury_drive__index_addr_5_p_0

	MR_Integer I;
	MR_Integer V;
	MR_Word IO0;
	MR_Word IO;

	I = Var_17 ;
	IO0 = (MR_Word)(MR_Integer) 0 ;
		{
V = md_cells[(unsigned) I]; IO = IO0;

		;}
#undef MR_PROC_LABEL
	 X_12  = V;
}
    Var_24 = (MR_Integer) 2048;
    Var_23 = (E_11 & Var_24);
    succeeded = (Var_23 == (MR_Integer) 0);
    if (succeeded)
    {
      MR_Integer Var_25 = (MR_Integer) 2;

      I_13 = mercury_drive__signed_2_f_0(X_12, Var_25);
    }
    else
    {
      MR_Integer Var_26 = (MR_Integer) 4;

      I_13 = mercury_drive__signed_2_f_0(X_12, Var_26);
    }
    Var_28 = (MR_Integer) ((MR_Unsigned) BaseAddr_7 + (MR_Unsigned) I_13);
    Var_30 = (MR_Integer) 1;
    Var_29 = mercury_drive__signed_2_f_0(E_11, Var_30);
    Var_27 = (MR_Integer) ((MR_Unsigned) Var_28 + (MR_Unsigned) Var_29);
    Var_31 = (MR_Integer) 16777215;
    *A_8 = (Var_27 & Var_31);
  }
}

static void MR_CALL 
mercury_drive__fetchlong_4_p_0(
  MR_Integer Cpu_5,
  MR_Integer * V_6)
{
  {
    MR_Integer H_8;
    MR_Integer L_9;
    MR_Integer Var_14;
    MR_Integer Var_15;

    mercury_drive__fetch_4_p_0(Cpu_5, &H_8);
    mercury_drive__fetch_4_p_0(Cpu_5, &L_9);
    Var_15 = (MR_Integer) 16;
    Var_14 = (H_8 << Var_15);
    *V_6 = (Var_14 | L_9);
  }
}

static MR_Integer MR_CALL 
mercury_drive__siz_1_f_0(
  MR_Integer N_3)
{
  {
    MR_bool succeeded = (N_3 == (MR_Integer) 0);
    MR_Integer HeadVar__2_2;

    if (succeeded)
      HeadVar__2_2 = (MR_Integer) 1;
    else
    {
      succeeded = (N_3 == (MR_Integer) 1);
      if (succeeded)
        HeadVar__2_2 = (MR_Integer) 2;
      else
        HeadVar__2_2 = (MR_Integer) 4;
    }
    return HeadVar__2_2;
  }
}

static MR_Integer MR_CALL 
mercury_drive__signed_2_f_0(
  MR_Integer V_4,
  MR_Integer S_5)
{
  {
    MR_Integer HeadVar__3_3;
    MR_Integer Var_6;
    MR_Integer Var_7;
    MR_Integer Var_8;
    MR_Integer Var_9;
    MR_Integer Var_10;

    Var_8 = mercury_drive__mask_1_f_0(S_5);
    Var_7 = (V_4 & Var_8);
    Var_9 = mercury_drive__signbit_1_f_0(S_5);
    Var_6 = (Var_7 ^ Var_9);
    Var_10 = mercury_drive__signbit_1_f_0(S_5);
    HeadVar__3_3 = (MR_Integer) ((MR_Unsigned) Var_6 - (MR_Unsigned) Var_10);
    return HeadVar__3_3;
  }
}

static MR_Integer MR_CALL 
mercury_drive__signbit_1_f_0(
  MR_Integer S_3)
{
  {
    MR_bool succeeded = (S_3 == (MR_Integer) 1);
    MR_Integer HeadVar__2_2;

    if (succeeded)
      HeadVar__2_2 = (MR_Integer) 128;
    else
    {
      succeeded = (S_3 == (MR_Integer) 2);
      if (succeeded)
        HeadVar__2_2 = (MR_Integer) 32768;
      else
        HeadVar__2_2 = (MR_Integer) 2147483648;
    }
    return HeadVar__2_2;
  }
}

static MR_Integer MR_CALL 
mercury_drive__mask_1_f_0(
  MR_Integer S_3)
{
  {
    MR_bool succeeded = (S_3 == (MR_Integer) 1);
    MR_Integer HeadVar__2_2;

    if (succeeded)
      HeadVar__2_2 = (MR_Integer) 255;
    else
    {
      succeeded = (S_3 == (MR_Integer) 2);
      if (succeeded)
        HeadVar__2_2 = (MR_Integer) 65535;
      else
        HeadVar__2_2 = (MR_Integer) 4294967295;
    }
    return HeadVar__2_2;
  }
}

static MR_Integer MR_CALL 
mercury_drive__cpu_base_1_f_0(
  MR_Integer Cpu_3)
{
  {
    MR_bool succeeded = (Cpu_3 == (MR_Integer) 0);
    MR_Integer HeadVar__2_2;

    if (succeeded)
      HeadVar__2_2 = (MR_Integer) 0;
    else
      HeadVar__2_2 = (MR_Integer) 299008;
    return HeadVar__2_2;
  }
}

static void MR_CALL 
mercury_drive__fetch_4_p_0(
  MR_Integer Cpu_5,
  MR_Integer * V_6)
{
  {
    MR_bool succeeded = (Cpu_5 == (MR_Integer) 0);
    MR_Integer Base_8;
    MR_Integer P_9;
    MR_Integer Var_12;
    MR_Integer Var_14;
    MR_Integer Var_15;
    MR_Integer Var_17;
    MR_Integer Var_18;
    MR_Integer Var_20;
    MR_Integer Var_21;
    MR_Integer Var_22;
    MR_Integer Var_23;

    if (succeeded)
      Base_8 = (MR_Integer) 0;
    else
      Base_8 = (MR_Integer) 299008;
    Var_14 = (MR_Integer) 16;
    Var_12 = (MR_Integer) ((MR_Unsigned) Base_8 + (MR_Unsigned) Var_14);
{
#define MR_PROC_LABEL mercury_drive__fetch_4_p_0

	MR_Integer I;
	MR_Integer V;
	MR_Word IO0;
	MR_Word IO;

	I = Var_12 ;
	IO0 = (MR_Word)(MR_Integer) 0 ;
		{
V = md_cells[(unsigned) I]; IO = IO0;

		;}
#undef MR_PROC_LABEL
	 P_9  = V;
}
    Var_15 = (MR_Integer) 2;
    succeeded = (Cpu_5 == (MR_Integer) 0);
    if (succeeded)
      mercury_drive__bus_read_5_p_0(P_9, Var_15, V_6);
    else
      mercury_drive__sub_read_5_p_0(P_9, Var_15, V_6);
    Var_20 = (MR_Integer) 16;
    Var_17 = (MR_Integer) ((MR_Unsigned) Base_8 + (MR_Unsigned) Var_20);
    Var_22 = (MR_Integer) 2;
    Var_21 = (MR_Integer) ((MR_Unsigned) P_9 + (MR_Unsigned) Var_22);
    Var_23 = (MR_Integer) 16777215;
    Var_18 = (Var_21 & Var_23);
{
#define MR_PROC_LABEL mercury_drive__fetch_4_p_0

	MR_Integer I;
	MR_Integer V;
	MR_Word IO0;
	MR_Word IO;

	I = Var_17 ;
	V = Var_18 ;
	IO0 = (MR_Word)(MR_Integer) 0 ;
		{
md_cells[(unsigned) I] = (unsigned) V; IO = IO0;

		;}
#undef MR_PROC_LABEL
}
  }
}

static void MR_CALL 
mercury_drive__sub_read_5_p_0(
  MR_Integer A0_6,
  MR_Integer S_7,
  MR_Integer * V_8)
{
  {
    MR_bool succeeded;
    MR_Integer A_10;
    MR_Integer Var_21 = (MR_Integer) 16777215;

    A_10 = (A0_6 & Var_21);
    succeeded = (S_7 == (MR_Integer) 4);
    if (succeeded)
    {
      MR_Integer H_11;
      MR_Integer L_12;
      MR_Integer Var_22 = (MR_Integer) 2;
      MR_Integer Var_24;
      MR_Integer Var_25;
      MR_Integer Var_27;
      MR_Integer Var_28;
      MR_Integer Var_29;

      mercury_drive__sub_read_5_p_0(A_10, Var_22, &H_11);
      Var_27 = (MR_Integer) 2;
      Var_24 = (MR_Integer) ((MR_Unsigned) A_10 + (MR_Unsigned) Var_27);
      Var_25 = (MR_Integer) 2;
      mercury_drive__sub_read_5_p_0(Var_24, Var_25, &L_12);
      Var_29 = (MR_Integer) 16;
      Var_28 = (H_11 << Var_29);
      *V_8 = (Var_28 | L_12);
    }
    else
    {
      MR_Integer Var_30 = (MR_Integer) 524288;

      succeeded = (A_10 < Var_30);
      if (succeeded)
      {
        MR_Integer B_13;
        MR_Integer Var_31;
        MR_Integer Var_33 = (MR_Integer) 303104;

        Var_31 = (MR_Integer) ((MR_Unsigned) Var_33 + (MR_Unsigned) A_10);
{
#define MR_PROC_LABEL mercury_drive__sub_read_5_p_0

	MR_Integer I;
	MR_Integer V;
	MR_Word IO0;
	MR_Word IO;

	I = Var_31 ;
	IO0 = (MR_Word)(MR_Integer) 0 ;
		{
V = md_cells[(unsigned) I]; IO = IO0;

		;}
#undef MR_PROC_LABEL
	 B_13  = V;
}
        succeeded = (S_7 == (MR_Integer) 1);
        if (succeeded)
          *V_8 = B_13;
        else
        {
          MR_Integer C_14;
          MR_Integer Var_34;
          MR_Integer Var_36 = (MR_Integer) 303104;
          MR_Integer Var_37;
          MR_Integer Var_38;
          MR_Integer Var_39 = (MR_Integer) 1;
          MR_Integer Var_40;
          MR_Integer Var_41;
          MR_Integer Var_42;

          Var_38 = (MR_Integer) ((MR_Unsigned) A_10 + (MR_Unsigned) Var_39);
          Var_40 = (MR_Integer) 524287;
          Var_37 = (Var_38 & Var_40);
          Var_34 = (MR_Integer) ((MR_Unsigned) Var_36 + (MR_Unsigned) Var_37);
{
#define MR_PROC_LABEL mercury_drive__sub_read_5_p_0

	MR_Integer I;
	MR_Integer V;
	MR_Word IO0;
	MR_Word IO;

	I = Var_34 ;
	IO0 = (MR_Word)(MR_Integer) 0 ;
		{
V = md_cells[(unsigned) I]; IO = IO0;

		;}
#undef MR_PROC_LABEL
	 C_14  = V;
}
          Var_42 = (MR_Integer) 8;
          Var_41 = (B_13 << Var_42);
          *V_8 = (Var_41 | C_14);
        }
      }
      else
      {
        MR_Integer Var_43 = (MR_Integer) 524288;
        MR_Integer Var_44;

        succeeded = (A_10 >= Var_43);
        if (succeeded)
        {
          Var_44 = (MR_Integer) 917504;
          succeeded = (A_10 < Var_44);
        }
        if (succeeded)
        {
          MR_Integer Mem_15;
          MR_Integer Mode_16;
          MR_Integer Ret_17;
          MR_Integer Off_18;
          MR_Integer Var_45;
          MR_Integer Var_47 = (MR_Integer) 299008;
          MR_Integer Var_48 = (MR_Integer) 61;
          MR_Integer Var_49;
          MR_Integer Var_50;
          MR_Integer Var_51;
          MR_Integer Var_52;
          MR_Integer Var_61;
          MR_Integer Var_63;
          MR_Integer B_81;
          MR_Integer Var_53;

          Var_45 = (MR_Integer) ((MR_Unsigned) Var_47 + (MR_Unsigned) Var_48);
{
#define MR_PROC_LABEL mercury_drive__sub_read_5_p_0

	MR_Integer I;
	MR_Integer V;
	MR_Word IO0;
	MR_Word IO;

	I = Var_45 ;
	IO0 = (MR_Word)(MR_Integer) 0 ;
		{
V = md_cells[(unsigned) I]; IO = IO0;

		;}
#undef MR_PROC_LABEL
	 Mem_15  = V;
}
          Var_50 = (MR_Integer) 2;
          Var_49 = (Mem_15 >> Var_50);
          Var_51 = (MR_Integer) 1;
          Mode_16 = (Var_49 & Var_51);
          Var_52 = (MR_Integer) 1;
          Ret_17 = (Mem_15 & Var_52);
          succeeded = (Mode_16 == (MR_Integer) 0);
          if (succeeded)
          {
            Var_53 = (MR_Integer) 786432;
            succeeded = (A_10 < Var_53);
          }
          if (succeeded)
          {
            MR_Integer Var_54 = (MR_Integer) 262143;

            Off_18 = (A_10 & Var_54);
          }
          else
          {
            MR_Integer Var_55;
            MR_Integer Var_56;
            MR_Integer Var_57 = (MR_Integer) 17;
            MR_Integer Var_58;
            MR_Integer Var_59;
            MR_Integer Var_60;

            Var_56 = (Ret_17 << Var_57);
            Var_59 = (MR_Integer) 131071;
            Var_58 = (A_10 & Var_59);
            Var_55 = (Var_56 | Var_58);
            Var_60 = (MR_Integer) 262143;
            Off_18 = (Var_55 & Var_60);
          }
          Var_63 = (MR_Integer) 827392;
          Var_61 = (MR_Integer) ((MR_Unsigned) Var_63 + (MR_Unsigned) Off_18);
{
#define MR_PROC_LABEL mercury_drive__sub_read_5_p_0

	MR_Integer I;
	MR_Integer V;
	MR_Word IO0;
	MR_Word IO;

	I = Var_61 ;
	IO0 = (MR_Word)(MR_Integer) 0 ;
		{
V = md_cells[(unsigned) I]; IO = IO0;

		;}
#undef MR_PROC_LABEL
	 B_81  = V;
}
          succeeded = (S_7 == (MR_Integer) 1);
          if (succeeded)
            *V_8 = B_81;
          else
          {
            MR_Integer Var_64;
            MR_Integer Var_66 = (MR_Integer) 827392;
            MR_Integer Var_67;
            MR_Integer Var_68;
            MR_Integer Var_69 = (MR_Integer) 1;
            MR_Integer Var_70;
            MR_Integer Var_71;
            MR_Integer Var_72;
            MR_Integer C_79;

            Var_68 = (MR_Integer) ((MR_Unsigned) Off_18 + (MR_Unsigned) Var_69);
            Var_70 = (MR_Integer) 262143;
            Var_67 = (Var_68 & Var_70);
            Var_64 = (MR_Integer) ((MR_Unsigned) Var_66 + (MR_Unsigned) Var_67);
{
#define MR_PROC_LABEL mercury_drive__sub_read_5_p_0

	MR_Integer I;
	MR_Integer V;
	MR_Word IO0;
	MR_Word IO;

	I = Var_64 ;
	IO0 = (MR_Word)(MR_Integer) 0 ;
		{
V = md_cells[(unsigned) I]; IO = IO0;

		;}
#undef MR_PROC_LABEL
	 C_79  = V;
}
            Var_72 = (MR_Integer) 8;
            Var_71 = (B_81 << Var_72);
            *V_8 = (Var_71 | C_79);
          }
        }
        else
        {
          MR_Integer Var_73 = (MR_Integer) 16711680;
          MR_Integer Var_74;

          succeeded = (A_10 >= Var_73);
          if (succeeded)
          {
            Var_74 = (MR_Integer) 16728064;
            succeeded = (A_10 < Var_74);
          }
          if (succeeded)
            mercury_drive__rf_read_5_p_0(A_10, S_7, V_8);
          else
          {
            MR_Integer Var_76 = (MR_Integer) 16744448;
            MR_Integer Var_77;

            succeeded = (A_10 >= Var_76);
            if (succeeded)
            {
              Var_77 = (MR_Integer) 16744576;
              succeeded = (A_10 < Var_77);
            }
            if (succeeded)
              mercury_drive__cd_ga_sub_read_5_p_0(A_10, S_7, V_8);
            else
              *V_8 = (MR_Integer) 65535;
          }
        }
      }
    }
  }
}

static void MR_CALL 
mercury_drive__rf_read_5_p_0(
  MR_Integer A_6,
  MR_Integer S_7,
  MR_Integer * V_8)
{
  {
    MR_bool succeeded = (S_7 == (MR_Integer) 2);

    if (succeeded)
    {
      MR_Integer Lo_10;
      MR_Integer Var_14;
      MR_Integer Var_15;
      MR_Integer Var_17 = (MR_Integer) 1;
      MR_Integer Var_18;
      MR_Integer Var_19;
      MR_Integer Var_20;

      Var_14 = (MR_Integer) ((MR_Unsigned) A_6 + (MR_Unsigned) Var_17);
      Var_15 = (MR_Integer) 1;
      mercury_drive__rf_read_5_p_0(Var_14, Var_15, &Lo_10);
      Var_18 = (MR_Integer) 65280;
      Var_20 = (MR_Integer) 255;
      Var_19 = (Lo_10 & Var_20);
      *V_8 = (Var_18 | Var_19);
    }
    else
    {
      MR_Integer Var_21;
      MR_Integer Var_22 = (MR_Integer) 1;

      Var_21 = (A_6 & Var_22);
      succeeded = (Var_21 == (MR_Integer) 0);
      if (succeeded)
        *V_8 = (MR_Integer) 255;
      else
      {
        MR_Integer Var_23 = (MR_Integer) 16719872;
        MR_Integer Var_24;

        succeeded = (A_6 >= Var_23);
        if (succeeded)
        {
          Var_24 = (MR_Integer) 16728064;
          succeeded = (A_6 < Var_24);
        }
        if (succeeded)
        {
          MR_Integer Bank_11;
          MR_Integer Var_25;
          MR_Integer Var_27 = (MR_Integer) 299136;
          MR_Integer Var_28 = (MR_Integer) 2;
          MR_Integer Var_29;
          MR_Integer Var_31;
          MR_Integer Var_32;
          MR_Integer Var_33;
          MR_Integer Var_34;
          MR_Integer Var_35;
          MR_Integer Var_36;
          MR_Integer Var_37;
          MR_Integer Var_38;
          MR_Integer Var_39;
          MR_Integer Var_40;

          Var_25 = (MR_Integer) ((MR_Unsigned) Var_27 + (MR_Unsigned) Var_28);
{
#define MR_PROC_LABEL mercury_drive__rf_read_5_p_0

	MR_Integer I;
	MR_Integer V;
	MR_Word IO0;
	MR_Word IO;

	I = Var_25 ;
	IO0 = (MR_Word)(MR_Integer) 0 ;
		{
V = md_cells[(unsigned) I]; IO = IO0;

		;}
#undef MR_PROC_LABEL
	 Bank_11  = V;
}
          Var_31 = (MR_Integer) 1089536;
          Var_35 = (MR_Integer) 15;
          Var_34 = (Bank_11 & Var_35);
          Var_36 = (MR_Integer) 12;
          Var_33 = (Var_34 << Var_36);
          Var_39 = (MR_Integer) 16719872;
          Var_38 = (MR_Integer) ((MR_Unsigned) A_6 - (MR_Unsigned) Var_39);
          Var_40 = (MR_Integer) 1;
          Var_37 = (Var_38 >> Var_40);
          Var_32 = (MR_Integer) ((MR_Unsigned) Var_33 + (MR_Unsigned) Var_37);
          Var_29 = (MR_Integer) ((MR_Unsigned) Var_31 + (MR_Unsigned) Var_32);
{
#define MR_PROC_LABEL mercury_drive__rf_read_5_p_0

	MR_Integer I;
	MR_Integer V;
	MR_Word IO0;
	MR_Word IO;

	I = Var_29 ;
	IO0 = (MR_Word)(MR_Integer) 0 ;
		{
V = md_cells[(unsigned) I]; IO = IO0;

		;}
#undef MR_PROC_LABEL
	 *V_8  = V;
}
        }
        else
        {
          MR_Integer Var_41;
          MR_Integer Var_42 = (MR_Integer) 30;

          Var_41 = (A_6 & Var_42);
          succeeded = (Var_41 == (MR_Integer) 16);
          if (succeeded)
          {
            MR_Integer Var_43;
            MR_Integer Var_45 = (MR_Integer) 299136;
            MR_Integer Var_46 = (MR_Integer) 1;

            Var_43 = (MR_Integer) ((MR_Unsigned) Var_45 + (MR_Unsigned) Var_46);
{
#define MR_PROC_LABEL mercury_drive__rf_read_5_p_0

	MR_Integer I;
	MR_Integer V;
	MR_Word IO0;
	MR_Word IO;

	I = Var_43 ;
	IO0 = (MR_Word)(MR_Integer) 0 ;
		{
V = md_cells[(unsigned) I]; IO = IO0;

		;}
#undef MR_PROC_LABEL
	 *V_8  = V;
}
          }
          else
            *V_8 = (MR_Integer) 0;
        }
      }
    }
  }
}

static void MR_CALL 
mercury_drive__cd_ga_sub_read_5_p_0(
  MR_Integer A_6,
  MR_Integer S_7,
  MR_Integer * V_8)
{
  {
    MR_bool succeeded;
    MR_Integer Off_10;
    MR_Integer W_12;
    MR_Integer Var_15 = (MR_Integer) 126;

    Off_10 = (A_6 & Var_15);
    succeeded = (Off_10 == (MR_Integer) 0);
    if (succeeded)
    {
      MR_Integer R_11;
      MR_Integer Var_16;
      MR_Integer Var_18 = (MR_Integer) 299008;
      MR_Integer Var_19 = (MR_Integer) 60;
      MR_Integer Var_20;
      MR_Integer Var_21;
      MR_Integer Var_22;

      Var_16 = (MR_Integer) ((MR_Unsigned) Var_18 + (MR_Unsigned) Var_19);
{
#define MR_PROC_LABEL mercury_drive__cd_ga_sub_read_5_p_0

	MR_Integer I;
	MR_Integer V;
	MR_Word IO0;
	MR_Word IO;

	I = Var_16 ;
	IO0 = (MR_Word)(MR_Integer) 0 ;
		{
V = md_cells[(unsigned) I]; IO = IO0;

		;}
#undef MR_PROC_LABEL
	 R_11  = V;
}
      Var_21 = (MR_Integer) 2;
      Var_20 = (R_11 & Var_21);
      Var_22 = (MR_Integer) 1;
      W_12 = (Var_20 | Var_22);
    }
    else
    {
      succeeded = (Off_10 == (MR_Integer) 2);
      if (succeeded)
      {
        MR_Integer Var_23;
        MR_Integer Var_25 = (MR_Integer) 299008;
        MR_Integer Var_26 = (MR_Integer) 61;

        Var_23 = (MR_Integer) ((MR_Unsigned) Var_25 + (MR_Unsigned) Var_26);
{
#define MR_PROC_LABEL mercury_drive__cd_ga_sub_read_5_p_0

	MR_Integer I;
	MR_Integer V;
	MR_Word IO0;
	MR_Word IO;

	I = Var_23 ;
	IO0 = (MR_Word)(MR_Integer) 0 ;
		{
V = md_cells[(unsigned) I]; IO = IO0;

		;}
#undef MR_PROC_LABEL
	 W_12  = V;
}
      }
      else
      {
        succeeded = (Off_10 == (MR_Integer) 12);
        if (succeeded)
        {
          MR_Integer Var_27;
          MR_Integer Var_29 = (MR_Integer) 299008;
          MR_Integer Var_30 = (MR_Integer) 83;

          Var_27 = (MR_Integer) ((MR_Unsigned) Var_29 + (MR_Unsigned) Var_30);
{
#define MR_PROC_LABEL mercury_drive__cd_ga_sub_read_5_p_0

	MR_Integer I;
	MR_Integer V;
	MR_Word IO0;
	MR_Word IO;

	I = Var_27 ;
	IO0 = (MR_Word)(MR_Integer) 0 ;
		{
V = md_cells[(unsigned) I]; IO = IO0;

		;}
#undef MR_PROC_LABEL
	 W_12  = V;
}
        }
        else
        {
          succeeded = (Off_10 == (MR_Integer) 14);
          if (succeeded)
          {
            MR_Integer Var_31;
            MR_Integer Var_33 = (MR_Integer) 299008;
            MR_Integer Var_34 = (MR_Integer) 63;

            Var_31 = (MR_Integer) ((MR_Unsigned) Var_33 + (MR_Unsigned) Var_34);
{
#define MR_PROC_LABEL mercury_drive__cd_ga_sub_read_5_p_0

	MR_Integer I;
	MR_Integer V;
	MR_Word IO0;
	MR_Word IO;

	I = Var_31 ;
	IO0 = (MR_Word)(MR_Integer) 0 ;
		{
V = md_cells[(unsigned) I]; IO = IO0;

		;}
#undef MR_PROC_LABEL
	 W_12  = V;
}
          }
          else
          {
            MR_Integer Var_35 = (MR_Integer) 16;
            MR_Integer Var_36;

            succeeded = (Off_10 >= Var_35);
            if (succeeded)
            {
              Var_36 = (MR_Integer) 32;
              succeeded = (Off_10 < Var_36);
            }
            if (succeeded)
            {
              MR_Integer Var_37;
              MR_Integer Var_39;
              MR_Integer Var_40 = (MR_Integer) 299008;
              MR_Integer Var_41 = (MR_Integer) 64;
              MR_Integer Var_42;
              MR_Integer Var_43;
              MR_Integer Var_44;
              MR_Integer Var_45;

              Var_39 = (MR_Integer) ((MR_Unsigned) Var_40 + (MR_Unsigned) Var_41);
              Var_44 = (MR_Integer) 16;
              Var_43 = (MR_Integer) ((MR_Unsigned) Off_10 - (MR_Unsigned) Var_44);
              Var_45 = (MR_Integer) 1;
              Var_42 = (Var_43 >> Var_45);
              Var_37 = (MR_Integer) ((MR_Unsigned) Var_39 + (MR_Unsigned) Var_42);
{
#define MR_PROC_LABEL mercury_drive__cd_ga_sub_read_5_p_0

	MR_Integer I;
	MR_Integer V;
	MR_Word IO0;
	MR_Word IO;

	I = Var_37 ;
	IO0 = (MR_Word)(MR_Integer) 0 ;
		{
V = md_cells[(unsigned) I]; IO = IO0;

		;}
#undef MR_PROC_LABEL
	 W_12  = V;
}
            }
            else
            {
              MR_Integer Var_46 = (MR_Integer) 32;
              MR_Integer Var_47;

              succeeded = (Off_10 >= Var_46);
              if (succeeded)
              {
                Var_47 = (MR_Integer) 48;
                succeeded = (Off_10 < Var_47);
              }
              if (succeeded)
              {
                MR_Integer Var_48;
                MR_Integer Var_50;
                MR_Integer Var_51 = (MR_Integer) 299008;
                MR_Integer Var_52 = (MR_Integer) 72;
                MR_Integer Var_53;
                MR_Integer Var_54;
                MR_Integer Var_55;
                MR_Integer Var_56;

                Var_50 = (MR_Integer) ((MR_Unsigned) Var_51 + (MR_Unsigned) Var_52);
                Var_55 = (MR_Integer) 32;
                Var_54 = (MR_Integer) ((MR_Unsigned) Off_10 - (MR_Unsigned) Var_55);
                Var_56 = (MR_Integer) 1;
                Var_53 = (Var_54 >> Var_56);
                Var_48 = (MR_Integer) ((MR_Unsigned) Var_50 + (MR_Unsigned) Var_53);
{
#define MR_PROC_LABEL mercury_drive__cd_ga_sub_read_5_p_0

	MR_Integer I;
	MR_Integer V;
	MR_Word IO0;
	MR_Word IO;

	I = Var_48 ;
	IO0 = (MR_Word)(MR_Integer) 0 ;
		{
V = md_cells[(unsigned) I]; IO = IO0;

		;}
#undef MR_PROC_LABEL
	 W_12  = V;
}
              }
              else
              {
                succeeded = (Off_10 == (MR_Integer) 48);
                if (succeeded)
                {
                  MR_Integer Var_57;
                  MR_Integer Var_59 = (MR_Integer) 299008;
                  MR_Integer Var_60 = (MR_Integer) 80;

                  Var_57 = (MR_Integer) ((MR_Unsigned) Var_59 + (MR_Unsigned) Var_60);
{
#define MR_PROC_LABEL mercury_drive__cd_ga_sub_read_5_p_0

	MR_Integer I;
	MR_Integer V;
	MR_Word IO0;
	MR_Word IO;

	I = Var_57 ;
	IO0 = (MR_Word)(MR_Integer) 0 ;
		{
V = md_cells[(unsigned) I]; IO = IO0;

		;}
#undef MR_PROC_LABEL
	 W_12  = V;
}
                }
                else
                {
                  succeeded = (Off_10 == (MR_Integer) 50);
                  if (succeeded)
                  {
                    MR_Integer Var_61;
                    MR_Integer Var_63 = (MR_Integer) 299008;
                    MR_Integer Var_64 = (MR_Integer) 82;

                    Var_61 = (MR_Integer) ((MR_Unsigned) Var_63 + (MR_Unsigned) Var_64);
{
#define MR_PROC_LABEL mercury_drive__cd_ga_sub_read_5_p_0

	MR_Integer I;
	MR_Integer V;
	MR_Word IO0;
	MR_Word IO;

	I = Var_61 ;
	IO0 = (MR_Word)(MR_Integer) 0 ;
		{
V = md_cells[(unsigned) I]; IO = IO0;

		;}
#undef MR_PROC_LABEL
	 W_12  = V;
}
                  }
                  else
                  {
                    MR_Integer Var_65 = (MR_Integer) 88;
                    MR_Integer Var_66;

                    succeeded = (Off_10 >= Var_65);
                    if (succeeded)
                    {
                      Var_66 = (MR_Integer) 102;
                      succeeded = (Off_10 <= Var_66);
                    }
                    if (succeeded)
                    {
                      MR_Integer Var_67;
                      MR_Integer Var_69;
                      MR_Integer Var_70 = (MR_Integer) 299008;
                      MR_Integer Var_71 = (MR_Integer) 90;
                      MR_Integer Var_72;
                      MR_Integer Var_73;
                      MR_Integer Var_74;
                      MR_Integer Var_75;

                      Var_69 = (MR_Integer) ((MR_Unsigned) Var_70 + (MR_Unsigned) Var_71);
                      Var_74 = (MR_Integer) 88;
                      Var_73 = (MR_Integer) ((MR_Unsigned) Off_10 - (MR_Unsigned) Var_74);
                      Var_75 = (MR_Integer) 1;
                      Var_72 = (Var_73 >> Var_75);
                      Var_67 = (MR_Integer) ((MR_Unsigned) Var_69 + (MR_Unsigned) Var_72);
{
#define MR_PROC_LABEL mercury_drive__cd_ga_sub_read_5_p_0

	MR_Integer I;
	MR_Integer V;
	MR_Word IO0;
	MR_Word IO;

	I = Var_67 ;
	IO0 = (MR_Word)(MR_Integer) 0 ;
		{
V = md_cells[(unsigned) I]; IO = IO0;

		;}
#undef MR_PROC_LABEL
	 W_12  = V;
}
                    }
                    else
                      W_12 = (MR_Integer) 0;
                  }
                }
              }
            }
          }
        }
      }
    }
    succeeded = (S_7 == (MR_Integer) 1);
    if (succeeded)
    {
      MR_Integer Var_76;
      MR_Integer Var_77 = (MR_Integer) 1;

      Var_76 = (A_6 & Var_77);
      succeeded = (Var_76 == (MR_Integer) 0);
      if (succeeded)
      {
        MR_Integer Var_78 = (MR_Integer) 8;

        *V_8 = (W_12 >> Var_78);
      }
      else
      {
        MR_Integer Var_79 = (MR_Integer) 255;

        *V_8 = (W_12 & Var_79);
      }
    }
    else
      *V_8 = W_12;
  }
}

static void MR_CALL 
mercury_drive__samples_4_p_0(
  MR_Integer I_5,
  MR_Integer End_6)
{
  while (MR_TRUE)
  {
    MR_bool succeeded = (I_5 < End_6);

    // setup for model_det tailcalls optimized into a loop
    ;
    if (succeeded)
    {
      MR_Integer P_8;
      MR_Integer L0_9;
      MR_Integer R0_10;
      MR_Integer Hw_11;
      MR_Integer EL_12;
      MR_Integer ER_13;
      MR_Integer Var_16 = (MR_Integer) 0;
      MR_Integer Var_17 = (MR_Integer) 0;
      MR_Integer Var_19;
      MR_Integer Var_20;
      MR_Integer Var_21;
      MR_Integer Var_23;
      MR_Integer Var_27;
      MR_Integer Var_28;
      MR_Integer Var_30;
      MR_Integer Var_31;
      MR_Integer Var_32;
      MR_Integer Var_33;
      MR_Integer Var_34;
      MR_Integer Var_35;
      MR_Integer Var_36;
      MR_Integer Var_37;
      MR_Integer Var_38;
      MR_Integer Var_39;
      MR_Integer Var_41;
      MR_Integer Var_42;
      MR_Integer Var_43;
      MR_Integer Var_44;
      MR_Integer Var_45;
      MR_Integer Var_46;
      MR_Integer Var_47;
      MR_Integer Var_48;
      MR_Integer Var_49;
      MR_Integer Var_50;
      MR_Integer Var_51;
      MR_Integer Var_53;
      MR_Integer next_value_of_I_5;

      mercury_drive__psg_sample_5_p_0(Var_16, Var_17, &P_8);
      Var_19 = (MR_Integer) 0;
      Var_20 = (MR_Integer) 0;
      Var_21 = (MR_Integer) 0;
      mercury_drive__fm_channels_7_p_0(Var_19, Var_20, Var_21, &L0_9, &R0_10);
      Var_23 = (MR_Integer) 55;
{
#define MR_PROC_LABEL mercury_drive__samples_4_p_0

	MR_Integer I;
	MR_Integer V;
	MR_Word IO0;
	MR_Word IO;

	I = Var_23 ;
	IO0 = (MR_Word)(MR_Integer) 0 ;
		{
V = md_cells[(unsigned) I]; IO = IO0;

		;}
#undef MR_PROC_LABEL
	 Hw_11  = V;
}
      succeeded = (Hw_11 == (MR_Integer) 1);
      if (succeeded)
      {
        MR_Integer Ctl_59;
        MR_Integer Var_63;
        MR_Integer Var_65 = (MR_Integer) 299136;
        MR_Integer Var_66 = (MR_Integer) 0;
        MR_Integer Var_67;
        MR_Integer Var_68;

        Var_63 = (MR_Integer) ((MR_Unsigned) Var_65 + (MR_Unsigned) Var_66);
{
#define MR_PROC_LABEL mercury_drive__samples_4_p_0

	MR_Integer I;
	MR_Integer V;
	MR_Word IO0;
	MR_Word IO;

	I = Var_63 ;
	IO0 = (MR_Word)(MR_Integer) 0 ;
		{
V = md_cells[(unsigned) I]; IO = IO0;

		;}
#undef MR_PROC_LABEL
	 Ctl_59  = V;
}
        Var_68 = (MR_Integer) 128;
        Var_67 = (Ctl_59 & Var_68);
        succeeded = (Var_67 == (MR_Integer) 0);
        if (succeeded)
        {
          EL_12 = (MR_Integer) 0;
          ER_13 = (MR_Integer) 0;
        }
        else
        {
          MR_Integer Mask_60;
          MR_Integer L0_61;
          MR_Integer R0_62;
          MR_Integer Var_69;
          MR_Integer Var_71 = (MR_Integer) 299136;
          MR_Integer Var_72 = (MR_Integer) 1;
          MR_Integer Var_73;
          MR_Integer Var_74;
          MR_Integer Var_75;
          MR_Integer Var_77;
          MR_Integer Var_78;

          Var_69 = (MR_Integer) ((MR_Unsigned) Var_71 + (MR_Unsigned) Var_72);
{
#define MR_PROC_LABEL mercury_drive__samples_4_p_0

	MR_Integer I;
	MR_Integer V;
	MR_Word IO0;
	MR_Word IO;

	I = Var_69 ;
	IO0 = (MR_Word)(MR_Integer) 0 ;
		{
V = md_cells[(unsigned) I]; IO = IO0;

		;}
#undef MR_PROC_LABEL
	 Mask_60  = V;
}
          Var_73 = (MR_Integer) 0;
          Var_74 = (MR_Integer) 0;
          Var_75 = (MR_Integer) 0;
          mercury_drive__rf_mix_8_p_0(Var_73, Mask_60, Var_74, Var_75, &L0_61, &R0_62);
          Var_77 = (MR_Integer) 4;
          EL_12 = (L0_61 >> Var_77);
          Var_78 = (MR_Integer) 4;
          ER_13 = (R0_62 >> Var_78);
        }
      }
      else
      {
        succeeded = (Hw_11 == (MR_Integer) 2);
        if (succeeded)
          mercury_drive__x32_pwm_sample_5_p_0(I_5, &EL_12, &ER_13);
        else
        {
          EL_12 = (MR_Integer) 0;
          ER_13 = (MR_Integer) 0;
        }
      }
      Var_30 = (MR_Integer) 294912;
      Var_32 = (MR_Integer) 2;
      Var_31 = (MR_Integer) ((MR_Unsigned) Var_32 * (MR_Unsigned) I_5);
      Var_27 = (MR_Integer) ((MR_Unsigned) Var_30 + (MR_Unsigned) Var_31);
      Var_33 = (MR_Integer) -32767;
      Var_35 = (MR_Integer) 32767;
      Var_37 = (MR_Integer) ((MR_Unsigned) P_8 + (MR_Unsigned) L0_9);
      Var_36 = (MR_Integer) ((MR_Unsigned) Var_37 + (MR_Unsigned) EL_12);
      Var_34 = mercury__int__min_2_f_0(Var_35, Var_36);
      Var_28 = mercury__int__max_2_f_0(Var_33, Var_34);
{
#define MR_PROC_LABEL mercury_drive__samples_4_p_0

	MR_Integer I;
	MR_Integer V;
	MR_Word IO0;
	MR_Word IO;

	I = Var_27 ;
	V = Var_28 ;
	IO0 = (MR_Word)(MR_Integer) 0 ;
		{
md_cells[(unsigned) I] = (unsigned) V; IO = IO0;

		;}
#undef MR_PROC_LABEL
}
      Var_42 = (MR_Integer) 294912;
      Var_44 = (MR_Integer) 2;
      Var_43 = (MR_Integer) ((MR_Unsigned) Var_44 * (MR_Unsigned) I_5);
      Var_41 = (MR_Integer) ((MR_Unsigned) Var_42 + (MR_Unsigned) Var_43);
      Var_45 = (MR_Integer) 1;
      Var_38 = (MR_Integer) ((MR_Unsigned) Var_41 + (MR_Unsigned) Var_45);
      Var_46 = (MR_Integer) -32767;
      Var_48 = (MR_Integer) 32767;
      Var_50 = (MR_Integer) ((MR_Unsigned) P_8 + (MR_Unsigned) R0_10);
      Var_49 = (MR_Integer) ((MR_Unsigned) Var_50 + (MR_Unsigned) ER_13);
      Var_47 = mercury__int__min_2_f_0(Var_48, Var_49);
      Var_39 = mercury__int__max_2_f_0(Var_46, Var_47);
{
#define MR_PROC_LABEL mercury_drive__samples_4_p_0

	MR_Integer I;
	MR_Integer V;
	MR_Word IO0;
	MR_Word IO;

	I = Var_38 ;
	V = Var_39 ;
	IO0 = (MR_Word)(MR_Integer) 0 ;
		{
md_cells[(unsigned) I] = (unsigned) V; IO = IO0;

		;}
#undef MR_PROC_LABEL
}
      Var_53 = (MR_Integer) 1;
      Var_51 = (MR_Integer) ((MR_Unsigned) I_5 + (MR_Unsigned) Var_53);
      // direct tailcall eliminated
      ;
      next_value_of_I_5 = Var_51;
      I_5 = next_value_of_I_5;
      continue;
    }
    break;
  }
}

static void MR_CALL 
mercury_drive__x32_pwm_sample_5_p_0(
  MR_Integer SampleIdx_6,
  MR_Integer * L_7,
  MR_Integer * R_8)
{
  {
    MR_bool succeeded;
    MR_Integer Ctl_10;
    MR_Integer Var_22;
    MR_Integer Var_24 = (MR_Integer) 299392;
    MR_Integer Var_25 = (MR_Integer) 32;
    MR_Integer Var_26;
    MR_Integer Var_27;

    Var_22 = (MR_Integer) ((MR_Unsigned) Var_24 + (MR_Unsigned) Var_25);
{
#define MR_PROC_LABEL mercury_drive__x32_pwm_sample_5_p_0

	MR_Integer I;
	MR_Integer V;
	MR_Word IO0;
	MR_Word IO;

	I = Var_22 ;
	IO0 = (MR_Word)(MR_Integer) 0 ;
		{
V = md_cells[(unsigned) I]; IO = IO0;

		;}
#undef MR_PROC_LABEL
	 Ctl_10  = V;
}
    Var_27 = (MR_Integer) 15;
    Var_26 = (Ctl_10 & Var_27);
    succeeded = (Var_26 == (MR_Integer) 0);
    if (succeeded)
    {
      *L_7 = (MR_Integer) 0;
      *R_8 = (MR_Integer) 0;
    }
    else
    {
      MR_Integer Cycle_11;
      MR_Integer C_12;
      MR_Integer Half_13;
      MR_Integer Count_14;
      MR_Integer WL_16;
      MR_Integer WR_17;
      MR_Integer Var_28;
      MR_Integer Var_30 = (MR_Integer) 299392;
      MR_Integer Var_31 = (MR_Integer) 33;
      MR_Integer Var_32;
      MR_Integer Var_33;
      MR_Integer Var_34;
      MR_Integer Var_36;
      MR_Integer Var_37;
      MR_Integer Var_38;
      MR_Integer Var_64;
      MR_Integer Var_65;
      MR_Integer Var_74;
      MR_Integer Var_75;
      MR_Integer Var_76;
      MR_Integer Var_77;

      Var_28 = (MR_Integer) ((MR_Unsigned) Var_30 + (MR_Unsigned) Var_31);
{
#define MR_PROC_LABEL mercury_drive__x32_pwm_sample_5_p_0

	MR_Integer I;
	MR_Integer V;
	MR_Word IO0;
	MR_Word IO;

	I = Var_28 ;
	IO0 = (MR_Word)(MR_Integer) 0 ;
		{
V = md_cells[(unsigned) I]; IO = IO0;

		;}
#undef MR_PROC_LABEL
	 Cycle_11  = V;
}
      Var_32 = (MR_Integer) 4;
      C_12 = mercury__int__max_2_f_0(Var_32, Cycle_11);
      Var_33 = (MR_Integer) 1;
      Half_13 = (C_12 >> Var_33);
      Var_36 = (MR_Integer) 299392;
      Var_37 = (MR_Integer) 36;
      Var_34 = (MR_Integer) ((MR_Unsigned) Var_36 + (MR_Unsigned) Var_37);
{
#define MR_PROC_LABEL mercury_drive__x32_pwm_sample_5_p_0

	MR_Integer I;
	MR_Integer V;
	MR_Word IO0;
	MR_Word IO;

	I = Var_34 ;
	IO0 = (MR_Word)(MR_Integer) 0 ;
		{
V = md_cells[(unsigned) I]; IO = IO0;

		;}
#undef MR_PROC_LABEL
	 Count_14  = V;
}
      Var_38 = (MR_Integer) 0;
      succeeded = (Count_14 > Var_38);
      if (succeeded)
      {
        MR_Integer Pos_15;
        MR_Integer Var_39;
        MR_Integer Var_40 = (MR_Integer) 1;
        MR_Integer Var_41;
        MR_Integer Var_42;
        MR_Integer Var_43;
        MR_Integer Var_44;
        MR_Integer Var_46;
        MR_Integer Var_47;
        MR_Integer Var_48;
        MR_Integer Var_49;
        MR_Integer Var_51;
        MR_Integer Var_52;
        MR_Integer Var_53;
        MR_Integer Var_54;
        MR_Integer Var_55;

        Var_39 = (MR_Integer) ((MR_Unsigned) Count_14 - (MR_Unsigned) Var_40);
        Var_42 = (MR_Integer) ((MR_Unsigned) SampleIdx_6 * (MR_Unsigned) Count_14);
        Var_43 = (MR_Integer) 800;
        Var_41 = (Var_42 / Var_43);
        Pos_15 = mercury__int__min_2_f_0(Var_39, Var_41);
        Var_46 = (MR_Integer) 696320;
        Var_48 = (MR_Integer) 2;
        Var_47 = (MR_Integer) ((MR_Unsigned) Var_48 * (MR_Unsigned) Pos_15);
        Var_44 = (MR_Integer) ((MR_Unsigned) Var_46 + (MR_Unsigned) Var_47);
{
#define MR_PROC_LABEL mercury_drive__x32_pwm_sample_5_p_0

	MR_Integer I;
	MR_Integer V;
	MR_Word IO0;
	MR_Word IO;

	I = Var_44 ;
	IO0 = (MR_Word)(MR_Integer) 0 ;
		{
V = md_cells[(unsigned) I]; IO = IO0;

		;}
#undef MR_PROC_LABEL
	 WL_16  = V;
}
        Var_52 = (MR_Integer) 696320;
        Var_54 = (MR_Integer) 2;
        Var_53 = (MR_Integer) ((MR_Unsigned) Var_54 * (MR_Unsigned) Pos_15);
        Var_51 = (MR_Integer) ((MR_Unsigned) Var_52 + (MR_Unsigned) Var_53);
        Var_55 = (MR_Integer) 1;
        Var_49 = (MR_Integer) ((MR_Unsigned) Var_51 + (MR_Unsigned) Var_55);
{
#define MR_PROC_LABEL mercury_drive__x32_pwm_sample_5_p_0

	MR_Integer I;
	MR_Integer V;
	MR_Word IO0;
	MR_Word IO;

	I = Var_49 ;
	IO0 = (MR_Word)(MR_Integer) 0 ;
		{
V = md_cells[(unsigned) I]; IO = IO0;

		;}
#undef MR_PROC_LABEL
	 WR_17  = V;
}
      }
      else
      {
        MR_Integer Var_56;
        MR_Integer Var_58 = (MR_Integer) 299392;
        MR_Integer Var_59 = (MR_Integer) 34;
        MR_Integer Var_60;
        MR_Integer Var_62;
        MR_Integer Var_63;

        Var_56 = (MR_Integer) ((MR_Unsigned) Var_58 + (MR_Unsigned) Var_59);
{
#define MR_PROC_LABEL mercury_drive__x32_pwm_sample_5_p_0

	MR_Integer I;
	MR_Integer V;
	MR_Word IO0;
	MR_Word IO;

	I = Var_56 ;
	IO0 = (MR_Word)(MR_Integer) 0 ;
		{
V = md_cells[(unsigned) I]; IO = IO0;

		;}
#undef MR_PROC_LABEL
	 WL_16  = V;
}
        Var_62 = (MR_Integer) 299392;
        Var_63 = (MR_Integer) 35;
        Var_60 = (MR_Integer) ((MR_Unsigned) Var_62 + (MR_Unsigned) Var_63);
{
#define MR_PROC_LABEL mercury_drive__x32_pwm_sample_5_p_0

	MR_Integer I;
	MR_Integer V;
	MR_Word IO0;
	MR_Word IO;

	I = Var_60 ;
	IO0 = (MR_Word)(MR_Integer) 0 ;
		{
V = md_cells[(unsigned) I]; IO = IO0;

		;}
#undef MR_PROC_LABEL
	 WR_17  = V;
}
      }
      Var_65 = (MR_Integer) 3;
      Var_64 = (Ctl_10 & Var_65);
      succeeded = (Var_64 == (MR_Integer) 1);
      if (succeeded)
      {
        MR_Integer Var_66;
        MR_Integer Var_67 = (MR_Integer) ((MR_Unsigned) WL_16 - (MR_Unsigned) Half_13);
        MR_Integer Var_68 = (MR_Integer) 16384;

        Var_66 = (MR_Integer) ((MR_Unsigned) Var_67 * (MR_Unsigned) Var_68);
        *L_7 = mercury__int__f_47_47_2_f_0(Var_66, Half_13);
      }
      else
      {
        MR_Integer Var_69;
        MR_Integer Var_70 = (MR_Integer) 3;

        Var_69 = (Ctl_10 & Var_70);
        succeeded = (Var_69 == (MR_Integer) 2);
        if (succeeded)
        {
          MR_Integer Var_71;
          MR_Integer Var_72 = (MR_Integer) ((MR_Unsigned) WR_17 - (MR_Unsigned) Half_13);
          MR_Integer Var_73 = (MR_Integer) 16384;

          Var_71 = (MR_Integer) ((MR_Unsigned) Var_72 * (MR_Unsigned) Var_73);
          *L_7 = mercury__int__f_47_47_2_f_0(Var_71, Half_13);
        }
        else
          *L_7 = (MR_Integer) 0;
      }
      Var_76 = (MR_Integer) 2;
      Var_75 = (Ctl_10 >> Var_76);
      Var_77 = (MR_Integer) 3;
      Var_74 = (Var_75 & Var_77);
      succeeded = (Var_74 == (MR_Integer) 1);
      if (succeeded)
      {
        MR_Integer Var_78;
        MR_Integer Var_79 = (MR_Integer) ((MR_Unsigned) WR_17 - (MR_Unsigned) Half_13);
        MR_Integer Var_80 = (MR_Integer) 16384;

        Var_78 = (MR_Integer) ((MR_Unsigned) Var_79 * (MR_Unsigned) Var_80);
        *R_8 = mercury__int__f_47_47_2_f_0(Var_78, Half_13);
      }
      else
      {
        MR_Integer Var_81;
        MR_Integer Var_82;
        MR_Integer Var_83 = (MR_Integer) 2;
        MR_Integer Var_84;

        Var_82 = (Ctl_10 >> Var_83);
        Var_84 = (MR_Integer) 3;
        Var_81 = (Var_82 & Var_84);
        succeeded = (Var_81 == (MR_Integer) 2);
        if (succeeded)
        {
          MR_Integer Var_85;
          MR_Integer Var_86 = (MR_Integer) ((MR_Unsigned) WL_16 - (MR_Unsigned) Half_13);
          MR_Integer Var_87 = (MR_Integer) 16384;

          Var_85 = (MR_Integer) ((MR_Unsigned) Var_86 * (MR_Unsigned) Var_87);
          *R_8 = mercury__int__f_47_47_2_f_0(Var_85, Half_13);
        }
        else
          *R_8 = (MR_Integer) 0;
      }
    }
  }
}

static void MR_CALL 
mercury_drive__rf_mix_8_p_0(
  MR_Integer Ch_9,
  MR_Integer Mask_10,
  MR_Integer LA_11,
  MR_Integer RA_12,
  MR_Integer * L_13,
  MR_Integer * R_14)
{
  while (MR_TRUE)
  {
    MR_bool succeeded = (Ch_9 == (MR_Integer) 8);

    // setup for model_det tailcalls optimized into a loop
    ;
    if (succeeded)
    {
      *L_13 = LA_11;
      *R_14 = RA_12;
    }
    else
    {
      MR_Integer NL_16;
      MR_Integer NR_17;
      MR_Integer Var_98;
      MR_Integer Var_100;
      MR_Integer Var_35;
      MR_Integer Var_36;
      MR_Integer Var_37 = (MR_Integer) 1;
      MR_Integer next_value_of_Ch_9;
      MR_Integer next_value_of_LA_11;
      MR_Integer next_value_of_RA_12;

      Var_36 = mercury__int__f_60_60_2_f_0(Var_37, Ch_9);
      Var_35 = (Mask_10 & Var_36);
      succeeded = (Var_35 != (MR_Integer) 0);
      if (succeeded)
      {
        NL_16 = LA_11;
        NR_17 = RA_12;
      }
      else
      {
        MR_Integer Base_18;
        MR_Integer Env_19;
        MR_Integer Pan_20;
        MR_Integer Step_21;
        MR_Integer Loop_22;
        MR_Integer Phase0_23;
        MR_Integer Addr_24;
        MR_Integer B0_25;
        MR_Integer Phase1_26;
        MR_Integer B1_27;
        MR_Integer S_28;
        MR_Integer Phase2_29;
        MR_Integer Amp_32;
        MR_Integer Var_38;
        MR_Integer Var_39;
        MR_Integer Var_40;
        MR_Integer Var_41;
        MR_Integer Var_42;
        MR_Integer Var_43;
        MR_Integer Var_45;
        MR_Integer Var_46;
        MR_Integer Var_48;
        MR_Integer Var_49;
        MR_Integer Var_51;
        MR_Integer Var_52;
        MR_Integer Var_54;
        MR_Integer Var_55;
        MR_Integer Var_57;
        MR_Integer Var_58;
        MR_Integer Var_59;
        MR_Integer Var_60;
        MR_Integer Var_61;
        MR_Integer Var_63;
        MR_Integer Var_83;
        MR_Integer Var_85;
        MR_Integer Var_86;
        MR_Integer Var_87;
        MR_Integer Var_88;
        MR_Integer Var_89;
        MR_Integer Var_90;
        MR_Integer Var_91;
        MR_Integer Var_92;
        MR_Integer Var_93;
        MR_Integer Var_94;
        MR_Integer Var_95;
        MR_Integer Var_96;
        MR_Integer Var_97;

        Var_39 = mercury_drive__rf_0_f_0();
        Var_40 = (MR_Integer) 16;
        Var_38 = (MR_Integer) ((MR_Unsigned) Var_39 + (MR_Unsigned) Var_40);
        Var_42 = (MR_Integer) 8;
        Var_41 = (MR_Integer) ((MR_Unsigned) Ch_9 * (MR_Unsigned) Var_42);
        Base_18 = (MR_Integer) ((MR_Unsigned) Var_38 + (MR_Unsigned) Var_41);
        Var_45 = (MR_Integer) 0;
        Var_43 = (MR_Integer) ((MR_Unsigned) Base_18 + (MR_Unsigned) Var_45);
        mercury_drive__rd_4_p_0(Var_43, &Env_19);
        Var_48 = (MR_Integer) 1;
        Var_46 = (MR_Integer) ((MR_Unsigned) Base_18 + (MR_Unsigned) Var_48);
        mercury_drive__rd_4_p_0(Var_46, &Pan_20);
        Var_51 = (MR_Integer) 2;
        Var_49 = (MR_Integer) ((MR_Unsigned) Base_18 + (MR_Unsigned) Var_51);
        mercury_drive__rd_4_p_0(Var_49, &Step_21);
        Var_54 = (MR_Integer) 3;
        Var_52 = (MR_Integer) ((MR_Unsigned) Base_18 + (MR_Unsigned) Var_54);
        mercury_drive__rd_4_p_0(Var_52, &Loop_22);
        Var_57 = (MR_Integer) 5;
        Var_55 = (MR_Integer) ((MR_Unsigned) Base_18 + (MR_Unsigned) Var_57);
        mercury_drive__rd_4_p_0(Var_55, &Phase0_23);
        Var_59 = (MR_Integer) 11;
        Var_58 = (Phase0_23 >> Var_59);
        Var_60 = (MR_Integer) 65535;
        Addr_24 = (Var_58 & Var_60);
        Var_63 = mercury_drive__cd_pcm_0_f_0();
        Var_61 = (MR_Integer) ((MR_Unsigned) Var_63 + (MR_Unsigned) Addr_24);
        mercury_drive__rd_4_p_0(Var_61, &B0_25);
        succeeded = (B0_25 == (MR_Integer) 255);
        if (succeeded)
        {
          MR_Integer Var_64;
          MR_Integer Var_65 = (MR_Integer) 65535;
          MR_Integer Var_66;
          MR_Integer Var_67;
          MR_Integer Var_69;
          MR_Integer Var_70;
          MR_Integer Var_71;
          MR_Integer Var_72;
          MR_Integer Var_73;

          Var_64 = (Loop_22 & Var_65);
          Var_66 = (MR_Integer) 11;
          Phase1_26 = (Var_64 << Var_66);
          Var_69 = mercury_drive__cd_pcm_0_f_0();
          Var_72 = (MR_Integer) 11;
          Var_71 = (Phase1_26 >> Var_72);
          Var_73 = (MR_Integer) 65535;
          Var_70 = (Var_71 & Var_73);
          Var_67 = (MR_Integer) ((MR_Unsigned) Var_69 + (MR_Unsigned) Var_70);
          mercury_drive__rd_4_p_0(Var_67, &B1_27);
        }
        else
        {
          Phase1_26 = Phase0_23;
          B1_27 = B0_25;
        }
        succeeded = (B1_27 == (MR_Integer) 255);
        if (succeeded)
        {
          S_28 = (MR_Integer) 0;
          Phase2_29 = Phase1_26;
        }
        else
        {
          MR_Integer Mag_30;
          MR_Integer Inc48_31;
          MR_Integer Var_74 = (MR_Integer) 127;
          MR_Integer Var_78;
          MR_Integer Var_79;
          MR_Integer Var_80;
          MR_Integer Var_81;
          MR_Integer Var_82;
          MR_Integer Var_75;
          MR_Integer Var_76;

          Mag_30 = (B1_27 & Var_74);
          Var_76 = (MR_Integer) 128;
          Var_75 = (B1_27 & Var_76);
          succeeded = (Var_75 != (MR_Integer) 0);
          if (succeeded)
            S_28 = Mag_30;
          else
          {
            MR_Integer Var_77 = (MR_Integer) 0;

            S_28 = (MR_Integer) ((MR_Unsigned) Var_77 - (MR_Unsigned) Mag_30);
          }
          Var_79 = (MR_Integer) 32552;
          Var_78 = (MR_Integer) ((MR_Unsigned) Step_21 * (MR_Unsigned) Var_79);
          Var_80 = (MR_Integer) 48000;
          Inc48_31 = (Var_78 / Var_80);
          Var_81 = (MR_Integer) ((MR_Unsigned) Phase1_26 + (MR_Unsigned) Inc48_31);
          Var_82 = (MR_Integer) 134217727;
          Phase2_29 = (Var_81 & Var_82);
        }
        Var_85 = (MR_Integer) 5;
        Var_83 = (MR_Integer) ((MR_Unsigned) Base_18 + (MR_Unsigned) Var_85);
        mercury_drive__wr_4_p_0(Var_83, Phase2_29);
        Amp_32 = (MR_Integer) ((MR_Unsigned) S_28 * (MR_Unsigned) Env_19);
        Var_89 = (MR_Integer) 15;
        Var_88 = (Pan_20 & Var_89);
        Var_87 = (MR_Integer) ((MR_Unsigned) Amp_32 * (MR_Unsigned) Var_88);
        Var_90 = (MR_Integer) 5;
        Var_86 = (Var_87 >> Var_90);
        NL_16 = (MR_Integer) ((MR_Unsigned) LA_11 + (MR_Unsigned) Var_86);
        Var_95 = (MR_Integer) 4;
        Var_94 = (Pan_20 >> Var_95);
        Var_96 = (MR_Integer) 15;
        Var_93 = (Var_94 & Var_96);
        Var_92 = (MR_Integer) ((MR_Unsigned) Amp_32 * (MR_Unsigned) Var_93);
        Var_97 = (MR_Integer) 5;
        Var_91 = (Var_92 >> Var_97);
        NR_17 = (MR_Integer) ((MR_Unsigned) RA_12 + (MR_Unsigned) Var_91);
      }
      Var_100 = (MR_Integer) 1;
      Var_98 = (MR_Integer) ((MR_Unsigned) Ch_9 + (MR_Unsigned) Var_100);
      // direct tailcall eliminated
      ;
      next_value_of_Ch_9 = Var_98;
      next_value_of_LA_11 = NL_16;
      next_value_of_RA_12 = NR_17;
      Ch_9 = next_value_of_Ch_9;
      LA_11 = next_value_of_LA_11;
      RA_12 = next_value_of_RA_12;
      continue;
    }
    break;
  }
}

static MR_Integer MR_CALL 
mercury_drive__cd_pcm_0_f_0(void)
{
  {
    MR_Integer HeadVar__1_1 = (MR_Integer) 1089536;

    return HeadVar__1_1;
  }
}

static MR_Integer MR_CALL 
mercury_drive__rf_0_f_0(void)
{
  {
    MR_Integer HeadVar__1_1 = (MR_Integer) 299136;

    return HeadVar__1_1;
  }
}

static void MR_CALL 
mercury_drive__fm_channels_7_p_0(
  MR_Integer Ch_8,
  MR_Integer LA_9,
  MR_Integer RA_10,
  MR_Integer * L_11,
  MR_Integer * R_12)
{
  while (MR_TRUE)
  {
    MR_bool succeeded = (Ch_8 == (MR_Integer) 6);

    // setup for model_det tailcalls optimized into a loop
    ;
    if (succeeded)
    {
      *L_11 = LA_9;
      *R_12 = RA_10;
    }
    else
    {
      MR_Integer Base_14;
      MR_Integer Pan_15;
      MR_Integer V_16;
      MR_Integer Var_36;
      MR_Integer Var_37;
      MR_Integer Var_38 = (MR_Integer) 3;
      MR_Integer Var_39;
      MR_Integer Var_40;
      MR_Integer Var_41;
      MR_Integer Var_42;
      MR_Integer Var_44;
      MR_Integer Var_45;
      MR_Integer Var_46;
      MR_Integer Var_122;
      MR_Integer Var_123;
      MR_Integer Var_124;
      MR_Integer Var_126;
      MR_Integer Var_127;
      MR_Integer Var_130;
      MR_Integer Var_47;
      MR_Integer Var_48;
      MR_Integer Var_128;
      MR_Integer Var_129;
      MR_Integer Var_131;
      MR_Integer Var_132;
      MR_Integer next_value_of_Ch_8;
      MR_Integer next_value_of_LA_9;
      MR_Integer next_value_of_RA_10;

      Var_37 = (Ch_8 / Var_38);
      Var_39 = (MR_Integer) 256;
      Var_36 = (MR_Integer) ((MR_Unsigned) Var_37 * (MR_Unsigned) Var_39);
      Var_41 = (MR_Integer) 3;
      Var_40 = (Ch_8 % Var_41);
      Base_14 = (MR_Integer) ((MR_Unsigned) Var_36 + (MR_Unsigned) Var_40);
      Var_45 = mercury_drive__ym_0_f_0();
      Var_44 = (MR_Integer) ((MR_Unsigned) Var_45 + (MR_Unsigned) Base_14);
      Var_46 = (MR_Integer) 180;
      Var_42 = (MR_Integer) ((MR_Unsigned) Var_44 + (MR_Unsigned) Var_46);
      mercury_drive__rd_4_p_0(Var_42, &Pan_15);
      Var_48 = (MR_Integer) 192;
      Var_47 = (Pan_15 & Var_48);
      succeeded = (Var_47 == (MR_Integer) 0);
      if (succeeded)
        V_16 = (MR_Integer) 0;
      else
      {
        MR_Integer DAC_17;
        MR_Integer Var_49;
        MR_Integer Var_51;
        MR_Integer Var_52;
        MR_Integer Var_53;
        MR_Integer Var_54;

        Var_51 = mercury_drive__ym_0_f_0();
        Var_52 = (MR_Integer) 43;
        Var_49 = (MR_Integer) ((MR_Unsigned) Var_51 + (MR_Unsigned) Var_52);
        mercury_drive__rd_4_p_0(Var_49, &DAC_17);
        succeeded = (Ch_8 == (MR_Integer) 5);
        if (succeeded)
        {
          Var_54 = (MR_Integer) 128;
          Var_53 = (DAC_17 & Var_54);
          succeeded = (Var_53 != (MR_Integer) 0);
        }
        if (succeeded)
        {
          MR_Integer PCM_18;
          MR_Integer Var_55;
          MR_Integer Var_57;
          MR_Integer Var_58;
          MR_Integer Var_59;
          MR_Integer Var_60;
          MR_Integer Var_61;

          Var_57 = mercury_drive__ym_0_f_0();
          Var_58 = (MR_Integer) 42;
          Var_55 = (MR_Integer) ((MR_Unsigned) Var_57 + (MR_Unsigned) Var_58);
          mercury_drive__rd_4_p_0(Var_55, &PCM_18);
          Var_60 = (MR_Integer) 128;
          Var_59 = (MR_Integer) ((MR_Unsigned) PCM_18 - (MR_Unsigned) Var_60);
          Var_61 = (MR_Integer) 32;
          V_16 = (MR_Integer) ((MR_Unsigned) Var_59 * (MR_Unsigned) Var_61);
        }
        else
        {
          MR_Integer FH_19;
          MR_Integer FL_20;
          MR_Integer Inc_21;
          MR_Integer AF_22;
          MR_Integer Alg_23;
          MR_Integer Feedback_24;
          MR_Integer Last_25;
          MR_Integer Mod_26;
          MR_Integer A_27;
          MR_Integer Bm_28;
          MR_Integer B_29;
          MR_Integer Cm_30;
          MR_Integer C_31;
          MR_Integer Dm_32;
          MR_Integer D_33;
          MR_Integer Var_62;
          MR_Integer Var_64;
          MR_Integer Var_65;
          MR_Integer Var_66;
          MR_Integer Var_67;
          MR_Integer Var_69;
          MR_Integer Var_70;
          MR_Integer Var_71;
          MR_Integer Var_72;
          MR_Integer Var_73;
          MR_Integer Var_74;
          MR_Integer Var_75;
          MR_Integer Var_76;
          MR_Integer Var_77;
          MR_Integer Var_78;
          MR_Integer Var_79;
          MR_Integer Var_80;
          MR_Integer Var_81;
          MR_Integer Var_82;
          MR_Integer Var_83;
          MR_Integer Var_84;
          MR_Integer Var_85;
          MR_Integer Var_87;
          MR_Integer Var_88;
          MR_Integer Var_89;
          MR_Integer Var_90;
          MR_Integer Var_91;
          MR_Integer Var_92;
          MR_Integer Var_93;
          MR_Integer Var_94;
          MR_Integer Var_96;
          MR_Integer Var_97;
          MR_Integer Var_98;
          MR_Integer Var_99;
          MR_Integer Var_100;
          MR_Integer Var_103;
          MR_Integer Var_105;
          MR_Integer Var_107;
          MR_Integer Var_108;
          MR_Integer Var_109;
          MR_Integer Var_110;
          MR_Integer Var_111;
          MR_Integer Var_112;
          MR_Integer Var_114;
          MR_Integer Var_116;
          MR_Integer Var_118;

          Var_65 = mercury_drive__ym_0_f_0();
          Var_64 = (MR_Integer) ((MR_Unsigned) Var_65 + (MR_Unsigned) Base_14);
          Var_66 = (MR_Integer) 164;
          Var_62 = (MR_Integer) ((MR_Unsigned) Var_64 + (MR_Unsigned) Var_66);
          mercury_drive__rd_4_p_0(Var_62, &FH_19);
          Var_70 = mercury_drive__ym_0_f_0();
          Var_69 = (MR_Integer) ((MR_Unsigned) Var_70 + (MR_Unsigned) Base_14);
          Var_71 = (MR_Integer) 160;
          Var_67 = (MR_Integer) ((MR_Unsigned) Var_69 + (MR_Unsigned) Var_71);
          mercury_drive__rd_4_p_0(Var_67, &FL_20);
          Var_77 = (MR_Integer) 7;
          Var_76 = (FH_19 & Var_77);
          Var_78 = (MR_Integer) 8;
          Var_75 = (Var_76 << Var_78);
          Var_74 = (MR_Integer) ((MR_Unsigned) Var_75 + (MR_Unsigned) FL_20);
          Var_81 = (MR_Integer) 3;
          Var_80 = (FH_19 >> Var_81);
          Var_82 = (MR_Integer) 7;
          Var_79 = (Var_80 & Var_82);
          Var_73 = mercury__int__f_60_60_2_f_0(Var_74, Var_79);
          Var_83 = (MR_Integer) 7670454;
          Var_72 = (MR_Integer) ((MR_Unsigned) Var_73 * (MR_Unsigned) Var_83);
          Var_84 = (MR_Integer) 13824000;
          Inc_21 = (Var_72 / Var_84);
          Var_88 = mercury_drive__ym_0_f_0();
          Var_87 = (MR_Integer) ((MR_Unsigned) Var_88 + (MR_Unsigned) Base_14);
          Var_89 = (MR_Integer) 176;
          Var_85 = (MR_Integer) ((MR_Unsigned) Var_87 + (MR_Unsigned) Var_89);
          mercury_drive__rd_4_p_0(Var_85, &AF_22);
          Var_90 = (MR_Integer) 7;
          Alg_23 = (AF_22 & Var_90);
          Var_92 = (MR_Integer) 3;
          Var_91 = (AF_22 >> Var_92);
          Var_93 = (MR_Integer) 7;
          Feedback_24 = (Var_91 & Var_93);
          Var_97 = mercury_drive__ops_0_f_0();
          Var_99 = (MR_Integer) 32;
          Var_98 = (MR_Integer) ((MR_Unsigned) Ch_8 * (MR_Unsigned) Var_99);
          Var_96 = (MR_Integer) ((MR_Unsigned) Var_97 + (MR_Unsigned) Var_98);
          Var_100 = (MR_Integer) 25;
          Var_94 = (MR_Integer) ((MR_Unsigned) Var_96 + (MR_Unsigned) Var_100);
          mercury_drive__rd_4_p_0(Var_94, &Last_25);
          succeeded = (Feedback_24 == (MR_Integer) 0);
          if (succeeded)
            Mod_26 = (MR_Integer) 0;
          else
          {
            MR_Integer Var_101;
            MR_Integer Var_102 = (MR_Integer) 8;

            Var_101 = (MR_Integer) ((MR_Unsigned) Var_102 - (MR_Unsigned) Feedback_24);
            Mod_26 = mercury__int__f_62_62_2_f_0(Last_25, Var_101);
          }
          Var_103 = (MR_Integer) 0;
          mercury_drive__op_8_p_0(Var_103, Ch_8, Base_14, Inc_21, Mod_26, &A_27);
          Var_108 = mercury_drive__ops_0_f_0();
          Var_110 = (MR_Integer) 32;
          Var_109 = (MR_Integer) ((MR_Unsigned) Ch_8 * (MR_Unsigned) Var_110);
          Var_107 = (MR_Integer) ((MR_Unsigned) Var_108 + (MR_Unsigned) Var_109);
          Var_111 = (MR_Integer) 25;
          Var_105 = (MR_Integer) ((MR_Unsigned) Var_107 + (MR_Unsigned) Var_111);
          mercury_drive__wr_4_p_0(Var_105, A_27);
          if ((((MR_Unsigned) Alg_23) <= ((MR_Unsigned) 6)))
            if (((MR_Unsigned) 121U & (((MR_Integer) 1 << Alg_23))))
              succeeded = MR_TRUE;
            else
              succeeded = MR_FALSE;
          else
            succeeded = MR_FALSE;
          if (succeeded)
            Bm_28 = A_27;
          else
            Bm_28 = (MR_Integer) 0;
          Var_112 = (MR_Integer) 1;
          mercury_drive__op_8_p_0(Var_112, Ch_8, Base_14, Inc_21, Bm_28, &B_29);
          switch (Alg_23) {
            default:
              succeeded = MR_FALSE;
              break;
            case (MR_Integer) 0:
              succeeded = MR_TRUE;
              break;
            case (MR_Integer) 2:
              succeeded = MR_TRUE;
              break;
          }
          if (succeeded)
            Cm_30 = B_29;
          else
          {
            succeeded = (Alg_23 == (MR_Integer) 1);
            if (succeeded)
              Cm_30 = (MR_Integer) ((MR_Unsigned) A_27 + (MR_Unsigned) B_29);
            else
            {
              succeeded = (Alg_23 == (MR_Integer) 5);
              if (succeeded)
                Cm_30 = A_27;
              else
                Cm_30 = (MR_Integer) 0;
            }
          }
          Var_114 = (MR_Integer) 2;
          mercury_drive__op_8_p_0(Var_114, Ch_8, Base_14, Inc_21, Cm_30, &C_31);
          switch (Alg_23) {
            default:
              succeeded = MR_FALSE;
              break;
            case (MR_Integer) 0:
              succeeded = MR_TRUE;
              break;
            case (MR_Integer) 1:
              succeeded = MR_TRUE;
              break;
            case (MR_Integer) 4:
              succeeded = MR_TRUE;
              break;
          }
          if (succeeded)
            Dm_32 = C_31;
          else
          {
            succeeded = (Alg_23 == (MR_Integer) 2);
            if (succeeded)
              Dm_32 = (MR_Integer) ((MR_Unsigned) A_27 + (MR_Unsigned) C_31);
            else
            {
              succeeded = (Alg_23 == (MR_Integer) 3);
              if (succeeded)
                Dm_32 = (MR_Integer) ((MR_Unsigned) B_29 + (MR_Unsigned) C_31);
              else
              {
                succeeded = (Alg_23 == (MR_Integer) 5);
                if (succeeded)
                  Dm_32 = A_27;
                else
                  Dm_32 = (MR_Integer) 0;
              }
            }
          }
          Var_116 = (MR_Integer) 3;
          mercury_drive__op_8_p_0(Var_116, Ch_8, Base_14, Inc_21, Dm_32, &D_33);
          Var_118 = (MR_Integer) 4;
          succeeded = (Alg_23 < Var_118);
          if (succeeded)
            V_16 = D_33;
          else
          {
            succeeded = (Alg_23 == (MR_Integer) 4);
            if (succeeded)
              V_16 = (MR_Integer) ((MR_Unsigned) B_29 + (MR_Unsigned) D_33);
            else
            {
              succeeded = (Alg_23 == (MR_Integer) 7);
              if (succeeded)
              {
                MR_Integer Var_119;
                MR_Integer Var_120 = (MR_Integer) ((MR_Unsigned) A_27 + (MR_Unsigned) B_29);

                Var_119 = (MR_Integer) ((MR_Unsigned) Var_120 + (MR_Unsigned) C_31);
                V_16 = (MR_Integer) ((MR_Unsigned) Var_119 + (MR_Unsigned) D_33);
              }
              else
              {
                MR_Integer Var_121 = (MR_Integer) ((MR_Unsigned) B_29 + (MR_Unsigned) C_31);

                V_16 = (MR_Integer) ((MR_Unsigned) Var_121 + (MR_Unsigned) D_33);
              }
            }
          }
        }
      }
      Var_126 = (MR_Integer) 1;
      Var_122 = (MR_Integer) ((MR_Unsigned) Ch_8 + (MR_Unsigned) Var_126);
      Var_129 = (MR_Integer) 128;
      Var_128 = (Pan_15 & Var_129);
      succeeded = (Var_128 == (MR_Integer) 0);
      if (succeeded)
        Var_127 = (MR_Integer) 0;
      else
        Var_127 = V_16;
      Var_123 = (MR_Integer) ((MR_Unsigned) LA_9 + (MR_Unsigned) Var_127);
      Var_132 = (MR_Integer) 64;
      Var_131 = (Pan_15 & Var_132);
      succeeded = (Var_131 == (MR_Integer) 0);
      if (succeeded)
        Var_130 = (MR_Integer) 0;
      else
        Var_130 = V_16;
      Var_124 = (MR_Integer) ((MR_Unsigned) RA_10 + (MR_Unsigned) Var_130);
      // direct tailcall eliminated
      ;
      next_value_of_Ch_8 = Var_122;
      next_value_of_LA_9 = Var_123;
      next_value_of_RA_10 = Var_124;
      Ch_8 = next_value_of_Ch_8;
      LA_9 = next_value_of_LA_9;
      RA_10 = next_value_of_RA_10;
      continue;
    }
    break;
  }
}

static void MR_CALL 
mercury_drive__op_8_p_0(
  MR_Integer I_9,
  MR_Integer Ch_10,
  MR_Integer Base_11,
  MR_Integer Inc_12,
  MR_Integer Mod_13,
  MR_Integer * Sample_14)
{
  {
    MR_bool succeeded;
    MR_Integer A_16;
    MR_Integer Stage_17;
    MR_Integer Var_40;
    MR_Integer Var_41;
    MR_Integer Var_42;
    MR_Integer Var_43;
    MR_Integer Var_44;
    MR_Integer Var_45;
    MR_Integer Var_46;
    MR_Integer Var_48;

    Var_41 = mercury_drive__ops_0_f_0();
    Var_43 = (MR_Integer) 32;
    Var_42 = (MR_Integer) ((MR_Unsigned) Ch_10 * (MR_Unsigned) Var_43);
    Var_40 = (MR_Integer) ((MR_Unsigned) Var_41 + (MR_Unsigned) Var_42);
    Var_45 = (MR_Integer) 6;
    Var_44 = (MR_Integer) ((MR_Unsigned) I_9 * (MR_Unsigned) Var_45);
    A_16 = (MR_Integer) ((MR_Unsigned) Var_40 + (MR_Unsigned) Var_44);
    Var_48 = (MR_Integer) 2;
    Var_46 = (MR_Integer) ((MR_Unsigned) A_16 + (MR_Unsigned) Var_48);
    mercury_drive__rd_4_p_0(Var_46, &Stage_17);
    succeeded = (Stage_17 == (MR_Integer) 0);
    if (succeeded)
      *Sample_14 = (MR_Integer) 0;
    else
    {
      MR_Integer Off_18;
      MR_Integer Reg_19;
      MR_Integer MM_20;
      MR_Integer TL_21;
      MR_Integer AR_22;
      MR_Integer DR_23;
      MR_Integer SR_24;
      MR_Integer SLRR_25;
      MR_Integer Lev_26;
      MR_Integer Sustain_27;
      MR_Integer L_30;
      MR_Integer NS_31;
      MR_Integer Prev_32;
      MR_Integer Mult_33;
      MR_Integer Phase_34;
      MR_Integer Level_35;
      MR_Integer Gain_36;
      MR_Integer Wave_37;
      MR_Integer Var_50;
      MR_Integer Var_52;
      MR_Integer Var_53;
      MR_Integer Var_54;
      MR_Integer Var_55;
      MR_Integer Var_57;
      MR_Integer Var_58;
      MR_Integer Var_59;
      MR_Integer Var_60;
      MR_Integer Var_62;
      MR_Integer Var_63;
      MR_Integer Var_64;
      MR_Integer Var_65;
      MR_Integer Var_67;
      MR_Integer Var_68;
      MR_Integer Var_69;
      MR_Integer Var_70;
      MR_Integer Var_72;
      MR_Integer Var_73;
      MR_Integer Var_74;
      MR_Integer Var_75;
      MR_Integer Var_77;
      MR_Integer Var_78;
      MR_Integer Var_79;
      MR_Integer Var_80;
      MR_Integer Var_82;
      MR_Integer Var_83;
      MR_Integer Var_84;
      MR_Integer Var_85;
      MR_Integer Var_128;
      MR_Integer Var_130;
      MR_Integer Var_131;
      MR_Integer Var_133;
      MR_Integer Var_135;
      MR_Integer Var_136;
      MR_Integer Var_137;
      MR_Integer Var_139;
      MR_Integer Var_141;
      MR_Integer Var_142;
      MR_Integer Var_143;
      MR_Integer Var_144;
      MR_Integer Var_145;
      MR_Integer Var_146;
      MR_Integer Var_147;
      MR_Integer Var_148;
      MR_Integer Var_149;
      MR_Integer Var_150;
      MR_Integer Var_151;
      MR_Integer Var_152;
      MR_Integer Var_153;
      MR_Integer Var_154;
      MR_Integer Var_155;
      MR_Integer Var_156;
      MR_Integer Var_157;
      MR_Integer Var_158;
      MR_Integer Var_159;

      succeeded = (I_9 == (MR_Integer) 1);
      if (succeeded)
        Off_18 = (MR_Integer) 8;
      else
      {
        succeeded = (I_9 == (MR_Integer) 2);
        if (succeeded)
          Off_18 = (MR_Integer) 4;
        else
        {
          MR_Integer Var_49 = (MR_Integer) 4;

          Off_18 = (MR_Integer) ((MR_Unsigned) I_9 * (MR_Unsigned) Var_49);
        }
      }
      Reg_19 = (MR_Integer) ((MR_Unsigned) Base_11 + (MR_Unsigned) Off_18);
      Var_53 = mercury_drive__ym_0_f_0();
      Var_52 = (MR_Integer) ((MR_Unsigned) Var_53 + (MR_Unsigned) Reg_19);
      Var_54 = (MR_Integer) 48;
      Var_50 = (MR_Integer) ((MR_Unsigned) Var_52 + (MR_Unsigned) Var_54);
      mercury_drive__rd_4_p_0(Var_50, &MM_20);
      Var_58 = mercury_drive__ym_0_f_0();
      Var_57 = (MR_Integer) ((MR_Unsigned) Var_58 + (MR_Unsigned) Reg_19);
      Var_59 = (MR_Integer) 64;
      Var_55 = (MR_Integer) ((MR_Unsigned) Var_57 + (MR_Unsigned) Var_59);
      mercury_drive__rd_4_p_0(Var_55, &TL_21);
      Var_63 = mercury_drive__ym_0_f_0();
      Var_62 = (MR_Integer) ((MR_Unsigned) Var_63 + (MR_Unsigned) Reg_19);
      Var_64 = (MR_Integer) 80;
      Var_60 = (MR_Integer) ((MR_Unsigned) Var_62 + (MR_Unsigned) Var_64);
      mercury_drive__rd_4_p_0(Var_60, &AR_22);
      Var_68 = mercury_drive__ym_0_f_0();
      Var_67 = (MR_Integer) ((MR_Unsigned) Var_68 + (MR_Unsigned) Reg_19);
      Var_69 = (MR_Integer) 96;
      Var_65 = (MR_Integer) ((MR_Unsigned) Var_67 + (MR_Unsigned) Var_69);
      mercury_drive__rd_4_p_0(Var_65, &DR_23);
      Var_73 = mercury_drive__ym_0_f_0();
      Var_72 = (MR_Integer) ((MR_Unsigned) Var_73 + (MR_Unsigned) Reg_19);
      Var_74 = (MR_Integer) 112;
      Var_70 = (MR_Integer) ((MR_Unsigned) Var_72 + (MR_Unsigned) Var_74);
      mercury_drive__rd_4_p_0(Var_70, &SR_24);
      Var_78 = mercury_drive__ym_0_f_0();
      Var_77 = (MR_Integer) ((MR_Unsigned) Var_78 + (MR_Unsigned) Reg_19);
      Var_79 = (MR_Integer) 128;
      Var_75 = (MR_Integer) ((MR_Unsigned) Var_77 + (MR_Unsigned) Var_79);
      mercury_drive__rd_4_p_0(Var_75, &SLRR_25);
      Var_82 = (MR_Integer) 1;
      Var_80 = (MR_Integer) ((MR_Unsigned) A_16 + (MR_Unsigned) Var_82);
      mercury_drive__rd_4_p_0(Var_80, &Lev_26);
      Var_83 = (MR_Integer) 4095;
      Var_85 = (MR_Integer) 4;
      Var_84 = (SLRR_25 >> Var_85);
      Sustain_27 = mercury__int__f_62_62_2_f_0(Var_83, Var_84);
      succeeded = (Stage_17 == (MR_Integer) 1);
      if (succeeded)
      {
        MR_Integer Rate_28;
        MR_Integer L0_29;
        MR_Integer Var_86 = (MR_Integer) 31;
        MR_Integer Var_99;
        MR_Integer Var_87;

        Rate_28 = (AR_22 & Var_86);
        Var_87 = (MR_Integer) 30;
        succeeded = (Rate_28 >= Var_87);
        if (succeeded)
          L0_29 = (MR_Integer) 4095;
        else
        {
          succeeded = (Rate_28 == (MR_Integer) 0);
          if (succeeded)
            L0_29 = Lev_26;
          else
          {
            MR_Integer Var_88;
            MR_Integer Var_89 = (MR_Integer) 1;
            MR_Integer Var_90;
            MR_Integer Var_91;
            MR_Integer Var_92;
            MR_Integer Var_93;
            MR_Integer Var_94;
            MR_Integer Var_95;
            MR_Integer Var_96;
            MR_Integer Var_97;
            MR_Integer Var_98;

            Var_88 = (MR_Integer) ((MR_Unsigned) Lev_26 + (MR_Unsigned) Var_89);
            Var_93 = (MR_Integer) 4095;
            Var_92 = (MR_Integer) ((MR_Unsigned) Var_93 - (MR_Unsigned) Lev_26);
            Var_95 = (MR_Integer) 1;
            Var_97 = (MR_Integer) 4;
            Var_96 = (Rate_28 / Var_97);
            Var_94 = mercury__int__f_60_60_2_f_0(Var_95, Var_96);
            Var_91 = (MR_Integer) ((MR_Unsigned) Var_92 * (MR_Unsigned) Var_94);
            Var_98 = (MR_Integer) 8;
            Var_90 = (Var_91 >> Var_98);
            L0_29 = (MR_Integer) ((MR_Unsigned) Var_88 + (MR_Unsigned) Var_90);
          }
        }
        Var_99 = (MR_Integer) 4095;
        L_30 = mercury__int__min_2_f_0(L0_29, Var_99);
        succeeded = (L_30 == (MR_Integer) 4095);
        if (succeeded)
          NS_31 = (MR_Integer) 2;
        else
          NS_31 = (MR_Integer) 1;
      }
      else
      {
        succeeded = (Stage_17 == (MR_Integer) 2);
        if (succeeded)
        {
          MR_Integer Var_100;
          MR_Integer Var_101;
          MR_Integer Var_102;
          MR_Integer Var_103;
          MR_Integer Var_104 = (MR_Integer) 31;
          MR_Integer Var_105;
          MR_Integer Var_106;
          MR_Integer Var_107;

          Var_103 = (DR_23 & Var_104);
          Var_106 = (MR_Integer) 31;
          Var_105 = (DR_23 & Var_106);
          Var_102 = (MR_Integer) ((MR_Unsigned) Var_103 * (MR_Unsigned) Var_105);
          Var_107 = (MR_Integer) 128;
          Var_101 = (Var_102 / Var_107);
          Var_100 = (MR_Integer) ((MR_Unsigned) Lev_26 - (MR_Unsigned) Var_101);
          L_30 = mercury__int__max_2_f_0(Sustain_27, Var_100);
          succeeded = (L_30 <= Sustain_27);
          if (succeeded)
            NS_31 = (MR_Integer) 3;
          else
            NS_31 = (MR_Integer) 2;
        }
        else
        {
          succeeded = (Stage_17 == (MR_Integer) 3);
          if (succeeded)
          {
            MR_Integer Var_108 = (MR_Integer) 0;
            MR_Integer Var_109;
            MR_Integer Var_110;
            MR_Integer Var_111;
            MR_Integer Var_112;
            MR_Integer Var_113 = (MR_Integer) 31;
            MR_Integer Var_114;
            MR_Integer Var_115;
            MR_Integer Var_116;

            Var_112 = (SR_24 & Var_113);
            Var_115 = (MR_Integer) 31;
            Var_114 = (SR_24 & Var_115);
            Var_111 = (MR_Integer) ((MR_Unsigned) Var_112 * (MR_Unsigned) Var_114);
            Var_116 = (MR_Integer) 256;
            Var_110 = (Var_111 / Var_116);
            Var_109 = (MR_Integer) ((MR_Unsigned) Lev_26 - (MR_Unsigned) Var_110);
            L_30 = mercury__int__max_2_f_0(Var_108, Var_109);
            succeeded = (L_30 == (MR_Integer) 0);
            if (succeeded)
              NS_31 = (MR_Integer) 0;
            else
              NS_31 = (MR_Integer) 3;
          }
          else
          {
            MR_Integer Var_117 = (MR_Integer) 0;
            MR_Integer Var_118;
            MR_Integer Var_119;
            MR_Integer Var_120 = (MR_Integer) 1;
            MR_Integer Var_121;
            MR_Integer Var_122;
            MR_Integer Var_123;
            MR_Integer Var_124;
            MR_Integer Var_125;
            MR_Integer Var_126;
            MR_Integer Var_127;

            Var_119 = (MR_Integer) ((MR_Unsigned) Lev_26 - (MR_Unsigned) Var_120);
            Var_124 = (MR_Integer) 15;
            Var_123 = (SLRR_25 & Var_124);
            Var_126 = (MR_Integer) 15;
            Var_125 = (SLRR_25 & Var_126);
            Var_122 = (MR_Integer) ((MR_Unsigned) Var_123 * (MR_Unsigned) Var_125);
            Var_127 = (MR_Integer) 12;
            Var_121 = (Var_122 / Var_127);
            Var_118 = (MR_Integer) ((MR_Unsigned) Var_119 - (MR_Unsigned) Var_121);
            L_30 = mercury__int__max_2_f_0(Var_117, Var_118);
            succeeded = (L_30 == (MR_Integer) 0);
            if (succeeded)
              NS_31 = (MR_Integer) 0;
            else
              NS_31 = (MR_Integer) 4;
          }
        }
      }
      Var_130 = (MR_Integer) 1;
      Var_128 = (MR_Integer) ((MR_Unsigned) A_16 + (MR_Unsigned) Var_130);
      mercury_drive__wr_4_p_0(Var_128, L_30);
      Var_133 = (MR_Integer) 2;
      Var_131 = (MR_Integer) ((MR_Unsigned) A_16 + (MR_Unsigned) Var_133);
      mercury_drive__wr_4_p_0(Var_131, NS_31);
      mercury_drive__rd_4_p_0(A_16, &Prev_32);
      Var_135 = (MR_Integer) 15;
      Mult_33 = (MM_20 & Var_135);
      succeeded = (Mult_33 == (MR_Integer) 0);
      if (succeeded)
      {
        MR_Integer Var_138 = (MR_Integer) 2;

        Var_137 = (Inc_12 / Var_138);
      }
      else
        Var_137 = (MR_Integer) ((MR_Unsigned) Inc_12 * (MR_Unsigned) Mult_33);
      Var_136 = (MR_Integer) ((MR_Unsigned) Prev_32 + (MR_Unsigned) Var_137);
      Var_139 = (MR_Integer) 1048575;
      Phase_34 = (Var_136 & Var_139);
      mercury_drive__wr_4_p_0(A_16, Phase_34);
      Var_141 = (MR_Integer) 127;
      Level_35 = (TL_21 & Var_141);
      Var_144 = (MR_Integer) 16;
      Var_146 = (MR_Integer) 7;
      Var_145 = (Level_35 & Var_146);
      Var_143 = (MR_Integer) ((MR_Unsigned) Var_144 - (MR_Unsigned) Var_145);
      Var_147 = (MR_Integer) 4;
      Var_142 = (Var_143 << Var_147);
      Var_149 = (MR_Integer) 3;
      Var_148 = (Level_35 >> Var_149);
      Gain_36 = mercury__int__f_62_62_2_f_0(Var_142, Var_148);
      Var_152 = (MR_Integer) 10;
      Var_151 = (Phase_34 >> Var_152);
      Var_154 = (MR_Integer) 3;
      Var_153 = (Mod_13 >> Var_154);
      Var_150 = (MR_Integer) ((MR_Unsigned) Var_151 + (MR_Unsigned) Var_153);
      Wave_37 = mercury_drive__sine_1_f_0(Var_150);
      Var_156 = (MR_Integer) ((MR_Unsigned) Wave_37 * (MR_Unsigned) L_30);
      Var_155 = (MR_Integer) ((MR_Unsigned) Var_156 * (MR_Unsigned) Gain_36);
      Var_158 = (MR_Integer) 4096;
      Var_159 = (MR_Integer) 256;
      Var_157 = (MR_Integer) ((MR_Unsigned) Var_158 * (MR_Unsigned) Var_159);
      *Sample_14 = mercury__int__f_47_47_2_f_0(Var_155, Var_157);
    }
  }
}

static MR_Integer MR_CALL 
mercury_drive__sine_1_f_0(
  MR_Integer I_1)
{
  {
    MR_Integer V_2;

{
#define MR_PROC_LABEL mercury_drive__sine_1_f_0

	MR_Integer I;
	MR_Integer V;

	I = I_1 ;
		{
V = md_sine[(unsigned)I & 1023];

		;}
#undef MR_PROC_LABEL
	 V_2  = V;
}
    return V_2;
  }
}

static MR_Integer MR_CALL 
mercury_drive__ops_0_f_0(void)
{
  {
    MR_Integer HeadVar__1_1 = (MR_Integer) 133120;

    return HeadVar__1_1;
  }
}

static MR_Integer MR_CALL 
mercury_drive__ym_0_f_0(void)
{
  {
    MR_Integer HeadVar__1_1 = (MR_Integer) 132352;

    return HeadVar__1_1;
  }
}

static void MR_CALL 
mercury_drive__psg_sample_5_p_0(
  MR_Integer C_6,
  MR_Integer Sum_7,
  MR_Integer * V_8)
{
  while (MR_TRUE)
  {
    MR_bool succeeded = (C_6 == (MR_Integer) 4);

    // setup for model_det tailcalls optimized into a loop
    ;
    if (succeeded)
      *V_8 = Sum_7;
    else
    {
      MR_Integer N_10;
      MR_Integer Att_11;
      MR_Integer Period_12;
      MR_Integer Old_14;
      MR_Integer Phase_15;
      MR_Integer Hi_19;
      MR_Integer Amp_20;
      MR_Integer Var_23;
      MR_Integer Var_25 = (MR_Integer) 132096;
      MR_Integer Var_26;
      MR_Integer Var_27 = (MR_Integer) 2;
      MR_Integer Var_28;
      MR_Integer Var_30;
      MR_Integer Var_31;
      MR_Integer Var_32;
      MR_Integer Var_33;
      MR_Integer Var_34;
      MR_Integer Var_46;
      MR_Integer Var_48;
      MR_Integer Var_49;
      MR_Integer Var_50;
      MR_Integer Var_51;
      MR_Integer Var_52;
      MR_Integer Var_53;
      MR_Integer Var_54;
      MR_Integer Var_56;
      MR_Integer Var_57;
      MR_Integer Var_58;
      MR_Integer Var_59;
      MR_Integer Var_84;
      MR_Integer Var_85;
      MR_Integer Var_87;
      MR_Integer Var_88;
      MR_Integer Var_35;
      MR_Integer next_value_of_C_6;
      MR_Integer next_value_of_Sum_7;

      Var_26 = (MR_Integer) ((MR_Unsigned) Var_27 * (MR_Unsigned) C_6);
      Var_23 = (MR_Integer) ((MR_Unsigned) Var_25 + (MR_Unsigned) Var_26);
{
#define MR_PROC_LABEL mercury_drive__psg_sample_5_p_0

	MR_Integer I;
	MR_Integer V;
	MR_Word IO0;
	MR_Word IO;

	I = Var_23 ;
	IO0 = (MR_Word)(MR_Integer) 0 ;
		{
V = md_cells[(unsigned) I]; IO = IO0;

		;}
#undef MR_PROC_LABEL
	 N_10  = V;
}
      Var_31 = (MR_Integer) 132096;
      Var_33 = (MR_Integer) 2;
      Var_32 = (MR_Integer) ((MR_Unsigned) Var_33 * (MR_Unsigned) C_6);
      Var_30 = (MR_Integer) ((MR_Unsigned) Var_31 + (MR_Unsigned) Var_32);
      Var_34 = (MR_Integer) 1;
      Var_28 = (MR_Integer) ((MR_Unsigned) Var_30 + (MR_Unsigned) Var_34);
{
#define MR_PROC_LABEL mercury_drive__psg_sample_5_p_0

	MR_Integer I;
	MR_Integer V;
	MR_Word IO0;
	MR_Word IO;

	I = Var_28 ;
	IO0 = (MR_Word)(MR_Integer) 0 ;
		{
V = md_cells[(unsigned) I]; IO = IO0;

		;}
#undef MR_PROC_LABEL
	 Att_11  = V;
}
      Var_35 = (MR_Integer) 3;
      succeeded = (C_6 < Var_35);
      if (succeeded)
      {
        succeeded = (N_10 == (MR_Integer) 0);
        if (succeeded)
          Period_12 = (MR_Integer) 1;
        else
          Period_12 = N_10;
      }
      else
      {
        MR_Integer Var_36;
        MR_Integer Var_37 = (MR_Integer) 3;

        Var_36 = (N_10 & Var_37);
        succeeded = (Var_36 == (MR_Integer) 3);
        if (succeeded)
        {
          MR_Integer P_13;
          MR_Integer Var_38;
          MR_Integer Var_40 = (MR_Integer) 132096;
          MR_Integer Var_41 = (MR_Integer) 4;
          MR_Integer Var_42;

          Var_38 = (MR_Integer) ((MR_Unsigned) Var_40 + (MR_Unsigned) Var_41);
{
#define MR_PROC_LABEL mercury_drive__psg_sample_5_p_0

	MR_Integer I;
	MR_Integer V;
	MR_Word IO0;
	MR_Word IO;

	I = Var_38 ;
	IO0 = (MR_Word)(MR_Integer) 0 ;
		{
V = md_cells[(unsigned) I]; IO = IO0;

		;}
#undef MR_PROC_LABEL
	 P_13  = V;
}
          Var_42 = (MR_Integer) 1;
          Period_12 = mercury__int__max_2_f_0(Var_42, P_13);
        }
        else
        {
          MR_Integer Var_43 = (MR_Integer) 16;
          MR_Integer Var_44;
          MR_Integer Var_45 = (MR_Integer) 3;

          Var_44 = (N_10 & Var_45);
          Period_12 = mercury__int__f_60_60_2_f_0(Var_43, Var_44);
        }
      }
      Var_49 = (MR_Integer) 132096;
      Var_50 = (MR_Integer) 9;
      Var_48 = (MR_Integer) ((MR_Unsigned) Var_49 + (MR_Unsigned) Var_50);
      Var_46 = (MR_Integer) ((MR_Unsigned) Var_48 + (MR_Unsigned) C_6);
{
#define MR_PROC_LABEL mercury_drive__psg_sample_5_p_0

	MR_Integer I;
	MR_Integer V;
	MR_Word IO0;
	MR_Word IO;

	I = Var_46 ;
	IO0 = (MR_Word)(MR_Integer) 0 ;
		{
V = md_cells[(unsigned) I]; IO = IO0;

		;}
#undef MR_PROC_LABEL
	 Old_14  = V;
}
      Var_52 = (MR_Integer) 39098177;
      Var_51 = mercury__int__f_47_47_2_f_0(Var_52, Period_12);
      Phase_15 = (MR_Integer) ((MR_Unsigned) Old_14 + (MR_Unsigned) Var_51);
      Var_57 = (MR_Integer) 132096;
      Var_58 = (MR_Integer) 9;
      Var_56 = (MR_Integer) ((MR_Unsigned) Var_57 + (MR_Unsigned) Var_58);
      Var_53 = (MR_Integer) ((MR_Unsigned) Var_56 + (MR_Unsigned) C_6);
      Var_59 = (MR_Integer) 16777215;
      Var_54 = (Phase_15 & Var_59);
{
#define MR_PROC_LABEL mercury_drive__psg_sample_5_p_0

	MR_Integer I;
	MR_Integer V;
	MR_Word IO0;
	MR_Word IO;

	I = Var_53 ;
	V = Var_54 ;
	IO0 = (MR_Word)(MR_Integer) 0 ;
		{
md_cells[(unsigned) I] = (unsigned) V; IO = IO0;

		;}
#undef MR_PROC_LABEL
}
      succeeded = (C_6 == (MR_Integer) 3);
      if (succeeded)
      {
        MR_Integer Seed_16;
        MR_Integer L_18;
        MR_Integer Var_60;
        MR_Integer Var_62 = (MR_Integer) 132096;
        MR_Integer Var_63 = (MR_Integer) 14;
        MR_Integer Var_80;
        MR_Integer Var_64;

        Var_60 = (MR_Integer) ((MR_Unsigned) Var_62 + (MR_Unsigned) Var_63);
{
#define MR_PROC_LABEL mercury_drive__psg_sample_5_p_0

	MR_Integer I;
	MR_Integer V;
	MR_Word IO0;
	MR_Word IO;

	I = Var_60 ;
	IO0 = (MR_Word)(MR_Integer) 0 ;
		{
V = md_cells[(unsigned) I]; IO = IO0;

		;}
#undef MR_PROC_LABEL
	 Seed_16  = V;
}
        Var_64 = (MR_Integer) 16777216;
        succeeded = (Phase_15 >= Var_64);
        if (succeeded)
        {
          MR_Integer Bit_17;
          MR_Integer Var_72;
          MR_Integer Var_73;
          MR_Integer Var_74;
          MR_Integer Var_75;
          MR_Integer Var_76;
          MR_Integer Var_78;
          MR_Integer Var_79;
          MR_Integer Var_65;
          MR_Integer Var_66 = (MR_Integer) 4;

          Var_65 = (N_10 & Var_66);
          succeeded = (Var_65 == (MR_Integer) 0);
          if (succeeded)
          {
            MR_Integer Var_67 = (MR_Integer) 1;

            Bit_17 = (Seed_16 & Var_67);
          }
          else
          {
            MR_Integer Var_68;
            MR_Integer Var_69;
            MR_Integer Var_70 = (MR_Integer) 3;
            MR_Integer Var_71;

            Var_69 = (Seed_16 >> Var_70);
            Var_68 = (Seed_16 ^ Var_69);
            Var_71 = (MR_Integer) 1;
            Bit_17 = (Var_68 & Var_71);
          }
          Var_73 = (MR_Integer) 1;
          Var_72 = (Seed_16 >> Var_73);
          Var_75 = (MR_Integer) 15;
          Var_74 = (Bit_17 << Var_75);
          L_18 = (Var_72 | Var_74);
          Var_78 = (MR_Integer) 132096;
          Var_79 = (MR_Integer) 14;
          Var_76 = (MR_Integer) ((MR_Unsigned) Var_78 + (MR_Unsigned) Var_79);
{
#define MR_PROC_LABEL mercury_drive__psg_sample_5_p_0

	MR_Integer I;
	MR_Integer V;
	MR_Word IO0;
	MR_Word IO;

	I = Var_76 ;
	V = L_18 ;
	IO0 = (MR_Word)(MR_Integer) 0 ;
		{
md_cells[(unsigned) I] = (unsigned) V; IO = IO0;

		;}
#undef MR_PROC_LABEL
}
        }
        else
          L_18 = Seed_16;
        Var_80 = (MR_Integer) 1;
        Hi_19 = (L_18 & Var_80);
      }
      else
      {
        MR_Integer Var_81;
        MR_Integer Var_82 = (MR_Integer) 23;
        MR_Integer Var_83;

        Var_81 = (Phase_15 >> Var_82);
        Var_83 = (MR_Integer) 1;
        Hi_19 = (Var_81 & Var_83);
      }
      Amp_20 = mercury_drive__volume_1_f_0(Att_11);
      Var_87 = (MR_Integer) 1;
      Var_84 = (MR_Integer) ((MR_Unsigned) C_6 + (MR_Unsigned) Var_87);
      succeeded = (Hi_19 == (MR_Integer) 1);
      if (succeeded)
        Var_88 = Amp_20;
      else
      {
        MR_Integer Var_89 = (MR_Integer) 0;

        Var_88 = (MR_Integer) ((MR_Unsigned) Var_89 - (MR_Unsigned) Amp_20);
      }
      Var_85 = (MR_Integer) ((MR_Unsigned) Sum_7 + (MR_Unsigned) Var_88);
      // direct tailcall eliminated
      ;
      next_value_of_C_6 = Var_84;
      next_value_of_Sum_7 = Var_85;
      C_6 = next_value_of_C_6;
      Sum_7 = next_value_of_Sum_7;
      continue;
    }
    break;
  }
}

static MR_Integer MR_CALL 
mercury_drive__volume_1_f_0(
  MR_Integer A_3)
{
  {
    MR_bool succeeded;
    MR_Integer HeadVar__2_2;
    MR_Integer Var_4 = (MR_Integer) 15;

    succeeded = (A_3 >= Var_4);
    if (succeeded)
      HeadVar__2_2 = (MR_Integer) 0;
    else
    {
      MR_Integer Var_5;
      MR_Integer Var_6 = (MR_Integer) 2048;
      MR_Integer Var_7;
      MR_Integer Var_8;
      MR_Integer Var_9 = (MR_Integer) 3;
      MR_Integer Var_10;
      MR_Integer Var_11;
      MR_Integer Var_12;
      MR_Integer Var_13;

      Var_8 = (A_3 % Var_9);
      succeeded = (Var_8 == (MR_Integer) 0);
      if (succeeded)
        Var_7 = (MR_Integer) 1024;
      else
      {
        succeeded = (Var_8 == (MR_Integer) 1);
        if (succeeded)
          Var_7 = (MR_Integer) 813;
        else
          Var_7 = (MR_Integer) 646;
      }
      Var_5 = (MR_Integer) ((MR_Unsigned) Var_6 * (MR_Unsigned) Var_7);
      Var_11 = (MR_Integer) 1024;
      Var_13 = (MR_Integer) 3;
      Var_12 = (A_3 / Var_13);
      Var_10 = mercury__int__f_60_60_2_f_0(Var_11, Var_12);
      HeadVar__2_2 = mercury__int__f_47_47_2_f_0(Var_5, Var_10);
    }
    return HeadVar__2_2;
  }
}

static void MR_CALL 
mercury_drive__draw_line_3_p_0(
  MR_Integer Y_4)
{
  {
    MR_bool succeeded;
    MR_Integer B_6;
    MR_Integer BG_7;
    MR_Integer D_8;
    MR_Integer Var_13;
    MR_Integer Var_15 = (MR_Integer) 131712;
    MR_Integer Var_16 = (MR_Integer) 7;
    MR_Integer Var_17;
    MR_Integer Var_19;
    MR_Integer Var_20;
    MR_Integer Var_21;
    MR_Integer Var_22;
    MR_Integer Var_23;
    MR_Integer Var_24;
    MR_Integer Var_26;
    MR_Integer Var_27;
    MR_Integer Var_28;
    MR_Integer Var_29;
    MR_Integer Var_30;
    MR_Integer Var_31;
    MR_Integer Var_33;
    MR_Integer Var_34;
    MR_Integer Var_35;
    MR_Integer Var_36;

    Var_13 = (MR_Integer) ((MR_Unsigned) Var_15 + (MR_Unsigned) Var_16);
{
#define MR_PROC_LABEL mercury_drive__draw_line_3_p_0

	MR_Integer I;
	MR_Integer V;
	MR_Word IO0;
	MR_Word IO;

	I = Var_13 ;
	IO0 = (MR_Word)(MR_Integer) 0 ;
		{
V = md_cells[(unsigned) I]; IO = IO0;

		;}
#undef MR_PROC_LABEL
	 B_6  = V;
}
    Var_19 = (MR_Integer) 131840;
    Var_21 = (MR_Integer) 63;
    Var_20 = (B_6 & Var_21);
    Var_17 = (MR_Integer) ((MR_Unsigned) Var_19 + (MR_Unsigned) Var_20);
{
#define MR_PROC_LABEL mercury_drive__draw_line_3_p_0

	MR_Integer I;
	MR_Integer V;
	MR_Word IO0;
	MR_Word IO;

	I = Var_17 ;
	IO0 = (MR_Word)(MR_Integer) 0 ;
		{
V = md_cells[(unsigned) I]; IO = IO0;

		;}
#undef MR_PROC_LABEL
	 BG_7  = V;
}
    Var_26 = (MR_Integer) 320;
    Var_22 = (MR_Integer) ((MR_Unsigned) Y_4 * (MR_Unsigned) Var_26);
    Var_28 = (MR_Integer) 1;
    Var_27 = (MR_Integer) ((MR_Unsigned) Y_4 + (MR_Unsigned) Var_28);
    Var_29 = (MR_Integer) 320;
    Var_23 = (MR_Integer) ((MR_Unsigned) Var_27 * (MR_Unsigned) Var_29);
    Var_30 = (MR_Integer) 4278190080;
    Var_24 = (BG_7 | Var_30);
    mercury_drive__fill_line_5_p_0(Var_22, Var_23, Var_24);
    Var_33 = (MR_Integer) 131712;
    Var_34 = (MR_Integer) 1;
    Var_31 = (MR_Integer) ((MR_Unsigned) Var_33 + (MR_Unsigned) Var_34);
{
#define MR_PROC_LABEL mercury_drive__draw_line_3_p_0

	MR_Integer I;
	MR_Integer V;
	MR_Word IO0;
	MR_Word IO;

	I = Var_31 ;
	IO0 = (MR_Word)(MR_Integer) 0 ;
		{
V = md_cells[(unsigned) I]; IO = IO0;

		;}
#undef MR_PROC_LABEL
	 D_8  = V;
}
    Var_36 = (MR_Integer) 64;
    Var_35 = (D_8 & Var_36);
    succeeded = (Var_35 != (MR_Integer) 0);
    if (succeeded)
    {
      MR_Integer M_9;
      MR_Integer W_10;
      MR_Integer Var_37;
      MR_Integer Var_39 = (MR_Integer) 131712;
      MR_Integer Var_40 = (MR_Integer) 12;
      MR_Integer Var_44;
      MR_Integer Var_45;
      MR_Integer Var_46;
      MR_Integer Var_47;
      MR_Integer Var_41;
      MR_Integer Var_42;

      Var_37 = (MR_Integer) ((MR_Unsigned) Var_39 + (MR_Unsigned) Var_40);
{
#define MR_PROC_LABEL mercury_drive__draw_line_3_p_0

	MR_Integer I;
	MR_Integer V;
	MR_Word IO0;
	MR_Word IO;

	I = Var_37 ;
	IO0 = (MR_Word)(MR_Integer) 0 ;
		{
V = md_cells[(unsigned) I]; IO = IO0;

		;}
#undef MR_PROC_LABEL
	 M_9  = V;
}
      Var_42 = (MR_Integer) 1;
      Var_41 = (M_9 & Var_42);
      succeeded = (Var_41 == (MR_Integer) 1);
      if (succeeded)
        W_10 = (MR_Integer) 320;
      else
        W_10 = (MR_Integer) 256;
      mercury_drive__tile_line_4_p_0(Y_4, W_10);
      Var_44 = (MR_Integer) 0;
      Var_45 = (MR_Integer) 0;
      Var_46 = (MR_Integer) 0;
      Var_47 = (MR_Integer) 0;
      mercury_drive__sprite_line_8_p_0(Var_44, Var_45, Y_4, W_10, Var_46, Var_47);
    }
  }
}

static void MR_CALL 
mercury_drive__sprite_line_8_p_0(
  MR_Integer I_9,
  MR_Integer Seen_10,
  MR_Integer Y_11,
  MR_Integer W_12,
  MR_Integer Count_13,
  MR_Integer Dots_14)
{
  while (MR_TRUE)
  {
    MR_bool succeeded = (W_12 == (MR_Integer) 320);
    MR_Integer Limit_16;

    // setup for model_det tailcalls optimized into a loop
    ;
    if (succeeded)
      Limit_16 = (MR_Integer) 80;
    else
      Limit_16 = (MR_Integer) 64;
    succeeded = (Seen_10 < Limit_16);
    if (succeeded)
      succeeded = (I_9 < Limit_16);
    if (succeeded)
    {
      MR_Integer B_17;
      MR_Integer Base_18;
      MR_Integer Y0_19;
      MR_Integer SL_20;
      MR_Integer WT_21;
      MR_Integer HT_22;
      MR_Integer DY_23;
      MR_Integer C_24;
      MR_Integer N_25;
      MR_Integer Link_31;
      MR_Integer Var_34;
      MR_Integer Var_36 = (MR_Integer) 131712;
      MR_Integer Var_37 = (MR_Integer) 5;
      MR_Integer Var_38;
      MR_Integer Var_39;
      MR_Integer Var_40;
      MR_Integer Var_41;
      MR_Integer Var_42;
      MR_Integer Var_43;
      MR_Integer Var_45;
      MR_Integer Var_47;
      MR_Integer Var_48;
      MR_Integer Var_49;
      MR_Integer Var_50;
      MR_Integer Var_51;
      MR_Integer Var_52;
      MR_Integer Var_53;
      MR_Integer Var_54;
      MR_Integer Var_55;
      MR_Integer Var_56;
      MR_Integer Var_57;
      MR_Integer Var_58;
      MR_Integer Var_59;
      MR_Integer Var_60;
      MR_Integer Var_61;
      MR_Integer Var_96;
      MR_Integer Var_62;
      MR_Integer Var_63;
      MR_Integer Var_64;

      Var_34 = (MR_Integer) ((MR_Unsigned) Var_36 + (MR_Unsigned) Var_37);
      mercury_drive__rd_4_p_0(Var_34, &B_17);
      succeeded = (W_12 == (MR_Integer) 320);
      if (succeeded)
        Var_40 = (MR_Integer) 126;
      else
        Var_40 = (MR_Integer) 127;
      Var_39 = (B_17 & Var_40);
      Var_41 = (MR_Integer) 9;
      Var_38 = (Var_39 << Var_41);
      Var_43 = (MR_Integer) 8;
      Var_42 = (MR_Integer) ((MR_Unsigned) Var_43 * (MR_Unsigned) I_9);
      Base_18 = (MR_Integer) ((MR_Unsigned) Var_38 + (MR_Unsigned) Var_42);
      mercury_drive__vrword_4_p_0(Base_18, &Y0_19);
      Var_47 = (MR_Integer) 2;
      Var_45 = (MR_Integer) ((MR_Unsigned) Base_18 + (MR_Unsigned) Var_47);
      mercury_drive__vrword_4_p_0(Var_45, &SL_20);
      Var_50 = (MR_Integer) 10;
      Var_49 = (SL_20 >> Var_50);
      Var_51 = (MR_Integer) 3;
      Var_48 = (Var_49 & Var_51);
      Var_52 = (MR_Integer) 1;
      WT_21 = (MR_Integer) ((MR_Unsigned) Var_48 + (MR_Unsigned) Var_52);
      Var_55 = (MR_Integer) 8;
      Var_54 = (SL_20 >> Var_55);
      Var_56 = (MR_Integer) 3;
      Var_53 = (Var_54 & Var_56);
      Var_57 = (MR_Integer) 1;
      HT_22 = (MR_Integer) ((MR_Unsigned) Var_53 + (MR_Unsigned) Var_57);
      Var_60 = (MR_Integer) 511;
      Var_59 = (Y0_19 & Var_60);
      Var_61 = (MR_Integer) 128;
      Var_58 = (MR_Integer) ((MR_Unsigned) Var_59 - (MR_Unsigned) Var_61);
      DY_23 = (MR_Integer) ((MR_Unsigned) Y_11 - (MR_Unsigned) Var_58);
      Var_62 = (MR_Integer) 0;
      succeeded = (DY_23 >= Var_62);
      if (succeeded)
      {
        Var_64 = (MR_Integer) 8;
        Var_63 = (MR_Integer) ((MR_Unsigned) HT_22 * (MR_Unsigned) Var_64);
        succeeded = (DY_23 < Var_63);
      }
      if (succeeded)
      {
        MR_Integer Var_65 = (MR_Integer) 1;
        MR_Integer Var_66;
        MR_Integer Var_67;
        MR_Integer Var_68;
        MR_Integer Var_69;

        C_24 = (MR_Integer) ((MR_Unsigned) Count_13 + (MR_Unsigned) Var_65);
        Var_67 = (MR_Integer) 8;
        Var_66 = (MR_Integer) ((MR_Unsigned) WT_21 * (MR_Unsigned) Var_67);
        N_25 = (MR_Integer) ((MR_Unsigned) Dots_14 + (MR_Unsigned) Var_66);
        Var_69 = (MR_Integer) 4;
        Var_68 = (Limit_16 / Var_69);
        succeeded = (C_24 > Var_68);
        if (succeeded)
        {
          MR_Integer St_26;
          MR_Integer Var_70 = (MR_Integer) 28;
          MR_Integer Var_72;
          MR_Integer Var_73;
          MR_Integer Var_75;

          mercury_drive__rd_4_p_0(Var_70, &St_26);
          Var_72 = (MR_Integer) 28;
          Var_75 = (MR_Integer) 64;
          Var_73 = (St_26 | Var_75);
          mercury_drive__wr_4_p_0(Var_72, Var_73);
        }
        else
        {
          succeeded = (Dots_14 < W_12);
          if (succeeded)
          {
            MR_Integer T_27;
            MR_Integer X0_28;
            MR_Integer X_29;
            MR_Integer TY_30;
            MR_Integer Var_76;
            MR_Integer Var_78 = (MR_Integer) 4;
            MR_Integer Var_79;
            MR_Integer Var_81;
            MR_Integer Var_82;
            MR_Integer Var_83;
            MR_Integer Var_84;
            MR_Integer Var_91;
            MR_Integer Var_92;
            MR_Integer Var_94;
            MR_Integer Var_95;
            MR_Integer Var_85;
            MR_Integer Var_86;

            Var_76 = (MR_Integer) ((MR_Unsigned) Base_18 + (MR_Unsigned) Var_78);
            mercury_drive__vrword_4_p_0(Var_76, &T_27);
            Var_81 = (MR_Integer) 6;
            Var_79 = (MR_Integer) ((MR_Unsigned) Base_18 + (MR_Unsigned) Var_81);
            mercury_drive__vrword_4_p_0(Var_79, &X0_28);
            Var_83 = (MR_Integer) 511;
            Var_82 = (X0_28 & Var_83);
            Var_84 = (MR_Integer) 128;
            X_29 = (MR_Integer) ((MR_Unsigned) Var_82 - (MR_Unsigned) Var_84);
            Var_86 = (MR_Integer) 4096;
            Var_85 = (T_27 & Var_86);
            succeeded = (Var_85 == (MR_Integer) 0);
            if (succeeded)
              TY_30 = DY_23;
            else
            {
              MR_Integer Var_87;
              MR_Integer Var_88;
              MR_Integer Var_89 = (MR_Integer) 8;
              MR_Integer Var_90;

              Var_88 = (MR_Integer) ((MR_Unsigned) HT_22 * (MR_Unsigned) Var_89);
              Var_90 = (MR_Integer) 1;
              Var_87 = (MR_Integer) ((MR_Unsigned) Var_88 - (MR_Unsigned) Var_90);
              TY_30 = (MR_Integer) ((MR_Unsigned) Var_87 - (MR_Unsigned) DY_23);
            }
            Var_91 = (MR_Integer) 0;
            Var_95 = (MR_Integer) ((MR_Unsigned) X_29 + (MR_Unsigned) W_12);
            Var_94 = (MR_Integer) ((MR_Unsigned) Var_95 - (MR_Unsigned) Dots_14);
            Var_92 = mercury__int__min_2_f_0(W_12, Var_94);
            mercury_drive__sprite_cols_10_p_0(Var_91, WT_21, HT_22, X_29, Y_11, Var_92, TY_30, T_27);
          }
        }
      }
      else
      {
        C_24 = Count_13;
        N_25 = Dots_14;
      }
      Var_96 = (MR_Integer) 127;
      Link_31 = (SL_20 & Var_96);
      succeeded = (Link_31 == (MR_Integer) 0);
      if (!(succeeded))
      {
        MR_Integer Var_97;
        MR_Integer Var_99 = (MR_Integer) 1;
        MR_Integer next_value_of_I_9;
        MR_Integer next_value_of_Seen_10;
        MR_Integer next_value_of_Count_13;
        MR_Integer next_value_of_Dots_14;

        Var_97 = (MR_Integer) ((MR_Unsigned) Seen_10 + (MR_Unsigned) Var_99);
        // direct tailcall eliminated
        ;
        next_value_of_I_9 = Link_31;
        next_value_of_Seen_10 = Var_97;
        next_value_of_Count_13 = C_24;
        next_value_of_Dots_14 = N_25;
        I_9 = next_value_of_I_9;
        Seen_10 = next_value_of_Seen_10;
        Count_13 = next_value_of_Count_13;
        Dots_14 = next_value_of_Dots_14;
        continue;
      }
    }
    break;
  }
}

static void MR_CALL 
mercury_drive__sprite_cols_10_p_0(
  MR_Integer I_11,
  MR_Integer WT_12,
  MR_Integer HT_13,
  MR_Integer X_14,
  MR_Integer Y_15,
  MR_Integer W_16,
  MR_Integer TY_17,
  MR_Integer T_18)
{
  while (MR_TRUE)
  {
    MR_bool succeeded = (I_11 < WT_12);

    // setup for model_det tailcalls optimized into a loop
    ;
    if (succeeded)
    {
      MR_Integer SX_20;
      MR_Integer Left_21;
      MR_Integer Right_22;
      MR_Integer Flip_23;
      MR_Integer Var_29;
      MR_Integer Var_30 = (MR_Integer) 8;
      MR_Integer Var_31;
      MR_Integer Var_32;
      MR_Integer Var_33;
      MR_Integer Var_34;
      MR_Integer Var_35;
      MR_Integer Var_36;
      MR_Integer Var_68;
      MR_Integer Var_70;
      MR_Integer next_value_of_I_11;

      Var_29 = (MR_Integer) ((MR_Unsigned) I_11 * (MR_Unsigned) Var_30);
      SX_20 = (MR_Integer) ((MR_Unsigned) X_14 + (MR_Unsigned) Var_29);
      Var_31 = (MR_Integer) 0;
      Var_33 = (MR_Integer) 0;
      Var_32 = (MR_Integer) ((MR_Unsigned) Var_33 - (MR_Unsigned) SX_20);
      Left_21 = mercury__int__max_2_f_0(Var_31, Var_32);
      Var_34 = (MR_Integer) 8;
      Var_35 = (MR_Integer) ((MR_Unsigned) W_16 - (MR_Unsigned) SX_20);
      Right_22 = mercury__int__min_2_f_0(Var_34, Var_35);
      Var_36 = (MR_Integer) 2048;
      Flip_23 = (T_18 & Var_36);
      succeeded = (Left_21 < Right_22);
      if (succeeded)
      {
        MR_Integer Col_24;
        MR_Integer A_25;
        MR_Integer Pr_26;
        MR_Integer Var_39;
        MR_Integer Var_40;
        MR_Integer Var_41;
        MR_Integer Var_42;
        MR_Integer Var_43;
        MR_Integer Var_44;
        MR_Integer Var_45;
        MR_Integer Var_46;
        MR_Integer Var_47;
        MR_Integer Var_48;
        MR_Integer Var_49;
        MR_Integer Var_50;
        MR_Integer Var_51;
        MR_Integer Var_54;
        MR_Integer Var_55;
        MR_Integer Var_56;
        MR_Integer Var_57;
        MR_Integer Var_58;
        MR_Integer Var_60;
        MR_Integer Var_61;
        MR_Integer Var_62;
        MR_Integer Var_63;
        MR_Integer Var_64;
        MR_Integer Var_65;
        MR_Integer Var_66;
        MR_Integer Var_67;
        MR_Integer Var_52;
        MR_Integer Var_53;

        succeeded = (Flip_23 == (MR_Integer) 0);
        if (succeeded)
          Col_24 = I_11;
        else
        {
          MR_Integer Var_37;
          MR_Integer Var_38 = (MR_Integer) 1;

          Var_37 = (MR_Integer) ((MR_Unsigned) WT_12 - (MR_Unsigned) Var_38);
          Col_24 = (MR_Integer) ((MR_Unsigned) Var_37 - (MR_Unsigned) I_11);
        }
        Var_43 = (MR_Integer) 2047;
        Var_42 = (T_18 & Var_43);
        Var_44 = (MR_Integer) ((MR_Unsigned) Col_24 * (MR_Unsigned) HT_13);
        Var_41 = (MR_Integer) ((MR_Unsigned) Var_42 + (MR_Unsigned) Var_44);
        Var_46 = (MR_Integer) 3;
        Var_45 = (TY_17 >> Var_46);
        Var_40 = (MR_Integer) ((MR_Unsigned) Var_41 + (MR_Unsigned) Var_45);
        Var_47 = (MR_Integer) 32;
        Var_39 = (MR_Integer) ((MR_Unsigned) Var_40 * (MR_Unsigned) Var_47);
        Var_50 = (MR_Integer) 7;
        Var_49 = (TY_17 & Var_50);
        Var_51 = (MR_Integer) 4;
        Var_48 = (MR_Integer) ((MR_Unsigned) Var_49 * (MR_Unsigned) Var_51);
        A_25 = (MR_Integer) ((MR_Unsigned) Var_39 + (MR_Unsigned) Var_48);
        Var_53 = (MR_Integer) 32768;
        Var_52 = (T_18 & Var_53);
        succeeded = (Var_52 == (MR_Integer) 0);
        if (succeeded)
          Pr_26 = (MR_Integer) 3;
        else
          Pr_26 = (MR_Integer) 6;
        Var_54 = (MR_Integer) 0;
        Var_55 = (MR_Integer) ((MR_Unsigned) Right_22 - (MR_Unsigned) Left_21);
        Var_62 = (MR_Integer) 320;
        Var_61 = (MR_Integer) ((MR_Unsigned) Y_15 * (MR_Unsigned) Var_62);
        Var_60 = (MR_Integer) ((MR_Unsigned) Var_61 + (MR_Unsigned) SX_20);
        Var_56 = (MR_Integer) ((MR_Unsigned) Var_60 + (MR_Unsigned) Left_21);
        Var_65 = (MR_Integer) 13;
        Var_64 = (T_18 >> Var_65);
        Var_66 = (MR_Integer) 3;
        Var_63 = (Var_64 & Var_66);
        Var_67 = (MR_Integer) 4;
        Var_57 = (Var_63 << Var_67);
        Var_58 = (MR_Integer) 1;
        mercury_drive__pal_pixels_11_p_0(Var_54, Var_55, Left_21, Var_56, A_25, Var_57, Flip_23, Pr_26, Var_58);
      }
      Var_70 = (MR_Integer) 1;
      Var_68 = (MR_Integer) ((MR_Unsigned) I_11 + (MR_Unsigned) Var_70);
      // direct tailcall eliminated
      ;
      next_value_of_I_11 = Var_68;
      I_11 = next_value_of_I_11;
      continue;
    }
    break;
  }
}

static void MR_CALL 
mercury_drive__tile_line_4_p_0(
  MR_Integer Y_5,
  MR_Integer W_6)
{
  {
    MR_bool succeeded;
    MR_Integer PS_8;
    MR_Integer NW_9;
    MR_Integer NH_10;
    MR_Integer HB_11;
    MR_Integer Mode_12;
    MR_Integer SC_13;
    MR_Integer HS_14;
    MR_Integer SA_15;
    MR_Integer SB_16;
    MR_Integer VA_17;
    MR_Integer VB_18;
    MR_Integer B_19;
    MR_Integer A_20;
    MR_Integer WH_21;
    MR_Integer WV_22;
    MR_Integer Var_26;
    MR_Integer Var_28;
    MR_Integer Var_29;
    MR_Integer Var_30;
    MR_Integer Var_31;
    MR_Integer Var_32;
    MR_Integer Var_34;
    MR_Integer Var_35;
    MR_Integer Var_36;
    MR_Integer Var_38;
    MR_Integer Var_39;
    MR_Integer Var_40;
    MR_Integer Var_41;
    MR_Integer Var_42;
    MR_Integer Var_43;
    MR_Integer Var_44;
    MR_Integer Var_45;
    MR_Integer Var_51;
    MR_Integer Var_53;
    MR_Integer Var_54;
    MR_Integer Var_56;
    MR_Integer Var_58;
    MR_Integer Var_59;
    MR_Integer Var_60;
    MR_Integer Var_62;
    MR_Integer Var_63;
    MR_Integer Var_64;
    MR_Integer Var_65;
    MR_Integer Var_66;
    MR_Integer Var_67;
    MR_Integer Var_68;
    MR_Integer Var_70;
    MR_Integer Var_71;
    MR_Integer Var_72;
    MR_Integer Var_73;
    MR_Integer Var_74;
    MR_Integer Var_76;
    MR_Integer Var_77;
    MR_Integer Var_78;
    MR_Integer Var_80;
    MR_Integer Var_81;
    MR_Integer Var_82;
    MR_Integer Var_84;
    MR_Integer Var_85;

    Var_28 = mercury_drive__vr_0_f_0();
    Var_29 = (MR_Integer) 16;
    Var_26 = (MR_Integer) ((MR_Unsigned) Var_28 + (MR_Unsigned) Var_29);
    mercury_drive__rd_4_p_0(Var_26, &PS_8);
    NW_9 = mercury_drive__table_dim_1_f_0(PS_8);
    Var_31 = (MR_Integer) 4;
    Var_30 = (PS_8 >> Var_31);
    NH_10 = mercury_drive__table_dim_1_f_0(Var_30);
    Var_34 = mercury_drive__vr_0_f_0();
    Var_35 = (MR_Integer) 13;
    Var_32 = (MR_Integer) ((MR_Unsigned) Var_34 + (MR_Unsigned) Var_35);
    mercury_drive__rd_4_p_0(Var_32, &HB_11);
    Var_38 = mercury_drive__vr_0_f_0();
    Var_39 = (MR_Integer) 11;
    Var_36 = (MR_Integer) ((MR_Unsigned) Var_38 + (MR_Unsigned) Var_39);
    mercury_drive__rd_4_p_0(Var_36, &Mode_12);
    Var_40 = (MR_Integer) 3;
    SC_13 = (Mode_12 & Var_40);
    Var_43 = (MR_Integer) 63;
    Var_42 = (HB_11 & Var_43);
    Var_44 = (MR_Integer) 10;
    Var_41 = (Var_42 << Var_44);
    succeeded = (SC_13 == (MR_Integer) 3);
    if (succeeded)
    {
      MR_Integer Var_46 = (MR_Integer) 4;

      Var_45 = (MR_Integer) ((MR_Unsigned) Var_46 * (MR_Unsigned) Y_5);
    }
    else
    {
      succeeded = (SC_13 == (MR_Integer) 2);
      if (succeeded)
      {
        MR_Integer Var_47 = (MR_Integer) 4;
        MR_Integer Var_48;
        MR_Integer Var_49 = (MR_Integer) 248;

        Var_48 = (Y_5 & Var_49);
        Var_45 = (MR_Integer) ((MR_Unsigned) Var_47 * (MR_Unsigned) Var_48);
      }
      else
        Var_45 = (MR_Integer) 0;
    }
    HS_14 = (MR_Integer) ((MR_Unsigned) Var_41 + (MR_Unsigned) Var_45);
    mercury_drive__vrword_4_p_0(HS_14, &SA_15);
    Var_53 = (MR_Integer) 2;
    Var_51 = (MR_Integer) ((MR_Unsigned) HS_14 + (MR_Unsigned) Var_53);
    mercury_drive__vrword_4_p_0(Var_51, &SB_16);
    Var_54 = mercury_drive__vsram_0_f_0();
    mercury_drive__rd_4_p_0(Var_54, &VA_17);
    Var_58 = mercury_drive__vsram_0_f_0();
    Var_59 = (MR_Integer) 1;
    Var_56 = (MR_Integer) ((MR_Unsigned) Var_58 + (MR_Unsigned) Var_59);
    mercury_drive__rd_4_p_0(Var_56, &VB_18);
    Var_62 = mercury_drive__vr_0_f_0();
    Var_63 = (MR_Integer) 4;
    Var_60 = (MR_Integer) ((MR_Unsigned) Var_62 + (MR_Unsigned) Var_63);
    mercury_drive__rd_4_p_0(Var_60, &B_19);
    Var_64 = (MR_Integer) 0;
    Var_70 = (MR_Integer) 0;
    Var_65 = (MR_Integer) ((MR_Unsigned) Var_70 - (MR_Unsigned) SB_16);
    Var_66 = (MR_Integer) ((MR_Unsigned) Y_5 + (MR_Unsigned) VB_18);
    Var_72 = (MR_Integer) 7;
    Var_71 = (B_19 & Var_72);
    Var_73 = (MR_Integer) 13;
    Var_67 = (Var_71 << Var_73);
    Var_68 = (MR_Integer) 1;
    mercury_drive__plane_line_11_p_0(Var_64, W_6, Y_5, Var_65, Var_66, NW_9, NH_10, Var_67, Var_68);
    Var_76 = mercury_drive__vr_0_f_0();
    Var_77 = (MR_Integer) 2;
    Var_74 = (MR_Integer) ((MR_Unsigned) Var_76 + (MR_Unsigned) Var_77);
    mercury_drive__rd_4_p_0(Var_74, &A_20);
    Var_80 = mercury_drive__vr_0_f_0();
    Var_81 = (MR_Integer) 17;
    Var_78 = (MR_Integer) ((MR_Unsigned) Var_80 + (MR_Unsigned) Var_81);
    mercury_drive__rd_4_p_0(Var_78, &WH_21);
    Var_84 = mercury_drive__vr_0_f_0();
    Var_85 = (MR_Integer) 18;
    Var_82 = (MR_Integer) ((MR_Unsigned) Var_84 + (MR_Unsigned) Var_85);
    mercury_drive__rd_4_p_0(Var_82, &WV_22);
    {
      MR_Integer Var_92;
      MR_Integer Var_93 = (MR_Integer) 128;
      MR_Integer Var_94;
      MR_Integer Var_95;
      MR_Integer Var_96;
      MR_Integer Var_97;

      Var_92 = (WV_22 & Var_93);
      succeeded = (Var_92 == (MR_Integer) 0);
      if (succeeded)
      {
        Var_96 = (MR_Integer) 31;
        Var_95 = (WV_22 & Var_96);
        Var_97 = (MR_Integer) 8;
        Var_94 = (MR_Integer) ((MR_Unsigned) Var_95 * (MR_Unsigned) Var_97);
        succeeded = (Y_5 < Var_94);
      }
    }
    if (!(succeeded))
    {
      MR_Integer Var_88;
      MR_Integer Var_89;
      MR_Integer Var_90;
      MR_Integer Var_91;
      MR_Integer Var_86;
      MR_Integer Var_87 = (MR_Integer) 128;

      Var_86 = (WV_22 & Var_87);
      succeeded = (Var_86 != (MR_Integer) 0);
      if (succeeded)
      {
        Var_90 = (MR_Integer) 31;
        Var_89 = (WV_22 & Var_90);
        Var_91 = (MR_Integer) 8;
        Var_88 = (MR_Integer) ((MR_Unsigned) Var_89 * (MR_Unsigned) Var_91);
        succeeded = (Y_5 >= Var_88);
      }
    }
    if (succeeded)
    {
      MR_Integer Var_98 = (MR_Integer) 0;

      mercury_drive__window_line_6_p_0(Var_98, W_6, Y_5, W_6);
    }
    else
    {
      MR_Integer Cut_23;
      MR_Integer Var_101;
      MR_Integer Var_102;
      MR_Integer Var_103 = (MR_Integer) 31;
      MR_Integer Var_104;
      MR_Integer Var_105;
      MR_Integer Var_106;

      Var_102 = (WH_21 & Var_103);
      Var_104 = (MR_Integer) 16;
      Var_101 = (MR_Integer) ((MR_Unsigned) Var_102 * (MR_Unsigned) Var_104);
      Cut_23 = mercury__int__min_2_f_0(W_6, Var_101);
      Var_106 = (MR_Integer) 128;
      Var_105 = (WH_21 & Var_106);
      succeeded = (Var_105 == (MR_Integer) 0);
      if (succeeded)
      {
        MR_Integer Var_107 = (MR_Integer) 0;
        MR_Integer Var_109;
        MR_Integer Var_110;
        MR_Integer Var_111;
        MR_Integer Var_112;
        MR_Integer Var_114;
        MR_Integer Var_115;
        MR_Integer Var_116;
        MR_Integer Var_117;

        mercury_drive__window_line_6_p_0(Var_107, Cut_23, Y_5, W_6);
        Var_114 = (MR_Integer) 0;
        Var_109 = (MR_Integer) ((MR_Unsigned) Var_114 - (MR_Unsigned) SA_15);
        Var_110 = (MR_Integer) ((MR_Unsigned) Y_5 + (MR_Unsigned) VA_17);
        Var_116 = (MR_Integer) 56;
        Var_115 = (A_20 & Var_116);
        Var_117 = (MR_Integer) 10;
        Var_111 = (Var_115 << Var_117);
        Var_112 = (MR_Integer) 2;
        mercury_drive__plane_line_11_p_0(Cut_23, W_6, Y_5, Var_109, Var_110, NW_9, NH_10, Var_111, Var_112);
      }
      else
      {
        MR_Integer Var_118 = (MR_Integer) 0;
        MR_Integer Var_119;
        MR_Integer Var_120;
        MR_Integer Var_121;
        MR_Integer Var_122;
        MR_Integer Var_124 = (MR_Integer) 0;
        MR_Integer Var_125;
        MR_Integer Var_126;
        MR_Integer Var_127;

        Var_119 = (MR_Integer) ((MR_Unsigned) Var_124 - (MR_Unsigned) SA_15);
        Var_120 = (MR_Integer) ((MR_Unsigned) Y_5 + (MR_Unsigned) VA_17);
        Var_126 = (MR_Integer) 56;
        Var_125 = (A_20 & Var_126);
        Var_127 = (MR_Integer) 10;
        Var_121 = (Var_125 << Var_127);
        Var_122 = (MR_Integer) 2;
        mercury_drive__plane_line_11_p_0(Var_118, Cut_23, Y_5, Var_119, Var_120, NW_9, NH_10, Var_121, Var_122);
        mercury_drive__window_line_6_p_0(Cut_23, W_6, Y_5, W_6);
      }
    }
  }
}

static void MR_CALL 
mercury_drive__window_line_6_p_0(
  MR_Integer X_7,
  MR_Integer End_8,
  MR_Integer Y_9,
  MR_Integer W_10)
{
  {
    MR_bool succeeded;
    MR_Integer R_12;
    MR_Integer NW_13;
    MR_Integer Base_14;
    MR_Integer Var_17;
    MR_Integer Var_19 = (MR_Integer) 131712;
    MR_Integer Var_20 = (MR_Integer) 3;
    MR_Integer Var_27;
    MR_Integer Var_29;
    MR_Integer Var_30;

    Var_17 = (MR_Integer) ((MR_Unsigned) Var_19 + (MR_Unsigned) Var_20);
{
#define MR_PROC_LABEL mercury_drive__window_line_6_p_0

	MR_Integer I;
	MR_Integer V;
	MR_Word IO0;
	MR_Word IO;

	I = Var_17 ;
	IO0 = (MR_Word)(MR_Integer) 0 ;
		{
V = md_cells[(unsigned) I]; IO = IO0;

		;}
#undef MR_PROC_LABEL
	 R_12  = V;
}
    succeeded = (W_10 == (MR_Integer) 320);
    if (succeeded)
    {
      MR_Integer Var_21;
      MR_Integer Var_22;
      MR_Integer Var_23;

      NW_13 = (MR_Integer) 64;
      Var_22 = (MR_Integer) 60;
      Var_21 = (R_12 & Var_22);
      Var_23 = (MR_Integer) 10;
      Base_14 = (Var_21 << Var_23);
    }
    else
    {
      MR_Integer Var_24;
      MR_Integer Var_25;
      MR_Integer Var_26;

      NW_13 = (MR_Integer) 32;
      Var_25 = (MR_Integer) 62;
      Var_24 = (R_12 & Var_25);
      Var_26 = (MR_Integer) 10;
      Base_14 = (Var_24 << Var_26);
    }
    Var_27 = (MR_Integer) 0;
    Var_29 = (MR_Integer) 32;
    Var_30 = (MR_Integer) 2;
    mercury_drive__plane_line_11_p_0(X_7, End_8, Y_9, Var_27, Y_9, NW_13, Var_29, Base_14, Var_30);
  }
}

static void MR_CALL 
mercury_drive__plane_line_11_p_0(
  MR_Integer X_12,
  MR_Integer End_13,
  MR_Integer Y_14,
  MR_Integer Scroll_15,
  MR_Integer SY_16,
  MR_Integer NW_17,
  MR_Integer NH_18,
  MR_Integer Base_19,
  MR_Integer Order_20)
{
  while (MR_TRUE)
  {
    MR_bool succeeded = (X_12 < End_13);

    // setup for model_det tailcalls optimized into a loop
    ;
    if (succeeded)
    {
      MR_Integer SX_22 = (MR_Integer) ((MR_Unsigned) X_12 + (MR_Unsigned) Scroll_15);
      MR_Integer Col_23;
      MR_Integer Row_24;
      MR_Integer Tile_25;
      MR_Integer In_26;
      MR_Integer Width_27;
      MR_Integer TY_28;
      MR_Integer Addr_29;
      MR_Integer Pr_30;
      MR_Integer Var_33;
      MR_Integer Var_34 = (MR_Integer) 3;
      MR_Integer Var_35;
      MR_Integer Var_36;
      MR_Integer Var_37;
      MR_Integer Var_38;
      MR_Integer Var_39;
      MR_Integer Var_40;
      MR_Integer Var_41;
      MR_Integer Var_43;
      MR_Integer Var_44;
      MR_Integer Var_45;
      MR_Integer Var_46;
      MR_Integer Var_47;
      MR_Integer Var_48;
      MR_Integer Var_49;
      MR_Integer Var_50;
      MR_Integer Var_57;
      MR_Integer Var_58;
      MR_Integer Var_59;
      MR_Integer Var_60;
      MR_Integer Var_61;
      MR_Integer Var_62;
      MR_Integer Var_63;
      MR_Integer Var_66;
      MR_Integer Var_67;
      MR_Integer Var_68;
      MR_Integer Var_69;
      MR_Integer Var_70;
      MR_Integer Var_72;
      MR_Integer Var_73;
      MR_Integer Var_74;
      MR_Integer Var_75;
      MR_Integer Var_76;
      MR_Integer Var_77;
      MR_Integer Var_78;
      MR_Integer Var_79;
      MR_Integer Var_80;
      MR_Integer Var_51;
      MR_Integer Var_52;
      MR_Integer Var_64;
      MR_Integer Var_65;
      MR_Integer next_value_of_X_12;

      Var_33 = (SX_22 >> Var_34);
      Var_36 = (MR_Integer) 1;
      Var_35 = (MR_Integer) ((MR_Unsigned) NW_17 - (MR_Unsigned) Var_36);
      Col_23 = (Var_33 & Var_35);
      Var_38 = (MR_Integer) 3;
      Var_37 = (SY_16 >> Var_38);
      Var_40 = (MR_Integer) 1;
      Var_39 = (MR_Integer) ((MR_Unsigned) NH_18 - (MR_Unsigned) Var_40);
      Row_24 = (Var_37 & Var_39);
      Var_45 = (MR_Integer) ((MR_Unsigned) Row_24 * (MR_Unsigned) NW_17);
      Var_44 = (MR_Integer) ((MR_Unsigned) Var_45 + (MR_Unsigned) Col_23);
      Var_46 = (MR_Integer) 1;
      Var_43 = (Var_44 << Var_46);
      Var_41 = (MR_Integer) ((MR_Unsigned) Base_19 + (MR_Unsigned) Var_43);
      mercury_drive__vrword_4_p_0(Var_41, &Tile_25);
      Var_47 = (MR_Integer) 7;
      In_26 = (SX_22 & Var_47);
      Var_49 = (MR_Integer) 8;
      Var_48 = (MR_Integer) ((MR_Unsigned) Var_49 - (MR_Unsigned) In_26);
      Var_50 = (MR_Integer) ((MR_Unsigned) End_13 - (MR_Unsigned) X_12);
      Width_27 = mercury__int__min_2_f_0(Var_48, Var_50);
      Var_52 = (MR_Integer) 4096;
      Var_51 = (Tile_25 & Var_52);
      succeeded = (Var_51 == (MR_Integer) 0);
      if (succeeded)
      {
        MR_Integer Var_53 = (MR_Integer) 7;

        TY_28 = (SY_16 & Var_53);
      }
      else
      {
        MR_Integer Var_54 = (MR_Integer) 7;
        MR_Integer Var_55;
        MR_Integer Var_56 = (MR_Integer) 7;

        Var_55 = (SY_16 & Var_56);
        TY_28 = (MR_Integer) ((MR_Unsigned) Var_54 - (MR_Unsigned) Var_55);
      }
      Var_59 = (MR_Integer) 2047;
      Var_58 = (Tile_25 & Var_59);
      Var_60 = (MR_Integer) 5;
      Var_57 = (Var_58 << Var_60);
      Var_62 = (MR_Integer) 4;
      Var_61 = (MR_Integer) ((MR_Unsigned) TY_28 * (MR_Unsigned) Var_62);
      Addr_29 = (MR_Integer) ((MR_Unsigned) Var_57 + (MR_Unsigned) Var_61);
      Var_65 = (MR_Integer) 32768;
      Var_64 = (Tile_25 & Var_65);
      succeeded = (Var_64 == (MR_Integer) 0);
      if (succeeded)
        Var_63 = (MR_Integer) 0;
      else
        Var_63 = (MR_Integer) 3;
      Pr_30 = (MR_Integer) ((MR_Unsigned) Order_20 + (MR_Unsigned) Var_63);
      Var_66 = (MR_Integer) 0;
      Var_73 = (MR_Integer) 320;
      Var_72 = (MR_Integer) ((MR_Unsigned) Y_14 * (MR_Unsigned) Var_73);
      Var_67 = (MR_Integer) ((MR_Unsigned) Var_72 + (MR_Unsigned) X_12);
      Var_76 = (MR_Integer) 13;
      Var_75 = (Tile_25 >> Var_76);
      Var_77 = (MR_Integer) 3;
      Var_74 = (Var_75 & Var_77);
      Var_78 = (MR_Integer) 4;
      Var_68 = (Var_74 << Var_78);
      Var_79 = (MR_Integer) 2048;
      Var_69 = (Tile_25 & Var_79);
      Var_70 = (MR_Integer) 0;
      mercury_drive__pal_pixels_11_p_0(Var_66, Width_27, In_26, Var_67, Addr_29, Var_68, Var_69, Pr_30, Var_70);
      Var_80 = (MR_Integer) ((MR_Unsigned) X_12 + (MR_Unsigned) Width_27);
      // direct tailcall eliminated
      ;
      next_value_of_X_12 = Var_80;
      X_12 = next_value_of_X_12;
      continue;
    }
    break;
  }
}

static void MR_CALL 
mercury_drive__pal_pixels_11_p_0(
  MR_Integer I_12,
  MR_Integer Width_13,
  MR_Integer Start_14,
  MR_Integer Pix_15,
  MR_Integer Adr_16,
  MR_Integer Pal_17,
  MR_Integer Flip_18,
  MR_Integer Pr_19,
  MR_Integer Sp_20)
{
  while (MR_TRUE)
  {
    MR_bool succeeded = (I_12 < Width_13);

    // setup for model_det tailcalls optimized into a loop
    ;
    if (succeeded)
    {
      MR_Integer U_22;
      MR_Integer Pair_23;
      MR_Integer C_24;
      MR_Integer Var_34;
      MR_Integer Var_36;
      MR_Integer Var_37;
      MR_Integer Var_38;
      MR_Integer Var_39;
      MR_Integer Var_40;
      MR_Integer Var_41;
      MR_Integer Var_76;
      MR_Integer Var_78;
      MR_Integer Var_42;
      MR_Integer Var_43;
      MR_Integer next_value_of_I_12;

      succeeded = (Flip_18 == (MR_Integer) 0);
      if (succeeded)
        U_22 = (MR_Integer) ((MR_Unsigned) Start_14 + (MR_Unsigned) I_12);
      else
      {
        MR_Integer Var_32;
        MR_Integer Var_33 = (MR_Integer) 7;

        Var_32 = (MR_Integer) ((MR_Unsigned) Var_33 - (MR_Unsigned) Start_14);
        U_22 = (MR_Integer) ((MR_Unsigned) Var_32 - (MR_Unsigned) I_12);
      }
      Var_36 = (MR_Integer) 66048;
      Var_40 = (MR_Integer) 1;
      Var_39 = (U_22 >> Var_40);
      Var_38 = (MR_Integer) ((MR_Unsigned) Adr_16 + (MR_Unsigned) Var_39);
      Var_41 = (MR_Integer) 65535;
      Var_37 = (Var_38 & Var_41);
      Var_34 = (MR_Integer) ((MR_Unsigned) Var_36 + (MR_Unsigned) Var_37);
{
#define MR_PROC_LABEL mercury_drive__pal_pixels_11_p_0

	MR_Integer I;
	MR_Integer V;
	MR_Word IO0;
	MR_Word IO;

	I = Var_34 ;
	IO0 = (MR_Word)(MR_Integer) 0 ;
		{
V = md_cells[(unsigned) I]; IO = IO0;

		;}
#undef MR_PROC_LABEL
	 Pair_23  = V;
}
      Var_43 = (MR_Integer) 1;
      Var_42 = (U_22 & Var_43);
      succeeded = (Var_42 == (MR_Integer) 0);
      if (succeeded)
      {
        MR_Integer Var_44 = (MR_Integer) 4;

        C_24 = (Pair_23 >> Var_44);
      }
      else
      {
        MR_Integer Var_45 = (MR_Integer) 15;

        C_24 = (Pair_23 & Var_45);
      }
      succeeded = (C_24 != (MR_Integer) 0);
      if (succeeded)
      {
        MR_Integer P_25 = (MR_Integer) ((MR_Unsigned) Pix_15 + (MR_Unsigned) I_12);
        MR_Integer Prev_26;
        MR_Integer Var_46;
        MR_Integer Var_48 = (MR_Integer) 221184;
        MR_Integer Var_49;
        MR_Integer Var_50;

        Var_46 = (MR_Integer) ((MR_Unsigned) Var_48 + (MR_Unsigned) P_25);
{
#define MR_PROC_LABEL mercury_drive__pal_pixels_11_p_0

	MR_Integer I;
	MR_Integer V;
	MR_Word IO0;
	MR_Word IO;

	I = Var_46 ;
	IO0 = (MR_Word)(MR_Integer) 0 ;
		{
V = md_cells[(unsigned) I]; IO = IO0;

		;}
#undef MR_PROC_LABEL
	 Prev_26  = V;
}
        succeeded = (Sp_20 == (MR_Integer) 1);
        if (succeeded)
        {
          Var_50 = (MR_Integer) 128;
          Var_49 = (Prev_26 & Var_50);
          succeeded = (Var_49 != (MR_Integer) 0);
        }
        if (succeeded)
        {
          MR_Integer Status_27;
          MR_Integer Var_51 = (MR_Integer) 28;
          MR_Integer Var_53;
          MR_Integer Var_54;
          MR_Integer Var_56;

{
#define MR_PROC_LABEL mercury_drive__pal_pixels_11_p_0

	MR_Integer I;
	MR_Integer V;
	MR_Word IO0;
	MR_Word IO;

	I = Var_51 ;
	IO0 = (MR_Word)(MR_Integer) 0 ;
		{
V = md_cells[(unsigned) I]; IO = IO0;

		;}
#undef MR_PROC_LABEL
	 Status_27  = V;
}
          Var_53 = (MR_Integer) 28;
          Var_56 = (MR_Integer) 32;
          Var_54 = (Status_27 | Var_56);
{
#define MR_PROC_LABEL mercury_drive__pal_pixels_11_p_0

	MR_Integer I;
	MR_Integer V;
	MR_Word IO0;
	MR_Word IO;

	I = Var_53 ;
	V = Var_54 ;
	IO0 = (MR_Word)(MR_Integer) 0 ;
		{
md_cells[(unsigned) I] = (unsigned) V; IO = IO0;

		;}
#undef MR_PROC_LABEL
}
        }
        else
        {
          MR_Integer Mark_28;
          MR_Integer Var_57;
          MR_Integer Var_58;

          succeeded = (Sp_20 == (MR_Integer) 1);
          if (succeeded)
            Mark_28 = (MR_Integer) 128;
          else
            Mark_28 = (MR_Integer) 0;
          Var_58 = (MR_Integer) 7;
          Var_57 = (Prev_26 & Var_58);
          succeeded = (Pr_19 >= Var_57);
          if (succeeded)
          {
            MR_Integer RGB_29;
            MR_Integer Var_59;
            MR_Integer Var_61;
            MR_Integer Var_62 = (MR_Integer) 131840;
            MR_Integer Var_63;
            MR_Integer Var_64;
            MR_Integer Var_66;
            MR_Integer Var_67;
            MR_Integer Var_68;
            MR_Integer Var_69;
            MR_Integer Var_71;

            Var_61 = (MR_Integer) ((MR_Unsigned) Var_62 + (MR_Unsigned) Pal_17);
            Var_59 = (MR_Integer) ((MR_Unsigned) Var_61 + (MR_Unsigned) C_24);
{
#define MR_PROC_LABEL mercury_drive__pal_pixels_11_p_0

	MR_Integer I;
	MR_Integer V;
	MR_Word IO0;
	MR_Word IO;

	I = Var_59 ;
	IO0 = (MR_Word)(MR_Integer) 0 ;
		{
V = md_cells[(unsigned) I]; IO = IO0;

		;}
#undef MR_PROC_LABEL
	 RGB_29  = V;
}
            Var_66 = (MR_Integer) 147456;
            Var_63 = (MR_Integer) ((MR_Unsigned) Var_66 + (MR_Unsigned) P_25);
            Var_67 = (MR_Integer) 4278190080;
            Var_64 = (RGB_29 | Var_67);
{
#define MR_PROC_LABEL mercury_drive__pal_pixels_11_p_0

	MR_Integer I;
	MR_Integer V;
	MR_Word IO0;
	MR_Word IO;

	I = Var_63 ;
	V = Var_64 ;
	IO0 = (MR_Word)(MR_Integer) 0 ;
		{
md_cells[(unsigned) I] = (unsigned) V; IO = IO0;

		;}
#undef MR_PROC_LABEL
}
            Var_71 = (MR_Integer) 221184;
            Var_68 = (MR_Integer) ((MR_Unsigned) Var_71 + (MR_Unsigned) P_25);
            Var_69 = (Pr_19 | Mark_28);
{
#define MR_PROC_LABEL mercury_drive__pal_pixels_11_p_0

	MR_Integer I;
	MR_Integer V;
	MR_Word IO0;
	MR_Word IO;

	I = Var_68 ;
	V = Var_69 ;
	IO0 = (MR_Word)(MR_Integer) 0 ;
		{
md_cells[(unsigned) I] = (unsigned) V; IO = IO0;

		;}
#undef MR_PROC_LABEL
}
          }
          else
          {
            MR_Integer Var_72;
            MR_Integer Var_73;
            MR_Integer Var_75 = (MR_Integer) 221184;

            Var_72 = (MR_Integer) ((MR_Unsigned) Var_75 + (MR_Unsigned) P_25);
            Var_73 = (Prev_26 | Mark_28);
{
#define MR_PROC_LABEL mercury_drive__pal_pixels_11_p_0

	MR_Integer I;
	MR_Integer V;
	MR_Word IO0;
	MR_Word IO;

	I = Var_72 ;
	V = Var_73 ;
	IO0 = (MR_Word)(MR_Integer) 0 ;
		{
md_cells[(unsigned) I] = (unsigned) V; IO = IO0;

		;}
#undef MR_PROC_LABEL
}
          }
        }
      }
      Var_78 = (MR_Integer) 1;
      Var_76 = (MR_Integer) ((MR_Unsigned) I_12 + (MR_Unsigned) Var_78);
      // direct tailcall eliminated
      ;
      next_value_of_I_12 = Var_76;
      I_12 = next_value_of_I_12;
      continue;
    }
    break;
  }
}

static MR_Integer MR_CALL 
mercury_drive__table_dim_1_f_0(
  MR_Integer V_3)
{
  {
    MR_bool succeeded;
    MR_Integer HeadVar__2_2;
    MR_Integer Var_4;
    MR_Integer Var_5 = (MR_Integer) 3;

    Var_4 = (V_3 & Var_5);
    succeeded = (Var_4 == (MR_Integer) 1);
    if (succeeded)
      HeadVar__2_2 = (MR_Integer) 64;
    else
    {
      MR_Integer Var_6;
      MR_Integer Var_7 = (MR_Integer) 3;

      Var_6 = (V_3 & Var_7);
      succeeded = (Var_6 == (MR_Integer) 3);
      if (succeeded)
        HeadVar__2_2 = (MR_Integer) 128;
      else
        HeadVar__2_2 = (MR_Integer) 32;
    }
    return HeadVar__2_2;
  }
}

static MR_Integer MR_CALL 
mercury_drive__vsram_0_f_0(void)
{
  {
    MR_Integer HeadVar__1_1 = (MR_Integer) 131648;

    return HeadVar__1_1;
  }
}

static void MR_CALL 
mercury_drive__fill_line_5_p_0(
  MR_Integer I_6,
  MR_Integer End_7,
  MR_Integer C_8)
{
  while (MR_TRUE)
  {
    MR_bool succeeded = (I_6 < End_7);

    // setup for model_det tailcalls optimized into a loop
    ;
    if (succeeded)
    {
      MR_Integer Var_12;
      MR_Integer Var_14 = (MR_Integer) 147456;
      MR_Integer Var_15;
      MR_Integer Var_16;
      MR_Integer Var_18;
      MR_Integer Var_19;
      MR_Integer Var_21;
      MR_Integer next_value_of_I_6;

      Var_12 = (MR_Integer) ((MR_Unsigned) Var_14 + (MR_Unsigned) I_6);
{
#define MR_PROC_LABEL mercury_drive__fill_line_5_p_0

	MR_Integer I;
	MR_Integer V;
	MR_Word IO0;
	MR_Word IO;

	I = Var_12 ;
	V = C_8 ;
	IO0 = (MR_Word)(MR_Integer) 0 ;
		{
md_cells[(unsigned) I] = (unsigned) V; IO = IO0;

		;}
#undef MR_PROC_LABEL
}
      Var_18 = (MR_Integer) 221184;
      Var_15 = (MR_Integer) ((MR_Unsigned) Var_18 + (MR_Unsigned) I_6);
      Var_16 = (MR_Integer) 0;
{
#define MR_PROC_LABEL mercury_drive__fill_line_5_p_0

	MR_Integer I;
	MR_Integer V;
	MR_Word IO0;
	MR_Word IO;

	I = Var_15 ;
	V = Var_16 ;
	IO0 = (MR_Word)(MR_Integer) 0 ;
		{
md_cells[(unsigned) I] = (unsigned) V; IO = IO0;

		;}
#undef MR_PROC_LABEL
}
      Var_21 = (MR_Integer) 1;
      Var_19 = (MR_Integer) ((MR_Unsigned) I_6 + (MR_Unsigned) Var_21);
      // direct tailcall eliminated
      ;
      next_value_of_I_6 = Var_19;
      I_6 = next_value_of_I_6;
      continue;
    }
    break;
  }
}

static MR_Integer MR_CALL 
mercury_drive__vr_0_f_0(void)
{
  {
    MR_Integer HeadVar__1_1 = (MR_Integer) 131712;

    return HeadVar__1_1;
  }
}

void MR_CALL 
mercury_drive__reset_2_p_0(void)
{
  {
    MR_bool succeeded;
    MR_Integer Hw_4;
    MR_Integer SP_5;
    MR_Integer PC_6;
    MR_Integer Var_9 = (MR_Integer) 0;
    MR_Integer Var_10;
    MR_Integer Var_12 = (MR_Integer) 294912;
    MR_Integer Var_13 = (MR_Integer) 1600;
    MR_Integer Var_14;
    MR_Integer Var_15;
    MR_Integer Var_17;
    MR_Integer Var_18;
    MR_Integer Var_19;
    MR_Integer Var_20;
    MR_Integer Var_22;
    MR_Integer Var_23;
    MR_Integer Var_24;
    MR_Integer Var_25;
    MR_Integer Var_26;
    MR_Integer Var_27;
    MR_Integer Var_29;
    MR_Integer Var_30;
    MR_Integer Var_31;
    MR_Integer Var_32;
    MR_Integer Var_34;
    MR_Integer Var_35;
    MR_Integer Var_36;
    MR_Integer Var_40;
    MR_Integer Var_41;
    MR_Integer Var_43;
    MR_Integer Var_44;
    MR_Integer Var_46;
    MR_Integer Var_48;
    MR_Integer Var_50;
    MR_Integer Var_51;
    MR_Integer Var_53;
    MR_Integer Var_54;
    MR_Integer Var_56;
    MR_Integer Var_57;
    MR_Integer Var_59;
    MR_Integer Var_60;
    MR_Integer Var_61;
    MR_Integer Var_62;
    MR_Integer Var_64;
    MR_Integer Var_65;
    MR_Integer Var_66;
    MR_Integer Var_67;
    MR_Integer Var_69;
    MR_Integer Var_70;
    MR_Integer Var_71;
    MR_Integer Var_72;
    MR_Integer Var_74;
    MR_Integer Var_75;
    MR_Integer Var_76;
    MR_Integer Var_77;
    MR_Integer Var_79;
    MR_Integer Var_80;
    MR_Integer Var_81;
    MR_Integer Var_82;
    MR_Integer Var_84;
    MR_Integer Var_85;
    MR_Integer Var_87;
    MR_Integer Var_88;
    MR_Integer Var_89;
    MR_Integer Var_91;
    MR_Integer Var_92;
    MR_Integer Var_93;

    Var_10 = (MR_Integer) ((MR_Unsigned) Var_12 + (MR_Unsigned) Var_13);
    mercury_drive__clear_4_p_0(Var_9, Var_10);
    Var_14 = (MR_Integer) 299008;
    Var_17 = (MR_Integer) 299008;
    Var_18 = (MR_Integer) 256;
    Var_15 = (MR_Integer) ((MR_Unsigned) Var_17 + (MR_Unsigned) Var_18);
    mercury_drive__clear_4_p_0(Var_14, Var_15);
    Var_22 = (MR_Integer) 0;
    Var_87 = (MR_Integer) 299264;
    Var_89 = (MR_Integer) 64;
    Var_88 = (MR_Integer) ((MR_Unsigned) Var_22 * (MR_Unsigned) Var_89);
    Var_19 = (MR_Integer) ((MR_Unsigned) Var_87 + (MR_Unsigned) Var_88);
    Var_24 = (MR_Integer) 0;
    Var_91 = (MR_Integer) 299264;
    Var_93 = (MR_Integer) 64;
    Var_92 = (MR_Integer) ((MR_Unsigned) Var_24 * (MR_Unsigned) Var_93);
    Var_23 = (MR_Integer) ((MR_Unsigned) Var_91 + (MR_Unsigned) Var_92);
    Var_25 = (MR_Integer) 128;
    Var_20 = (MR_Integer) ((MR_Unsigned) Var_23 + (MR_Unsigned) Var_25);
    mercury_drive__clear_4_p_0(Var_19, Var_20);
    Var_26 = (MR_Integer) 299392;
    Var_29 = (MR_Integer) 299392;
    Var_30 = (MR_Integer) 128;
    Var_27 = (MR_Integer) ((MR_Unsigned) Var_29 + (MR_Unsigned) Var_30);
    mercury_drive__clear_4_p_0(Var_26, Var_27);
    Var_31 = (MR_Integer) 299520;
    Var_34 = (MR_Integer) 299520;
    Var_35 = (MR_Integer) 512;
    Var_32 = (MR_Integer) ((MR_Unsigned) Var_34 + (MR_Unsigned) Var_35);
    mercury_drive__clear_4_p_0(Var_31, Var_32);
    Hw_4 = mercury_drive__detect_hw_0_f_0();
    Var_36 = (MR_Integer) 55;
{
#define MR_PROC_LABEL mercury_drive__reset_2_p_0

	MR_Integer I;
	MR_Integer V;
	MR_Word IO0;
	MR_Word IO;

	I = Var_36 ;
	V = Hw_4 ;
	IO0 = (MR_Word)(MR_Integer) 0 ;
		{
md_cells[(unsigned) I] = (unsigned) V; IO = IO0;

		;}
#undef MR_PROC_LABEL
}
    succeeded = (Hw_4 == (MR_Integer) 1);
    if (succeeded)
      mercury_drive__cd_reset_2_p_0();
    else
    {
      succeeded = (Hw_4 == (MR_Integer) 2);
      if (succeeded)
        mercury_drive__x32_reset_2_p_0();
    }
    Var_40 = (MR_Integer) 0;
    Var_41 = (MR_Integer) 4;
    mercury_drive__bus_read_5_p_0(Var_40, Var_41, &SP_5);
    Var_43 = (MR_Integer) 4;
    Var_44 = (MR_Integer) 4;
    mercury_drive__bus_read_5_p_0(Var_43, Var_44, &PC_6);
    Var_46 = (MR_Integer) 15;
{
#define MR_PROC_LABEL mercury_drive__reset_2_p_0

	MR_Integer I;
	MR_Integer V;
	MR_Word IO0;
	MR_Word IO;

	I = Var_46 ;
	V = SP_5 ;
	IO0 = (MR_Word)(MR_Integer) 0 ;
		{
md_cells[(unsigned) I] = (unsigned) V; IO = IO0;

		;}
#undef MR_PROC_LABEL
}
    Var_48 = (MR_Integer) 16;
{
#define MR_PROC_LABEL mercury_drive__reset_2_p_0

	MR_Integer I;
	MR_Integer V;
	MR_Word IO0;
	MR_Word IO;

	I = Var_48 ;
	V = PC_6 ;
	IO0 = (MR_Word)(MR_Integer) 0 ;
		{
md_cells[(unsigned) I] = (unsigned) V; IO = IO0;

		;}
#undef MR_PROC_LABEL
}
    Var_50 = (MR_Integer) 17;
    Var_51 = (MR_Integer) 9984;
{
#define MR_PROC_LABEL mercury_drive__reset_2_p_0

	MR_Integer I;
	MR_Integer V;
	MR_Word IO0;
	MR_Word IO;

	I = Var_50 ;
	V = Var_51 ;
	IO0 = (MR_Word)(MR_Integer) 0 ;
		{
md_cells[(unsigned) I] = (unsigned) V; IO = IO0;

		;}
#undef MR_PROC_LABEL
}
    Var_53 = (MR_Integer) 31;
    Var_54 = (MR_Integer) 64;
{
#define MR_PROC_LABEL mercury_drive__reset_2_p_0

	MR_Integer I;
	MR_Integer V;
	MR_Word IO0;
	MR_Word IO;

	I = Var_53 ;
	V = Var_54 ;
	IO0 = (MR_Word)(MR_Integer) 0 ;
		{
md_cells[(unsigned) I] = (unsigned) V; IO = IO0;

		;}
#undef MR_PROC_LABEL
}
    Var_59 = (MR_Integer) 131712;
    Var_60 = (MR_Integer) 15;
    Var_56 = (MR_Integer) ((MR_Unsigned) Var_59 + (MR_Unsigned) Var_60);
    Var_57 = (MR_Integer) 2;
{
#define MR_PROC_LABEL mercury_drive__reset_2_p_0

	MR_Integer I;
	MR_Integer V;
	MR_Word IO0;
	MR_Word IO;

	I = Var_56 ;
	V = Var_57 ;
	IO0 = (MR_Word)(MR_Integer) 0 ;
		{
md_cells[(unsigned) I] = (unsigned) V; IO = IO0;

		;}
#undef MR_PROC_LABEL
}
    Var_64 = (MR_Integer) 132096;
    Var_65 = (MR_Integer) 1;
    Var_61 = (MR_Integer) ((MR_Unsigned) Var_64 + (MR_Unsigned) Var_65);
    Var_62 = (MR_Integer) 15;
{
#define MR_PROC_LABEL mercury_drive__reset_2_p_0

	MR_Integer I;
	MR_Integer V;
	MR_Word IO0;
	MR_Word IO;

	I = Var_61 ;
	V = Var_62 ;
	IO0 = (MR_Word)(MR_Integer) 0 ;
		{
md_cells[(unsigned) I] = (unsigned) V; IO = IO0;

		;}
#undef MR_PROC_LABEL
}
    Var_69 = (MR_Integer) 132096;
    Var_70 = (MR_Integer) 3;
    Var_66 = (MR_Integer) ((MR_Unsigned) Var_69 + (MR_Unsigned) Var_70);
    Var_67 = (MR_Integer) 15;
{
#define MR_PROC_LABEL mercury_drive__reset_2_p_0

	MR_Integer I;
	MR_Integer V;
	MR_Word IO0;
	MR_Word IO;

	I = Var_66 ;
	V = Var_67 ;
	IO0 = (MR_Word)(MR_Integer) 0 ;
		{
md_cells[(unsigned) I] = (unsigned) V; IO = IO0;

		;}
#undef MR_PROC_LABEL
}
    Var_74 = (MR_Integer) 132096;
    Var_75 = (MR_Integer) 5;
    Var_71 = (MR_Integer) ((MR_Unsigned) Var_74 + (MR_Unsigned) Var_75);
    Var_72 = (MR_Integer) 15;
{
#define MR_PROC_LABEL mercury_drive__reset_2_p_0

	MR_Integer I;
	MR_Integer V;
	MR_Word IO0;
	MR_Word IO;

	I = Var_71 ;
	V = Var_72 ;
	IO0 = (MR_Word)(MR_Integer) 0 ;
		{
md_cells[(unsigned) I] = (unsigned) V; IO = IO0;

		;}
#undef MR_PROC_LABEL
}
    Var_79 = (MR_Integer) 132096;
    Var_80 = (MR_Integer) 7;
    Var_76 = (MR_Integer) ((MR_Unsigned) Var_79 + (MR_Unsigned) Var_80);
    Var_77 = (MR_Integer) 15;
{
#define MR_PROC_LABEL mercury_drive__reset_2_p_0

	MR_Integer I;
	MR_Integer V;
	MR_Word IO0;
	MR_Word IO;

	I = Var_76 ;
	V = Var_77 ;
	IO0 = (MR_Word)(MR_Integer) 0 ;
		{
md_cells[(unsigned) I] = (unsigned) V; IO = IO0;

		;}
#undef MR_PROC_LABEL
}
    Var_84 = (MR_Integer) 132096;
    Var_85 = (MR_Integer) 14;
    Var_81 = (MR_Integer) ((MR_Unsigned) Var_84 + (MR_Unsigned) Var_85);
    Var_82 = (MR_Integer) 32768;
{
#define MR_PROC_LABEL mercury_drive__reset_2_p_0

	MR_Integer I;
	MR_Integer V;
	MR_Word IO0;
	MR_Word IO;

	I = Var_81 ;
	V = Var_82 ;
	IO0 = (MR_Word)(MR_Integer) 0 ;
		{
md_cells[(unsigned) I] = (unsigned) V; IO = IO0;

		;}
#undef MR_PROC_LABEL
}
  }
}

static void MR_CALL 
mercury_drive__bus_read_5_p_0(
  MR_Integer A0_6,
  MR_Integer S_7,
  MR_Integer * V_8)
{
  {
    MR_bool succeeded;
    MR_Integer A_10;
    MR_Integer Var_27 = (MR_Integer) 16777215;

    A_10 = (A0_6 & Var_27);
    succeeded = (S_7 == (MR_Integer) 4);
    if (succeeded)
    {
      MR_Integer H_11;
      MR_Integer L_12;
      MR_Integer Var_28 = (MR_Integer) 2;
      MR_Integer Var_30;
      MR_Integer Var_31;
      MR_Integer Var_33;
      MR_Integer Var_34;
      MR_Integer Var_35;

      mercury_drive__bus_read_5_p_0(A_10, Var_28, &H_11);
      Var_33 = (MR_Integer) 2;
      Var_30 = (MR_Integer) ((MR_Unsigned) A_10 + (MR_Unsigned) Var_33);
      Var_31 = (MR_Integer) 2;
      mercury_drive__bus_read_5_p_0(Var_30, Var_31, &L_12);
      Var_35 = (MR_Integer) 16;
      Var_34 = (H_11 << Var_35);
      *V_8 = (Var_34 | L_12);
    }
    else
    {
      MR_Integer Hw_13;
      MR_Integer Var_36 = (MR_Integer) 55;
      MR_Integer Var_38;

      mercury_drive__rd_4_p_0(Var_36, &Hw_13);
      succeeded = (Hw_13 == (MR_Integer) 1);
      if (succeeded)
      {
        Var_38 = (MR_Integer) 4194304;
        succeeded = (A_10 < Var_38);
      }
      if (succeeded)
        mercury_drive__cd_main_read_5_p_0(A_10, S_7, V_8);
      else
      {
        MR_Integer Var_40;
        MR_Integer Var_41;

        succeeded = (Hw_13 == (MR_Integer) 1);
        if (succeeded)
        {
          Var_40 = (MR_Integer) 10559488;
          succeeded = (A_10 >= Var_40);
          if (succeeded)
          {
            Var_41 = (MR_Integer) 10559536;
            succeeded = (A_10 < Var_41);
          }
        }
        if (succeeded)
          mercury_drive__cd_ga_main_read_5_p_0(A_10, S_7, V_8);
        else
        {
          MR_Integer Var_43;
          MR_Integer Var_44;

          succeeded = (Hw_13 == (MR_Integer) 2);
          if (succeeded)
          {
            Var_43 = (MR_Integer) 8650752;
            succeeded = (A_10 >= Var_43);
            if (succeeded)
            {
              Var_44 = (MR_Integer) 9437184;
              succeeded = (A_10 < Var_44);
            }
          }
          if (succeeded)
            mercury_drive__x32_68k_read_mid_5_p_0(A_10, S_7, V_8);
          else
          {
            MR_Integer Var_46;
            MR_Integer Var_47;

            succeeded = (Hw_13 == (MR_Integer) 2);
            if (succeeded)
            {
              Var_46 = (MR_Integer) 9437184;
              succeeded = (A_10 >= Var_46);
              if (succeeded)
              {
                Var_47 = (MR_Integer) 10485760;
                succeeded = (A_10 < Var_47);
              }
            }
            if (succeeded)
            {
              MR_Integer Bk_14;
              MR_Integer Off_15;
              MR_Integer Var_48;
              MR_Integer Var_50;
              MR_Integer Var_51;
              MR_Integer Var_52;
              MR_Integer Var_53;
              MR_Integer Var_54;
              MR_Integer Var_55;
              MR_Integer Var_56;
              MR_Integer Var_57;

              Var_50 = mercury_drive__x32_0_f_0();
              Var_51 = (MR_Integer) 2;
              Var_48 = (MR_Integer) ((MR_Unsigned) Var_50 + (MR_Unsigned) Var_51);
              mercury_drive__rd_4_p_0(Var_48, &Bk_14);
              Var_54 = (MR_Integer) 3;
              Var_53 = (Bk_14 & Var_54);
              Var_55 = (MR_Integer) 20;
              Var_52 = (Var_53 << Var_55);
              Var_57 = (MR_Integer) 1048575;
              Var_56 = (A_10 & Var_57);
              Off_15 = (Var_52 | Var_56);
              succeeded = (S_7 == (MR_Integer) 1);
              if (succeeded)
                *V_8 = mercury_drive__cart_1_f_0(Off_15);
              else
                *V_8 = mercury_drive__cart16_1_f_0(Off_15);
            }
            else
            {
              MR_Integer Var_58;
              MR_Integer Var_59;

              succeeded = (Hw_13 == (MR_Integer) 2);
              if (succeeded)
              {
                Var_58 = (MR_Integer) 10563820;
                succeeded = (A_10 >= Var_58);
                if (succeeded)
                {
                  Var_59 = (MR_Integer) 10563824;
                  succeeded = (A_10 < Var_59);
                }
              }
              if (succeeded)
              {
                succeeded = (S_7 == (MR_Integer) 1);
                if (succeeded)
                {
                  MR_Integer Var_60;
                  MR_Integer Var_61 = (MR_Integer) 10563820;

                  Var_60 = (MR_Integer) ((MR_Unsigned) A_10 - (MR_Unsigned) Var_61);
                  *V_8 = mercury_drive__cart_mars_1_f_0(Var_60);
                }
                else
                {
                  MR_Integer Var_62;
                  MR_Integer Var_63;
                  MR_Integer Var_64;
                  MR_Integer Var_65 = (MR_Integer) 10563820;
                  MR_Integer Var_66;
                  MR_Integer Var_67;
                  MR_Integer Var_68;
                  MR_Integer Var_69;
                  MR_Integer Var_70;
                  MR_Integer Var_71;

                  Var_64 = (MR_Integer) ((MR_Unsigned) A_10 - (MR_Unsigned) Var_65);
                  Var_63 = mercury_drive__cart_mars_1_f_0(Var_64);
                  Var_66 = (MR_Integer) 8;
                  Var_62 = (Var_63 << Var_66);
                  Var_70 = (MR_Integer) 10563820;
                  Var_69 = (MR_Integer) ((MR_Unsigned) A_10 - (MR_Unsigned) Var_70);
                  Var_71 = (MR_Integer) 1;
                  Var_68 = (MR_Integer) ((MR_Unsigned) Var_69 + (MR_Unsigned) Var_71);
                  Var_67 = mercury_drive__cart_mars_1_f_0(Var_68);
                  *V_8 = (Var_62 | Var_67);
                }
              }
              else
              {
                MR_Integer Var_72;
                MR_Integer Var_73;

                succeeded = (Hw_13 == (MR_Integer) 2);
                if (succeeded)
                {
                  Var_72 = (MR_Integer) 10572032;
                  succeeded = (A_10 >= Var_72);
                  if (succeeded)
                  {
                    Var_73 = (MR_Integer) 10572800;
                    succeeded = (A_10 < Var_73);
                  }
                }
                if (succeeded)
                {
                  MR_Integer W_16;
                  MR_Integer Var_74;
                  MR_Integer Var_76;
                  MR_Integer Var_77 = (MR_Integer) 10571776;
                  MR_Integer Var_78;

                  Var_76 = (MR_Integer) ((MR_Unsigned) A_10 - (MR_Unsigned) Var_77);
                  Var_78 = (MR_Integer) 1022;
                  Var_74 = (Var_76 & Var_78);
                  mercury_drive__x32_reg_read16_4_p_0(Var_74, &W_16);
                  succeeded = (S_7 == (MR_Integer) 1);
                  if (succeeded)
                  {
                    MR_Integer Var_79;
                    MR_Integer Var_80 = (MR_Integer) 1;

                    Var_79 = (A_10 & Var_80);
                    succeeded = (Var_79 == (MR_Integer) 0);
                    if (succeeded)
                    {
                      MR_Integer Var_81 = (MR_Integer) 8;

                      *V_8 = (W_16 >> Var_81);
                    }
                    else
                    {
                      MR_Integer Var_82 = (MR_Integer) 255;

                      *V_8 = (W_16 & Var_82);
                    }
                  }
                  else
                    *V_8 = W_16;
                }
                else
                {
                  MR_Integer Var_83 = (MR_Integer) 4194304;

                  succeeded = (A_10 < Var_83);
                  if (succeeded)
                  {
                    succeeded = (S_7 == (MR_Integer) 1);
                    if (succeeded)
                      *V_8 = mercury_drive__cart_1_f_0(A_10);
                    else
                    {
                      MR_Integer Var_84;
                      MR_Integer Var_85;
                      MR_Integer Var_86;
                      MR_Integer Var_87;
                      MR_Integer Var_88;
                      MR_Integer Var_89;

                      Var_85 = mercury_drive__cart_1_f_0(A_10);
                      Var_86 = (MR_Integer) 8;
                      Var_84 = (Var_85 << Var_86);
                      Var_89 = (MR_Integer) 1;
                      Var_88 = (MR_Integer) ((MR_Unsigned) A_10 + (MR_Unsigned) Var_89);
                      Var_87 = mercury_drive__cart_1_f_0(Var_88);
                      *V_8 = (Var_84 | Var_87);
                    }
                  }
                  else
                  {
                    MR_Integer Var_90 = (MR_Integer) 14680064;

                    succeeded = (A_10 >= Var_90);
                    if (succeeded)
                    {
                      MR_Integer B_17;
                      MR_Integer Var_91;
                      MR_Integer Var_93;
                      MR_Integer Var_94;
                      MR_Integer Var_95;

                      Var_93 = mercury_drive__ram_0_f_0();
                      Var_95 = (MR_Integer) 65535;
                      Var_94 = (A_10 & Var_95);
                      Var_91 = (MR_Integer) ((MR_Unsigned) Var_93 + (MR_Unsigned) Var_94);
                      mercury_drive__rd_4_p_0(Var_91, &B_17);
                      succeeded = (S_7 == (MR_Integer) 1);
                      if (succeeded)
                        *V_8 = B_17;
                      else
                      {
                        MR_Integer C_18;
                        MR_Integer Var_96;
                        MR_Integer Var_98;
                        MR_Integer Var_99;
                        MR_Integer Var_100;
                        MR_Integer Var_101;
                        MR_Integer Var_102;
                        MR_Integer Var_103;
                        MR_Integer Var_104;

                        Var_98 = mercury_drive__ram_0_f_0();
                        Var_101 = (MR_Integer) 1;
                        Var_100 = (MR_Integer) ((MR_Unsigned) A_10 + (MR_Unsigned) Var_101);
                        Var_102 = (MR_Integer) 65535;
                        Var_99 = (Var_100 & Var_102);
                        Var_96 = (MR_Integer) ((MR_Unsigned) Var_98 + (MR_Unsigned) Var_99);
                        mercury_drive__rd_4_p_0(Var_96, &C_18);
                        Var_104 = (MR_Integer) 8;
                        Var_103 = (B_17 << Var_104);
                        *V_8 = (Var_103 | C_18);
                      }
                    }
                    else
                    {
                      MR_Integer Var_105 = (MR_Integer) 12582912;
                      MR_Integer Var_106;

                      succeeded = (A_10 >= Var_105);
                      if (succeeded)
                      {
                        Var_106 = (MR_Integer) 14680064;
                        succeeded = (A_10 < Var_106);
                      }
                      if (succeeded)
                      {
                        MR_Integer P_19;
                        MR_Integer Var_107 = (MR_Integer) 28;
                        MR_Integer W_157;

                        P_19 = (A_10 & Var_107);
                        succeeded = (P_19 == (MR_Integer) 4);
                        if (succeeded)
                        {
                          MR_Integer T_20;
                          MR_Integer Var_108 = (MR_Integer) 28;
                          MR_Integer Var_110;
                          MR_Integer Var_111;
                          MR_Integer Var_113;

                          mercury_drive__rd_4_p_0(Var_108, &T_20);
                          Var_110 = (MR_Integer) 26;
                          Var_111 = (MR_Integer) 0;
                          mercury_drive__wr_4_p_0(Var_110, Var_111);
                          Var_113 = (MR_Integer) 13312;
                          W_157 = (T_20 | Var_113);
                        }
                        else
                        {
                          succeeded = (P_19 == (MR_Integer) 0);
                          if (succeeded)
                            mercury_drive__vdp_read_3_p_0(&W_157);
                          else
                          {
                            succeeded = (P_19 == (MR_Integer) 8);
                            if (succeeded)
                            {
                              MR_Integer Y_21;
                              MR_Integer Var_115 = (MR_Integer) 33;
                              MR_Integer Var_117;
                              MR_Integer Var_118;
                              MR_Integer Var_119;

                              mercury_drive__rd_4_p_0(Var_115, &Y_21);
                              Var_118 = (MR_Integer) 255;
                              Var_117 = (Y_21 & Var_118);
                              Var_119 = (MR_Integer) 8;
                              W_157 = (Var_117 << Var_119);
                            }
                            else
                              W_157 = (MR_Integer) 65535;
                          }
                        }
                        succeeded = (S_7 == (MR_Integer) 1);
                        if (succeeded)
                        {
                          MR_Integer Var_120;
                          MR_Integer Var_121 = (MR_Integer) 1;

                          Var_120 = (A_10 & Var_121);
                          succeeded = (Var_120 == (MR_Integer) 0);
                          if (succeeded)
                          {
                            MR_Integer Var_122 = (MR_Integer) 8;

                            *V_8 = (W_157 >> Var_122);
                          }
                          else
                          {
                            MR_Integer Var_123 = (MR_Integer) 255;

                            *V_8 = (W_157 & Var_123);
                          }
                        }
                        else
                          *V_8 = W_157;
                      }
                      else
                      {
                        succeeded = (A_10 == (MR_Integer) 10551299);
                        if (succeeded)
                        {
                          MR_Integer O_22;
                          MR_Integer D_23;
                          MR_Integer Var_124 = (MR_Integer) 30;
                          MR_Integer Var_126;
                          MR_Integer Var_128;
                          MR_Integer Var_145;
                          MR_Integer Var_146;
                          MR_Integer Var_147;
                          MR_Integer B_158;
                          MR_Integer P_159;
                          MR_Integer Var_130;
                          MR_Integer Var_131;
                          MR_Integer Var_132;
                          MR_Integer Var_133;

                          mercury_drive__rd_4_p_0(Var_124, &B_158);
                          Var_126 = (MR_Integer) 31;
                          mercury_drive__rd_4_p_0(Var_126, &O_22);
                          Var_128 = (MR_Integer) 32;
                          mercury_drive__rd_4_p_0(Var_128, &D_23);
                          Var_132 = ~(D_23);
                          Var_131 = (O_22 | Var_132);
                          Var_133 = (MR_Integer) 64;
                          Var_130 = (Var_131 & Var_133);
                          succeeded = (Var_130 == (MR_Integer) 0);
                          if (succeeded)
                          {
                            MR_Integer Var_134;
                            MR_Integer Var_135;
                            MR_Integer Var_136 = (MR_Integer) 3;
                            MR_Integer Var_137;
                            MR_Integer Var_138;
                            MR_Integer Var_139;
                            MR_Integer Var_140;
                            MR_Integer Var_141;

                            Var_135 = (B_158 & Var_136);
                            Var_139 = (MR_Integer) 2;
                            Var_138 = (B_158 >> Var_139);
                            Var_140 = (MR_Integer) 48;
                            Var_137 = (Var_138 & Var_140);
                            Var_134 = (Var_135 | Var_137);
                            Var_141 = (MR_Integer) 51;
                            P_159 = (Var_134 ^ Var_141);
                          }
                          else
                          {
                            MR_Integer Var_142;
                            MR_Integer Var_143 = (MR_Integer) 63;
                            MR_Integer Var_144;

                            Var_142 = (B_158 & Var_143);
                            Var_144 = (MR_Integer) 63;
                            P_159 = (Var_142 ^ Var_144);
                          }
                          Var_146 = ~(D_23);
                          Var_145 = (P_159 & Var_146);
                          Var_147 = (O_22 & D_23);
                          *V_8 = (Var_145 | Var_147);
                        }
                        else
                        {
                          succeeded = (A_10 == (MR_Integer) 10551297);
                          if (succeeded)
                            *V_8 = (MR_Integer) 160;
                          else
                          {
                            MR_Integer Var_148 = (MR_Integer) 10485760;
                            MR_Integer Var_149;

                            succeeded = (A_10 >= Var_148);
                            if (succeeded)
                            {
                              Var_149 = (MR_Integer) 10493952;
                              succeeded = (A_10 < Var_149);
                            }
                            if (succeeded)
                            {
                              MR_Integer Var_150;
                              MR_Integer Var_152;
                              MR_Integer Var_153;
                              MR_Integer Var_154;

                              Var_152 = mercury_drive__zram_0_f_0();
                              Var_154 = (MR_Integer) 8191;
                              Var_153 = (A_10 & Var_154);
                              Var_150 = (MR_Integer) ((MR_Unsigned) Var_152 + (MR_Unsigned) Var_153);
                              mercury_drive__rd_4_p_0(Var_150, V_8);
                            }
                            else
                            {
                              succeeded = (A_10 == (MR_Integer) 10555648);
                              if (succeeded)
                              {
                                MR_Integer G_24;
                                MR_Integer Var_155 = (MR_Integer) 41;

                                mercury_drive__rd_4_p_0(Var_155, &G_24);
                                succeeded = (G_24 == (MR_Integer) 0);
                                if (succeeded)
                                {
                                  succeeded = (S_7 == (MR_Integer) 1);
                                  if (succeeded)
                                    *V_8 = (MR_Integer) 1;
                                  else
                                    *V_8 = (MR_Integer) 256;
                                }
                                else
                                  *V_8 = (MR_Integer) 0;
                              }
                              else
                                *V_8 = (MR_Integer) 0;
                            }
                          }
                        }
                      }
                    }
                  }
                }
              }
            }
          }
        }
      }
    }
  }
}

static void MR_CALL 
mercury_drive__x32_reg_read16_4_p_0(
  MR_Integer Off_5,
  MR_Integer * V_6)
{
  {
    MR_bool succeeded = (Off_5 == (MR_Integer) 256);

    if (succeeded)
    {
      MR_Integer Var_10;
      MR_Integer Var_12 = (MR_Integer) 299392;
      MR_Integer Var_13 = (MR_Integer) 0;

      Var_10 = (MR_Integer) ((MR_Unsigned) Var_12 + (MR_Unsigned) Var_13);
{
#define MR_PROC_LABEL mercury_drive__x32_reg_read16_4_p_0

	MR_Integer I;
	MR_Integer V;
	MR_Word IO0;
	MR_Word IO;

	I = Var_10 ;
	IO0 = (MR_Word)(MR_Integer) 0 ;
		{
V = md_cells[(unsigned) I]; IO = IO0;

		;}
#undef MR_PROC_LABEL
	 *V_6  = V;
}
    }
    else
    {
      succeeded = (Off_5 == (MR_Integer) 258);
      if (succeeded)
      {
        MR_Integer Var_14;
        MR_Integer Var_16 = (MR_Integer) 299392;
        MR_Integer Var_17 = (MR_Integer) 1;

        Var_14 = (MR_Integer) ((MR_Unsigned) Var_16 + (MR_Unsigned) Var_17);
{
#define MR_PROC_LABEL mercury_drive__x32_reg_read16_4_p_0

	MR_Integer I;
	MR_Integer V;
	MR_Word IO0;
	MR_Word IO;

	I = Var_14 ;
	IO0 = (MR_Word)(MR_Integer) 0 ;
		{
V = md_cells[(unsigned) I]; IO = IO0;

		;}
#undef MR_PROC_LABEL
	 *V_6  = V;
}
      }
      else
      {
        succeeded = (Off_5 == (MR_Integer) 260);
        if (succeeded)
        {
          MR_Integer Var_18;
          MR_Integer Var_20 = (MR_Integer) 299392;
          MR_Integer Var_21 = (MR_Integer) 2;

          Var_18 = (MR_Integer) ((MR_Unsigned) Var_20 + (MR_Unsigned) Var_21);
{
#define MR_PROC_LABEL mercury_drive__x32_reg_read16_4_p_0

	MR_Integer I;
	MR_Integer V;
	MR_Word IO0;
	MR_Word IO;

	I = Var_18 ;
	IO0 = (MR_Word)(MR_Integer) 0 ;
		{
V = md_cells[(unsigned) I]; IO = IO0;

		;}
#undef MR_PROC_LABEL
	 *V_6  = V;
}
        }
        else
        {
          MR_Integer Var_22 = (MR_Integer) 288;
          MR_Integer Var_23;

          succeeded = (Off_5 >= Var_22);
          if (succeeded)
          {
            Var_23 = (MR_Integer) 304;
            succeeded = (Off_5 < Var_23);
          }
          if (succeeded)
          {
            MR_Integer Var_24;
            MR_Integer Var_26;
            MR_Integer Var_27 = (MR_Integer) 299392;
            MR_Integer Var_28 = (MR_Integer) 8;
            MR_Integer Var_29;
            MR_Integer Var_30;
            MR_Integer Var_31;
            MR_Integer Var_32;

            Var_26 = (MR_Integer) ((MR_Unsigned) Var_27 + (MR_Unsigned) Var_28);
            Var_31 = (MR_Integer) 288;
            Var_30 = (MR_Integer) ((MR_Unsigned) Off_5 - (MR_Unsigned) Var_31);
            Var_32 = (MR_Integer) 1;
            Var_29 = (Var_30 >> Var_32);
            Var_24 = (MR_Integer) ((MR_Unsigned) Var_26 + (MR_Unsigned) Var_29);
{
#define MR_PROC_LABEL mercury_drive__x32_reg_read16_4_p_0

	MR_Integer I;
	MR_Integer V;
	MR_Word IO0;
	MR_Word IO;

	I = Var_24 ;
	IO0 = (MR_Word)(MR_Integer) 0 ;
		{
V = md_cells[(unsigned) I]; IO = IO0;

		;}
#undef MR_PROC_LABEL
	 *V_6  = V;
}
          }
          else
          {
            succeeded = (Off_5 == (MR_Integer) 304);
            if (succeeded)
            {
              MR_Integer Var_33;
              MR_Integer Var_35 = (MR_Integer) 299392;
              MR_Integer Var_36 = (MR_Integer) 32;

              Var_33 = (MR_Integer) ((MR_Unsigned) Var_35 + (MR_Unsigned) Var_36);
{
#define MR_PROC_LABEL mercury_drive__x32_reg_read16_4_p_0

	MR_Integer I;
	MR_Integer V;
	MR_Word IO0;
	MR_Word IO;

	I = Var_33 ;
	IO0 = (MR_Word)(MR_Integer) 0 ;
		{
V = md_cells[(unsigned) I]; IO = IO0;

		;}
#undef MR_PROC_LABEL
	 *V_6  = V;
}
            }
            else
            {
              succeeded = (Off_5 == (MR_Integer) 306);
              if (succeeded)
              {
                MR_Integer Var_37;
                MR_Integer Var_39 = (MR_Integer) 299392;
                MR_Integer Var_40 = (MR_Integer) 33;

                Var_37 = (MR_Integer) ((MR_Unsigned) Var_39 + (MR_Unsigned) Var_40);
{
#define MR_PROC_LABEL mercury_drive__x32_reg_read16_4_p_0

	MR_Integer I;
	MR_Integer V;
	MR_Word IO0;
	MR_Word IO;

	I = Var_37 ;
	IO0 = (MR_Word)(MR_Integer) 0 ;
		{
V = md_cells[(unsigned) I]; IO = IO0;

		;}
#undef MR_PROC_LABEL
	 *V_6  = V;
}
              }
              else
              {
                succeeded = (Off_5 == (MR_Integer) 384);
                if (succeeded)
                {
                  MR_Integer Var_41;
                  MR_Integer Var_43 = (MR_Integer) 299392;
                  MR_Integer Var_44 = (MR_Integer) 16;

                  Var_41 = (MR_Integer) ((MR_Unsigned) Var_43 + (MR_Unsigned) Var_44);
{
#define MR_PROC_LABEL mercury_drive__x32_reg_read16_4_p_0

	MR_Integer I;
	MR_Integer V;
	MR_Word IO0;
	MR_Word IO;

	I = Var_41 ;
	IO0 = (MR_Word)(MR_Integer) 0 ;
		{
V = md_cells[(unsigned) I]; IO = IO0;

		;}
#undef MR_PROC_LABEL
	 *V_6  = V;
}
                }
                else
                {
                  succeeded = (Off_5 == (MR_Integer) 386);
                  if (succeeded)
                  {
                    MR_Integer Var_45;
                    MR_Integer Var_47 = (MR_Integer) 299392;
                    MR_Integer Var_48 = (MR_Integer) 17;

                    Var_45 = (MR_Integer) ((MR_Unsigned) Var_47 + (MR_Unsigned) Var_48);
{
#define MR_PROC_LABEL mercury_drive__x32_reg_read16_4_p_0

	MR_Integer I;
	MR_Integer V;
	MR_Word IO0;
	MR_Word IO;

	I = Var_45 ;
	IO0 = (MR_Word)(MR_Integer) 0 ;
		{
V = md_cells[(unsigned) I]; IO = IO0;

		;}
#undef MR_PROC_LABEL
	 *V_6  = V;
}
                  }
                  else
                  {
                    succeeded = (Off_5 == (MR_Integer) 388);
                    if (succeeded)
                    {
                      MR_Integer Var_49;
                      MR_Integer Var_51 = (MR_Integer) 299392;
                      MR_Integer Var_52 = (MR_Integer) 18;

                      Var_49 = (MR_Integer) ((MR_Unsigned) Var_51 + (MR_Unsigned) Var_52);
{
#define MR_PROC_LABEL mercury_drive__x32_reg_read16_4_p_0

	MR_Integer I;
	MR_Integer V;
	MR_Word IO0;
	MR_Word IO;

	I = Var_49 ;
	IO0 = (MR_Word)(MR_Integer) 0 ;
		{
V = md_cells[(unsigned) I]; IO = IO0;

		;}
#undef MR_PROC_LABEL
	 *V_6  = V;
}
                    }
                    else
                    {
                      succeeded = (Off_5 == (MR_Integer) 390);
                      if (succeeded)
                      {
                        MR_Integer Var_53;
                        MR_Integer Var_55 = (MR_Integer) 299392;
                        MR_Integer Var_56 = (MR_Integer) 19;

                        Var_53 = (MR_Integer) ((MR_Unsigned) Var_55 + (MR_Unsigned) Var_56);
{
#define MR_PROC_LABEL mercury_drive__x32_reg_read16_4_p_0

	MR_Integer I;
	MR_Integer V;
	MR_Word IO0;
	MR_Word IO;

	I = Var_53 ;
	IO0 = (MR_Word)(MR_Integer) 0 ;
		{
V = md_cells[(unsigned) I]; IO = IO0;

		;}
#undef MR_PROC_LABEL
	 *V_6  = V;
}
                      }
                      else
                      {
                        succeeded = (Off_5 == (MR_Integer) 392);
                        if (succeeded)
                        {
                          MR_Integer Var_57;
                          MR_Integer Var_59 = (MR_Integer) 299392;
                          MR_Integer Var_60 = (MR_Integer) 20;

                          Var_57 = (MR_Integer) ((MR_Unsigned) Var_59 + (MR_Unsigned) Var_60);
{
#define MR_PROC_LABEL mercury_drive__x32_reg_read16_4_p_0

	MR_Integer I;
	MR_Integer V;
	MR_Word IO0;
	MR_Word IO;

	I = Var_57 ;
	IO0 = (MR_Word)(MR_Integer) 0 ;
		{
V = md_cells[(unsigned) I]; IO = IO0;

		;}
#undef MR_PROC_LABEL
	 *V_6  = V;
}
                        }
                        else
                        {
                          succeeded = (Off_5 == (MR_Integer) 394);
                          if (succeeded)
                          {
                            MR_Integer Var_61;
                            MR_Integer Var_63 = (MR_Integer) 299392;
                            MR_Integer Var_64 = (MR_Integer) 21;

                            Var_61 = (MR_Integer) ((MR_Unsigned) Var_63 + (MR_Unsigned) Var_64);
{
#define MR_PROC_LABEL mercury_drive__x32_reg_read16_4_p_0

	MR_Integer I;
	MR_Integer V;
	MR_Word IO0;
	MR_Word IO;

	I = Var_61 ;
	IO0 = (MR_Word)(MR_Integer) 0 ;
		{
V = md_cells[(unsigned) I]; IO = IO0;

		;}
#undef MR_PROC_LABEL
	 *V_6  = V;
}
                          }
                          else
                          {
                            MR_Integer Var_65 = (MR_Integer) 512;
                            MR_Integer Var_66;

                            succeeded = (Off_5 >= Var_65);
                            if (succeeded)
                            {
                              Var_66 = (MR_Integer) 1024;
                              succeeded = (Off_5 < Var_66);
                            }
                            if (succeeded)
                            {
                              MR_Integer Var_67;
                              MR_Integer Var_69 = (MR_Integer) 299520;
                              MR_Integer Var_70;
                              MR_Integer Var_71;
                              MR_Integer Var_72 = (MR_Integer) 512;
                              MR_Integer Var_73;

                              Var_71 = (MR_Integer) ((MR_Unsigned) Off_5 - (MR_Unsigned) Var_72);
                              Var_73 = (MR_Integer) 1;
                              Var_70 = (Var_71 >> Var_73);
                              Var_67 = (MR_Integer) ((MR_Unsigned) Var_69 + (MR_Unsigned) Var_70);
{
#define MR_PROC_LABEL mercury_drive__x32_reg_read16_4_p_0

	MR_Integer I;
	MR_Integer V;
	MR_Word IO0;
	MR_Word IO;

	I = Var_67 ;
	IO0 = (MR_Word)(MR_Integer) 0 ;
		{
V = md_cells[(unsigned) I]; IO = IO0;

		;}
#undef MR_PROC_LABEL
	 *V_6  = V;
}
                            }
                            else
                              *V_6 = (MR_Integer) 0;
                          }
                        }
                      }
                    }
                  }
                }
              }
            }
          }
        }
      }
    }
  }
}

static void MR_CALL 
mercury_drive__x32_68k_read_mid_5_p_0(
  MR_Integer A_6,
  MR_Integer S_7,
  MR_Integer * V_8)
{
  {
    MR_bool succeeded;
    MR_Integer Var_16 = (MR_Integer) 8912896;

    succeeded = (A_6 < Var_16);
    if (succeeded)
    {
      MR_Integer FC_10;
      MR_Integer DrawFB_11;
      MR_Integer Off_12;
      MR_Integer W_13;
      MR_Integer Var_17;
      MR_Integer Var_19 = (MR_Integer) 299392;
      MR_Integer Var_20 = (MR_Integer) 21;
      MR_Integer Var_21;
      MR_Integer Var_22;
      MR_Integer Var_23;
      MR_Integer Var_24;
      MR_Integer Var_25;
      MR_Integer Var_26;
      MR_Integer Var_27;
      MR_Integer Var_29;

      Var_17 = (MR_Integer) ((MR_Unsigned) Var_19 + (MR_Unsigned) Var_20);
{
#define MR_PROC_LABEL mercury_drive__x32_68k_read_mid_5_p_0

	MR_Integer I;
	MR_Integer V;
	MR_Word IO0;
	MR_Word IO;

	I = Var_17 ;
	IO0 = (MR_Word)(MR_Integer) 0 ;
		{
V = md_cells[(unsigned) I]; IO = IO0;

		;}
#undef MR_PROC_LABEL
	 FC_10  = V;
}
      Var_21 = (MR_Integer) 1;
      Var_23 = (MR_Integer) 1;
      Var_22 = (FC_10 & Var_23);
      DrawFB_11 = (MR_Integer) ((MR_Unsigned) Var_21 - (MR_Unsigned) Var_22);
      Var_25 = (MR_Integer) 131071;
      Var_24 = (A_6 & Var_25);
      Var_26 = (MR_Integer) 1;
      Off_12 = (Var_24 >> Var_26);
      succeeded = (DrawFB_11 == (MR_Integer) 0);
      if (succeeded)
        Var_29 = (MR_Integer) 565248;
      else
        Var_29 = (MR_Integer) 630784;
      Var_27 = (MR_Integer) ((MR_Unsigned) Var_29 + (MR_Unsigned) Off_12);
{
#define MR_PROC_LABEL mercury_drive__x32_68k_read_mid_5_p_0

	MR_Integer I;
	MR_Integer V;
	MR_Word IO0;
	MR_Word IO;

	I = Var_27 ;
	IO0 = (MR_Word)(MR_Integer) 0 ;
		{
V = md_cells[(unsigned) I]; IO = IO0;

		;}
#undef MR_PROC_LABEL
	 W_13  = V;
}
      succeeded = (S_7 == (MR_Integer) 1);
      if (succeeded)
      {
        MR_Integer Var_30;
        MR_Integer Var_31 = (MR_Integer) 1;

        Var_30 = (A_6 & Var_31);
        succeeded = (Var_30 == (MR_Integer) 0);
        if (succeeded)
        {
          MR_Integer Var_32 = (MR_Integer) 8;

          *V_8 = (W_13 >> Var_32);
        }
        else
        {
          MR_Integer Var_33 = (MR_Integer) 255;

          *V_8 = (W_13 & Var_33);
        }
      }
      else
        *V_8 = W_13;
    }
    else
    {
      MR_Integer Var_34 = (MR_Integer) 524287;
      MR_Integer Off_35 = (A_6 & Var_34);

      succeeded = (S_7 == (MR_Integer) 1);
      if (succeeded)
      {
{
#define MR_PROC_LABEL mercury_drive__x32_68k_read_mid_5_p_0

	MR_Integer I;
	MR_Integer V;

	I = Off_35 ;
		{
V = (unsigned long long) I < md_rom_size ? md_rom[(unsigned)I] : 255;

		;}
#undef MR_PROC_LABEL
	 *V_8  = V;
}
      }
      else
        *V_8 = mercury_drive__cart16_1_f_0(Off_35);
    }
  }
}

static void MR_CALL 
mercury_drive__cd_ga_main_read_5_p_0(
  MR_Integer A_6,
  MR_Integer S_7,
  MR_Integer * V_8)
{
  {
    MR_bool succeeded;
    MR_Integer Off_10;
    MR_Integer W_12;
    MR_Integer Var_17 = (MR_Integer) 62;

    Off_10 = (A_6 & Var_17);
    succeeded = (Off_10 == (MR_Integer) 0);
    if (succeeded)
    {
      MR_Integer R_11;
      MR_Integer Var_18;
      MR_Integer Var_20 = (MR_Integer) 299008;
      MR_Integer Var_21 = (MR_Integer) 60;
      MR_Integer Var_22;

      Var_18 = (MR_Integer) ((MR_Unsigned) Var_20 + (MR_Unsigned) Var_21);
{
#define MR_PROC_LABEL mercury_drive__cd_ga_main_read_5_p_0

	MR_Integer I;
	MR_Integer V;
	MR_Word IO0;
	MR_Word IO;

	I = Var_18 ;
	IO0 = (MR_Word)(MR_Integer) 0 ;
		{
V = md_cells[(unsigned) I]; IO = IO0;

		;}
#undef MR_PROC_LABEL
	 R_11  = V;
}
      Var_22 = (MR_Integer) 3;
      W_12 = (R_11 & Var_22);
    }
    else
    {
      succeeded = (Off_10 == (MR_Integer) 2);
      if (succeeded)
      {
        MR_Integer M_13;
        MR_Integer WP_14;
        MR_Integer Var_23;
        MR_Integer Var_25 = (MR_Integer) 299008;
        MR_Integer Var_26 = (MR_Integer) 61;
        MR_Integer Var_27;
        MR_Integer Var_29;
        MR_Integer Var_30;
        MR_Integer Var_31;
        MR_Integer Var_32;
        MR_Integer Var_33;
        MR_Integer Var_34;

        Var_23 = (MR_Integer) ((MR_Unsigned) Var_25 + (MR_Unsigned) Var_26);
{
#define MR_PROC_LABEL mercury_drive__cd_ga_main_read_5_p_0

	MR_Integer I;
	MR_Integer V;
	MR_Word IO0;
	MR_Word IO;

	I = Var_23 ;
	IO0 = (MR_Word)(MR_Integer) 0 ;
		{
V = md_cells[(unsigned) I]; IO = IO0;

		;}
#undef MR_PROC_LABEL
	 M_13  = V;
}
        Var_29 = (MR_Integer) 299008;
        Var_30 = (MR_Integer) 62;
        Var_27 = (MR_Integer) ((MR_Unsigned) Var_29 + (MR_Unsigned) Var_30);
{
#define MR_PROC_LABEL mercury_drive__cd_ga_main_read_5_p_0

	MR_Integer I;
	MR_Integer V;
	MR_Word IO0;
	MR_Word IO;

	I = Var_27 ;
	IO0 = (MR_Word)(MR_Integer) 0 ;
		{
V = md_cells[(unsigned) I]; IO = IO0;

		;}
#undef MR_PROC_LABEL
	 WP_14  = V;
}
        Var_32 = (MR_Integer) 8;
        Var_31 = (WP_14 << Var_32);
        Var_34 = (MR_Integer) 255;
        Var_33 = (M_13 & Var_34);
        W_12 = (Var_31 | Var_33);
      }
      else
      {
        succeeded = (Off_10 == (MR_Integer) 14);
        if (succeeded)
        {
          MR_Integer Var_35;
          MR_Integer Var_37 = (MR_Integer) 299008;
          MR_Integer Var_38 = (MR_Integer) 63;

          Var_35 = (MR_Integer) ((MR_Unsigned) Var_37 + (MR_Unsigned) Var_38);
{
#define MR_PROC_LABEL mercury_drive__cd_ga_main_read_5_p_0

	MR_Integer I;
	MR_Integer V;
	MR_Word IO0;
	MR_Word IO;

	I = Var_35 ;
	IO0 = (MR_Word)(MR_Integer) 0 ;
		{
V = md_cells[(unsigned) I]; IO = IO0;

		;}
#undef MR_PROC_LABEL
	 W_12  = V;
}
        }
        else
        {
          MR_Integer Var_39 = (MR_Integer) 16;
          MR_Integer Var_40;

          succeeded = (Off_10 >= Var_39);
          if (succeeded)
          {
            Var_40 = (MR_Integer) 32;
            succeeded = (Off_10 < Var_40);
          }
          if (succeeded)
          {
            MR_Integer Var_41;
            MR_Integer Var_43;
            MR_Integer Var_44 = (MR_Integer) 299008;
            MR_Integer Var_45 = (MR_Integer) 64;
            MR_Integer Var_46;
            MR_Integer Var_47;
            MR_Integer Var_48;
            MR_Integer Var_49;

            Var_43 = (MR_Integer) ((MR_Unsigned) Var_44 + (MR_Unsigned) Var_45);
            Var_48 = (MR_Integer) 16;
            Var_47 = (MR_Integer) ((MR_Unsigned) Off_10 - (MR_Unsigned) Var_48);
            Var_49 = (MR_Integer) 1;
            Var_46 = (Var_47 >> Var_49);
            Var_41 = (MR_Integer) ((MR_Unsigned) Var_43 + (MR_Unsigned) Var_46);
{
#define MR_PROC_LABEL mercury_drive__cd_ga_main_read_5_p_0

	MR_Integer I;
	MR_Integer V;
	MR_Word IO0;
	MR_Word IO;

	I = Var_41 ;
	IO0 = (MR_Word)(MR_Integer) 0 ;
		{
V = md_cells[(unsigned) I]; IO = IO0;

		;}
#undef MR_PROC_LABEL
	 W_12  = V;
}
          }
          else
          {
            MR_Integer Var_50 = (MR_Integer) 32;
            MR_Integer Var_51;

            succeeded = (Off_10 >= Var_50);
            if (succeeded)
            {
              Var_51 = (MR_Integer) 48;
              succeeded = (Off_10 < Var_51);
            }
            if (succeeded)
            {
              MR_Integer Var_52;
              MR_Integer Var_54;
              MR_Integer Var_55 = (MR_Integer) 299008;
              MR_Integer Var_56 = (MR_Integer) 72;
              MR_Integer Var_57;
              MR_Integer Var_58;
              MR_Integer Var_59;
              MR_Integer Var_60;

              Var_54 = (MR_Integer) ((MR_Unsigned) Var_55 + (MR_Unsigned) Var_56);
              Var_59 = (MR_Integer) 32;
              Var_58 = (MR_Integer) ((MR_Unsigned) Off_10 - (MR_Unsigned) Var_59);
              Var_60 = (MR_Integer) 1;
              Var_57 = (Var_58 >> Var_60);
              Var_52 = (MR_Integer) ((MR_Unsigned) Var_54 + (MR_Unsigned) Var_57);
{
#define MR_PROC_LABEL mercury_drive__cd_ga_main_read_5_p_0

	MR_Integer I;
	MR_Integer V;
	MR_Word IO0;
	MR_Word IO;

	I = Var_52 ;
	IO0 = (MR_Word)(MR_Integer) 0 ;
		{
V = md_cells[(unsigned) I]; IO = IO0;

		;}
#undef MR_PROC_LABEL
	 W_12  = V;
}
            }
            else
              W_12 = (MR_Integer) 0;
          }
        }
      }
    }
    succeeded = (S_7 == (MR_Integer) 1);
    if (succeeded)
    {
      MR_Integer Var_61;
      MR_Integer Var_62 = (MR_Integer) 1;

      Var_61 = (A_6 & Var_62);
      succeeded = (Var_61 == (MR_Integer) 0);
      if (succeeded)
      {
        MR_Integer Var_63 = (MR_Integer) 8;

        *V_8 = (W_12 >> Var_63);
      }
      else
      {
        MR_Integer Var_64 = (MR_Integer) 255;

        *V_8 = (W_12 & Var_64);
      }
    }
    else
      *V_8 = W_12;
  }
}

static void MR_CALL 
mercury_drive__cd_main_read_5_p_0(
  MR_Integer A_6,
  MR_Integer S_7,
  MR_Integer * V_8)
{
  {
    MR_bool succeeded;
    MR_Integer Var_23 = (MR_Integer) 131072;

    succeeded = (A_6 < Var_23);
    if (succeeded)
    {
      MR_Integer MOff_10;
      MR_Integer MLen_11;
      MR_Integer Var_24;
      MR_Integer Var_26;
      MR_Integer Var_27;
      MR_Integer Var_28;
      MR_Integer Var_30;
      MR_Integer Var_31;

      Var_26 = mercury_drive__cd_0_f_0();
      Var_27 = (MR_Integer) 88;
      Var_24 = (MR_Integer) ((MR_Unsigned) Var_26 + (MR_Unsigned) Var_27);
      mercury_drive__rd_4_p_0(Var_24, &MOff_10);
      Var_30 = mercury_drive__cd_0_f_0();
      Var_31 = (MR_Integer) 89;
      Var_28 = (MR_Integer) ((MR_Unsigned) Var_30 + (MR_Unsigned) Var_31);
      mercury_drive__rd_4_p_0(Var_28, &MLen_11);
      succeeded = (S_7 == (MR_Integer) 1);
      if (succeeded)
      {
        succeeded = (A_6 < MLen_11);
        if (succeeded)
        {
          MR_Integer Var_32 = (MR_Integer) ((MR_Unsigned) MOff_10 + (MR_Unsigned) A_6);

          *V_8 = mercury_drive__cart_1_f_0(Var_32);
        }
        else
          *V_8 = (MR_Integer) 255;
      }
      else
      {
        MR_Integer H_12;
        MR_Integer L_13;
        MR_Integer Var_39;
        MR_Integer Var_40;
        MR_Integer Var_34;
        MR_Integer Var_35;

        succeeded = (A_6 < MLen_11);
        if (succeeded)
        {
          MR_Integer Var_33 = (MR_Integer) ((MR_Unsigned) MOff_10 + (MR_Unsigned) A_6);

          H_12 = mercury_drive__cart_1_f_0(Var_33);
        }
        else
          H_12 = (MR_Integer) 255;
        Var_35 = (MR_Integer) 1;
        Var_34 = (MR_Integer) ((MR_Unsigned) A_6 + (MR_Unsigned) Var_35);
        succeeded = (Var_34 < MLen_11);
        if (succeeded)
        {
          MR_Integer Var_36;
          MR_Integer Var_37 = (MR_Integer) ((MR_Unsigned) MOff_10 + (MR_Unsigned) A_6);
          MR_Integer Var_38 = (MR_Integer) 1;

          Var_36 = (MR_Integer) ((MR_Unsigned) Var_37 + (MR_Unsigned) Var_38);
          L_13 = mercury_drive__cart_1_f_0(Var_36);
        }
        else
          L_13 = (MR_Integer) 255;
        Var_40 = (MR_Integer) 8;
        Var_39 = (H_12 << Var_40);
        *V_8 = (Var_39 | L_13);
      }
    }
    else
    {
      MR_Integer Var_41 = (MR_Integer) 131072;
      MR_Integer Var_42;

      succeeded = (A_6 >= Var_41);
      if (succeeded)
      {
        Var_42 = (MR_Integer) 262144;
        succeeded = (A_6 < Var_42);
      }
      if (succeeded)
      {
        MR_Integer Mem_14;
        MR_Integer Bk_15;
        MR_Integer Off_16;
        MR_Integer B_17;
        MR_Integer Var_43;
        MR_Integer Var_45;
        MR_Integer Var_46;
        MR_Integer Var_47;
        MR_Integer Var_48;
        MR_Integer Var_49;
        MR_Integer Var_50;
        MR_Integer Var_51;
        MR_Integer Var_52;
        MR_Integer Var_53;
        MR_Integer Var_54;
        MR_Integer Var_55;
        MR_Integer Var_56;
        MR_Integer Var_58;

        Var_45 = mercury_drive__cd_0_f_0();
        Var_46 = (MR_Integer) 61;
        Var_43 = (MR_Integer) ((MR_Unsigned) Var_45 + (MR_Unsigned) Var_46);
        mercury_drive__rd_4_p_0(Var_43, &Mem_14);
        Var_48 = (MR_Integer) 6;
        Var_47 = (Mem_14 >> Var_48);
        Var_49 = (MR_Integer) 3;
        Bk_15 = (Var_47 & Var_49);
        Var_52 = (MR_Integer) 17;
        Var_51 = (Bk_15 << Var_52);
        Var_54 = (MR_Integer) 131071;
        Var_53 = (A_6 & Var_54);
        Var_50 = (Var_51 | Var_53);
        Var_55 = (MR_Integer) 524287;
        Off_16 = (Var_50 & Var_55);
        Var_58 = mercury_drive__cd_prg_0_f_0();
        Var_56 = (MR_Integer) ((MR_Unsigned) Var_58 + (MR_Unsigned) Off_16);
        mercury_drive__rd_4_p_0(Var_56, &B_17);
        succeeded = (S_7 == (MR_Integer) 1);
        if (succeeded)
          *V_8 = B_17;
        else
        {
          MR_Integer C_18;
          MR_Integer Var_59;
          MR_Integer Var_61;
          MR_Integer Var_62;
          MR_Integer Var_63;
          MR_Integer Var_64;
          MR_Integer Var_65;
          MR_Integer Var_66;
          MR_Integer Var_67;

          Var_61 = mercury_drive__cd_prg_0_f_0();
          Var_64 = (MR_Integer) 1;
          Var_63 = (MR_Integer) ((MR_Unsigned) Off_16 + (MR_Unsigned) Var_64);
          Var_65 = (MR_Integer) 524287;
          Var_62 = (Var_63 & Var_65);
          Var_59 = (MR_Integer) ((MR_Unsigned) Var_61 + (MR_Unsigned) Var_62);
          mercury_drive__rd_4_p_0(Var_59, &C_18);
          Var_67 = (MR_Integer) 8;
          Var_66 = (B_17 << Var_67);
          *V_8 = (Var_66 | C_18);
        }
      }
      else
      {
        MR_Integer Var_68 = (MR_Integer) 2097152;
        MR_Integer Var_69;

        succeeded = (A_6 >= Var_68);
        if (succeeded)
        {
          Var_69 = (MR_Integer) 2359296;
          succeeded = (A_6 < Var_69);
        }
        if (succeeded)
        {
          MR_Integer Mode_19;
          MR_Integer Ret_20;
          MR_Integer Var_70;
          MR_Integer Var_72;
          MR_Integer Var_73;
          MR_Integer Var_74;
          MR_Integer Var_75;
          MR_Integer Var_76;
          MR_Integer Var_77;
          MR_Integer Var_85;
          MR_Integer Var_87;
          MR_Integer Mem_99;
          MR_Integer Off_100;
          MR_Integer B_101;

          Var_72 = mercury_drive__cd_0_f_0();
          Var_73 = (MR_Integer) 61;
          Var_70 = (MR_Integer) ((MR_Unsigned) Var_72 + (MR_Unsigned) Var_73);
          mercury_drive__rd_4_p_0(Var_70, &Mem_99);
          Var_75 = (MR_Integer) 2;
          Var_74 = (Mem_99 >> Var_75);
          Var_76 = (MR_Integer) 1;
          Mode_19 = (Var_74 & Var_76);
          Var_77 = (MR_Integer) 1;
          Ret_20 = (Mem_99 & Var_77);
          succeeded = (Mode_19 == (MR_Integer) 0);
          if (succeeded)
          {
            MR_Integer Var_78 = (MR_Integer) 262143;

            Off_100 = (A_6 & Var_78);
          }
          else
          {
            MR_Integer Var_79;
            MR_Integer Var_80;
            MR_Integer Var_81 = (MR_Integer) 1;
            MR_Integer Var_82;
            MR_Integer Var_83;
            MR_Integer Var_84;

            Var_80 = (MR_Integer) ((MR_Unsigned) Var_81 - (MR_Unsigned) Ret_20);
            Var_82 = (MR_Integer) 17;
            Var_79 = (Var_80 << Var_82);
            Var_84 = (MR_Integer) 131071;
            Var_83 = (A_6 & Var_84);
            Off_100 = (Var_79 | Var_83);
          }
          Var_87 = mercury_drive__cd_word_0_f_0();
          Var_85 = (MR_Integer) ((MR_Unsigned) Var_87 + (MR_Unsigned) Off_100);
          mercury_drive__rd_4_p_0(Var_85, &B_101);
          succeeded = (S_7 == (MR_Integer) 1);
          if (succeeded)
            *V_8 = B_101;
          else
          {
            MR_Integer Var_88;
            MR_Integer Var_90;
            MR_Integer Var_91;
            MR_Integer Var_92;
            MR_Integer Var_93;
            MR_Integer Var_94;
            MR_Integer Var_95;
            MR_Integer Var_96;
            MR_Integer C_97;

            Var_90 = mercury_drive__cd_word_0_f_0();
            Var_93 = (MR_Integer) 1;
            Var_92 = (MR_Integer) ((MR_Unsigned) Off_100 + (MR_Unsigned) Var_93);
            Var_94 = (MR_Integer) 262143;
            Var_91 = (Var_92 & Var_94);
            Var_88 = (MR_Integer) ((MR_Unsigned) Var_90 + (MR_Unsigned) Var_91);
            mercury_drive__rd_4_p_0(Var_88, &C_97);
            Var_96 = (MR_Integer) 8;
            Var_95 = (B_101 << Var_96);
            *V_8 = (Var_95 | C_97);
          }
        }
        else
          *V_8 = (MR_Integer) 65535;
      }
    }
  }
}

static MR_Integer MR_CALL 
mercury_drive__cd_word_0_f_0(void)
{
  {
    MR_Integer HeadVar__1_1 = (MR_Integer) 827392;

    return HeadVar__1_1;
  }
}

static MR_Integer MR_CALL 
mercury_drive__cd_prg_0_f_0(void)
{
  {
    MR_Integer HeadVar__1_1 = (MR_Integer) 303104;

    return HeadVar__1_1;
  }
}

static MR_Integer MR_CALL 
mercury_drive__cd_0_f_0(void)
{
  {
    MR_Integer HeadVar__1_1 = (MR_Integer) 299008;

    return HeadVar__1_1;
  }
}

static void MR_CALL 
mercury_drive__vdp_read_3_p_0(
  MR_Integer * V_4)
{
  {
    MR_bool succeeded;
    MR_Integer A_6;
    MR_Integer C_7;
    MR_Integer Var_10 = (MR_Integer) 24;
    MR_Integer Var_12;
    MR_Integer Var_14;
    MR_Integer Var_15;

{
#define MR_PROC_LABEL mercury_drive__vdp_read_3_p_0

	MR_Integer I;
	MR_Integer V;
	MR_Word IO0;
	MR_Word IO;

	I = Var_10 ;
	IO0 = (MR_Word)(MR_Integer) 0 ;
		{
V = md_cells[(unsigned) I]; IO = IO0;

		;}
#undef MR_PROC_LABEL
	 A_6  = V;
}
    Var_12 = (MR_Integer) 25;
{
#define MR_PROC_LABEL mercury_drive__vdp_read_3_p_0

	MR_Integer I;
	MR_Integer V;
	MR_Word IO0;
	MR_Word IO;

	I = Var_12 ;
	IO0 = (MR_Word)(MR_Integer) 0 ;
		{
V = md_cells[(unsigned) I]; IO = IO0;

		;}
#undef MR_PROC_LABEL
	 C_7  = V;
}
    Var_15 = (MR_Integer) 15;
    Var_14 = (C_7 & Var_15);
    succeeded = (Var_14 == (MR_Integer) 8);
    if (succeeded)
    {
      MR_Integer Var_16;
      MR_Integer Var_18 = (MR_Integer) 131584;
      MR_Integer Var_19;
      MR_Integer Var_20;
      MR_Integer Var_21 = (MR_Integer) 1;
      MR_Integer Var_22;

      Var_20 = (A_6 >> Var_21);
      Var_22 = (MR_Integer) 63;
      Var_19 = (Var_20 & Var_22);
      Var_16 = (MR_Integer) ((MR_Unsigned) Var_18 + (MR_Unsigned) Var_19);
{
#define MR_PROC_LABEL mercury_drive__vdp_read_3_p_0

	MR_Integer I;
	MR_Integer V;
	MR_Word IO0;
	MR_Word IO;

	I = Var_16 ;
	IO0 = (MR_Word)(MR_Integer) 0 ;
		{
V = md_cells[(unsigned) I]; IO = IO0;

		;}
#undef MR_PROC_LABEL
	 *V_4  = V;
}
    }
    else
    {
      MR_Integer Var_23;
      MR_Integer Var_24 = (MR_Integer) 15;

      Var_23 = (C_7 & Var_24);
      succeeded = (Var_23 == (MR_Integer) 4);
      if (succeeded)
      {
        MR_Integer Var_25;
        MR_Integer Var_27 = (MR_Integer) 131648;
        MR_Integer Var_28;
        MR_Integer Var_29;
        MR_Integer Var_30 = (MR_Integer) 1;
        MR_Integer Var_31;

        Var_29 = (A_6 >> Var_30);
        Var_31 = (MR_Integer) 63;
        Var_28 = (Var_29 & Var_31);
        Var_25 = (MR_Integer) ((MR_Unsigned) Var_27 + (MR_Unsigned) Var_28);
{
#define MR_PROC_LABEL mercury_drive__vdp_read_3_p_0

	MR_Integer I;
	MR_Integer V;
	MR_Word IO0;
	MR_Word IO;

	I = Var_25 ;
	IO0 = (MR_Word)(MR_Integer) 0 ;
		{
V = md_cells[(unsigned) I]; IO = IO0;

		;}
#undef MR_PROC_LABEL
	 *V_4  = V;
}
      }
      else
        mercury_drive__vrword_4_p_0(A_6, V_4);
    }
    mercury_drive__vdp_advance_3_p_0(A_6);
  }
}

static void MR_CALL 
mercury_drive__vdp_advance_3_p_0(
  MR_Integer A_4)
{
  {
    MR_Integer N_6;
    MR_Integer Var_9;
    MR_Integer Var_11 = (MR_Integer) 131712;
    MR_Integer Var_12 = (MR_Integer) 15;
    MR_Integer Var_13;
    MR_Integer Var_14;
    MR_Integer Var_16;
    MR_Integer Var_17;

    Var_9 = (MR_Integer) ((MR_Unsigned) Var_11 + (MR_Unsigned) Var_12);
{
#define MR_PROC_LABEL mercury_drive__vdp_advance_3_p_0

	MR_Integer I;
	MR_Integer V;
	MR_Word IO0;
	MR_Word IO;

	I = Var_9 ;
	IO0 = (MR_Word)(MR_Integer) 0 ;
		{
V = md_cells[(unsigned) I]; IO = IO0;

		;}
#undef MR_PROC_LABEL
	 N_6  = V;
}
    Var_13 = (MR_Integer) 24;
    Var_16 = (MR_Integer) ((MR_Unsigned) A_4 + (MR_Unsigned) N_6);
    Var_17 = (MR_Integer) 65535;
    Var_14 = (Var_16 & Var_17);
{
#define MR_PROC_LABEL mercury_drive__vdp_advance_3_p_0

	MR_Integer I;
	MR_Integer V;
	MR_Word IO0;
	MR_Word IO;

	I = Var_13 ;
	V = Var_14 ;
	IO0 = (MR_Word)(MR_Integer) 0 ;
		{
md_cells[(unsigned) I] = (unsigned) V; IO = IO0;

		;}
#undef MR_PROC_LABEL
}
  }
}

static void MR_CALL 
mercury_drive__vrword_4_p_0(
  MR_Integer A_5,
  MR_Integer * V_6)
{
  {
    MR_Integer H_8;
    MR_Integer L_9;
    MR_Integer Var_12;
    MR_Integer Var_14 = (MR_Integer) 66048;
    MR_Integer Var_15;
    MR_Integer Var_16 = (MR_Integer) 65535;
    MR_Integer Var_17;
    MR_Integer Var_19;
    MR_Integer Var_20;
    MR_Integer Var_21;
    MR_Integer Var_22;
    MR_Integer Var_23;
    MR_Integer Var_24;
    MR_Integer Var_25;

    Var_15 = (A_5 & Var_16);
    Var_12 = (MR_Integer) ((MR_Unsigned) Var_14 + (MR_Unsigned) Var_15);
{
#define MR_PROC_LABEL mercury_drive__vrword_4_p_0

	MR_Integer I;
	MR_Integer V;
	MR_Word IO0;
	MR_Word IO;

	I = Var_12 ;
	IO0 = (MR_Word)(MR_Integer) 0 ;
		{
V = md_cells[(unsigned) I]; IO = IO0;

		;}
#undef MR_PROC_LABEL
	 H_8  = V;
}
    Var_19 = (MR_Integer) 66048;
    Var_22 = (MR_Integer) 1;
    Var_21 = (MR_Integer) ((MR_Unsigned) A_5 + (MR_Unsigned) Var_22);
    Var_23 = (MR_Integer) 65535;
    Var_20 = (Var_21 & Var_23);
    Var_17 = (MR_Integer) ((MR_Unsigned) Var_19 + (MR_Unsigned) Var_20);
{
#define MR_PROC_LABEL mercury_drive__vrword_4_p_0

	MR_Integer I;
	MR_Integer V;
	MR_Word IO0;
	MR_Word IO;

	I = Var_17 ;
	IO0 = (MR_Word)(MR_Integer) 0 ;
		{
V = md_cells[(unsigned) I]; IO = IO0;

		;}
#undef MR_PROC_LABEL
	 L_9  = V;
}
    Var_25 = (MR_Integer) 8;
    Var_24 = (H_8 << Var_25);
    *V_6 = (Var_24 | L_9);
  }
}

static MR_Integer MR_CALL 
mercury_drive__cart_mars_1_f_0(
  MR_Integer I_3)
{
  {
    MR_bool succeeded = (I_3 == (MR_Integer) 0);
    MR_Integer HeadVar__2_2;

    if (succeeded)
      HeadVar__2_2 = (MR_Integer) 77;
    else
    {
      succeeded = (I_3 == (MR_Integer) 1);
      if (succeeded)
        HeadVar__2_2 = (MR_Integer) 65;
      else
      {
        succeeded = (I_3 == (MR_Integer) 2);
        if (succeeded)
          HeadVar__2_2 = (MR_Integer) 82;
        else
          HeadVar__2_2 = (MR_Integer) 83;
      }
    }
    return HeadVar__2_2;
  }
}

static MR_Integer MR_CALL 
mercury_drive__x32_0_f_0(void)
{
  {
    MR_Integer HeadVar__1_1 = (MR_Integer) 299392;

    return HeadVar__1_1;
  }
}

static MR_Integer MR_CALL 
mercury_drive__zram_0_f_0(void)
{
  {
    MR_Integer HeadVar__1_1 = (MR_Integer) 135168;

    return HeadVar__1_1;
  }
}

static MR_Integer MR_CALL 
mercury_drive__ram_0_f_0(void)
{
  {
    MR_Integer HeadVar__1_1 = (MR_Integer) 256;

    return HeadVar__1_1;
  }
}

static MR_Integer MR_CALL 
mercury_drive__cart_1_f_0(
  MR_Integer I_1)
{
  {
    MR_Integer V_2;

{
#define MR_PROC_LABEL mercury_drive__cart_1_f_0

	MR_Integer I;
	MR_Integer V;

	I = I_1 ;
		{
V = (unsigned long long) I < md_rom_size ? md_rom[(unsigned)I] : 255;

		;}
#undef MR_PROC_LABEL
	 V_2  = V;
}
    return V_2;
  }
}

static void MR_CALL 
mercury_drive__wr_4_p_0(
  MR_Integer I_1,
  MR_Integer V_2)
{
  {
{
#define MR_PROC_LABEL mercury_drive__wr_4_p_0

	MR_Integer I;
	MR_Integer V;
	MR_Word IO0;
	MR_Word IO;

	I = I_1 ;
	V = V_2 ;
	IO0 = (MR_Word)(MR_Integer) 0 ;
		{
md_cells[(unsigned) I] = (unsigned) V; IO = IO0;

		;}
#undef MR_PROC_LABEL
}
  }
}

static void MR_CALL 
mercury_drive__rd_4_p_0(
  MR_Integer I_1,
  MR_Integer * V_2)
{
  {
{
#define MR_PROC_LABEL mercury_drive__rd_4_p_0

	MR_Integer I;
	MR_Integer V;
	MR_Word IO0;
	MR_Word IO;

	I = I_1 ;
	IO0 = (MR_Word)(MR_Integer) 0 ;
		{
V = md_cells[(unsigned) I]; IO = IO0;

		;}
#undef MR_PROC_LABEL
	 *V_2  = V;
}
  }
}

static void MR_CALL 
mercury_drive__x32_reset_2_p_0(void)
{
  {
    MR_bool succeeded;
    MR_Integer Src_4;
    MR_Integer Dst_5;
    MR_Integer Size_6;
    MR_Integer MPC_7;
    MR_Integer SPC_8;
    MR_Integer MVBR_9;
    MR_Integer SVBR_10;
    MR_Integer Var_13;
    MR_Integer Var_14 = (MR_Integer) 980;
    MR_Integer Var_15;
    MR_Integer Var_16;
    MR_Integer Var_17;
    MR_Integer Var_18;
    MR_Integer Var_19;
    MR_Integer Var_20;
    MR_Integer Var_21;
    MR_Integer Var_22;
    MR_Integer Var_27;
    MR_Integer Var_28;
    MR_Integer Var_29;
    MR_Integer Var_30;
    MR_Integer Var_31;
    MR_Integer Var_32;
    MR_Integer Var_34;
    MR_Integer Var_35;
    MR_Integer Var_36;
    MR_Integer Var_37;
    MR_Integer Var_39;
    MR_Integer Var_40;
    MR_Integer Var_41;
    MR_Integer Var_42;
    MR_Integer Var_44;
    MR_Integer Var_45;
    MR_Integer Var_46;
    MR_Integer Var_47;
    MR_Integer Var_48;
    MR_Integer Var_50;
    MR_Integer Var_51;
    MR_Integer Var_52;
    MR_Integer Var_53;
    MR_Integer Var_54;
    MR_Integer Var_56;
    MR_Integer Var_57;
    MR_Integer Var_58;
    MR_Integer Var_59;
    MR_Integer Var_61;
    MR_Integer Var_62;
    MR_Integer Var_63;
    MR_Integer Var_64;
    MR_Integer Var_66;
    MR_Integer Var_67;
    MR_Integer Var_68;
    MR_Integer Var_69;
    MR_Integer Var_70;
    MR_Integer Var_72;
    MR_Integer Var_73;
    MR_Integer Var_74;
    MR_Integer Var_75;
    MR_Integer Var_76;
    MR_Integer Var_78;
    MR_Integer Var_79;
    MR_Integer Var_80;
    MR_Integer Var_81;
    MR_Integer Var_83;
    MR_Integer Var_84;
    MR_Integer Var_86;
    MR_Integer Var_87;
    MR_Integer Var_88;
    MR_Integer Var_90;
    MR_Integer Var_91;
    MR_Integer Var_92;
    MR_Integer Var_94;
    MR_Integer Var_95;
    MR_Integer Var_96;
    MR_Integer Var_23;

    Var_13 = mercury_drive__cart32_1_f_0(Var_14);
    Var_15 = (MR_Integer) 4194303;
    Src_4 = (Var_13 & Var_15);
    Var_17 = (MR_Integer) 984;
    Var_16 = mercury_drive__cart32_1_f_0(Var_17);
    Var_18 = (MR_Integer) 262143;
    Dst_5 = (Var_16 & Var_18);
    Var_20 = (MR_Integer) 988;
    Var_19 = mercury_drive__cart32_1_f_0(Var_20);
    Var_22 = (MR_Integer) 262144;
    Var_21 = (MR_Integer) ((MR_Unsigned) Var_22 - (MR_Unsigned) Dst_5);
    Size_6 = mercury__int__min_2_f_0(Var_19, Var_21);
    Var_23 = (MR_Integer) 0;
    succeeded = (Size_6 > Var_23);
    if (succeeded)
    {
      MR_Integer Var_24;
      MR_Integer Var_26 = (MR_Integer) 303104;

      Var_24 = (MR_Integer) ((MR_Unsigned) Var_26 + (MR_Unsigned) Dst_5);
      mercury_drive__copy_cart_to_cells_5_p_0(Src_4, Var_24, Size_6);
    }
    Var_27 = (MR_Integer) 992;
    MPC_7 = mercury_drive__cart32_1_f_0(Var_27);
    Var_28 = (MR_Integer) 996;
    SPC_8 = mercury_drive__cart32_1_f_0(Var_28);
    Var_29 = (MR_Integer) 1000;
    MVBR_9 = mercury_drive__cart32_1_f_0(Var_29);
    Var_30 = (MR_Integer) 1004;
    SVBR_10 = mercury_drive__cart32_1_f_0(Var_30);
    Var_35 = (MR_Integer) 0;
    Var_86 = (MR_Integer) 299264;
    Var_88 = (MR_Integer) 64;
    Var_87 = (MR_Integer) ((MR_Unsigned) Var_35 * (MR_Unsigned) Var_88);
    Var_34 = (MR_Integer) ((MR_Unsigned) Var_86 + (MR_Unsigned) Var_87);
    Var_36 = (MR_Integer) 15;
    Var_31 = (MR_Integer) ((MR_Unsigned) Var_34 + (MR_Unsigned) Var_36);
    Var_32 = (MR_Integer) 100925184;
{
#define MR_PROC_LABEL mercury_drive__x32_reset_2_p_0

	MR_Integer I;
	MR_Integer V;
	MR_Word IO0;
	MR_Word IO;

	I = Var_31 ;
	V = Var_32 ;
	IO0 = (MR_Word)(MR_Integer) 0 ;
		{
md_cells[(unsigned) I] = (unsigned) V; IO = IO0;

		;}
#undef MR_PROC_LABEL
}
    Var_40 = (MR_Integer) 0;
    Var_90 = (MR_Integer) 299264;
    Var_92 = (MR_Integer) 64;
    Var_91 = (MR_Integer) ((MR_Unsigned) Var_40 * (MR_Unsigned) Var_92);
    Var_39 = (MR_Integer) ((MR_Unsigned) Var_90 + (MR_Unsigned) Var_91);
    Var_41 = (MR_Integer) 16;
    Var_37 = (MR_Integer) ((MR_Unsigned) Var_39 + (MR_Unsigned) Var_41);
{
#define MR_PROC_LABEL mercury_drive__x32_reset_2_p_0

	MR_Integer I;
	MR_Integer V;
	MR_Word IO0;
	MR_Word IO;

	I = Var_37 ;
	V = MPC_7 ;
	IO0 = (MR_Word)(MR_Integer) 0 ;
		{
md_cells[(unsigned) I] = (unsigned) V; IO = IO0;

		;}
#undef MR_PROC_LABEL
}
    Var_45 = (MR_Integer) 0;
    Var_94 = (MR_Integer) 299264;
    Var_96 = (MR_Integer) 64;
    Var_95 = (MR_Integer) ((MR_Unsigned) Var_45 * (MR_Unsigned) Var_96);
    Var_44 = (MR_Integer) ((MR_Unsigned) Var_94 + (MR_Unsigned) Var_95);
    Var_46 = (MR_Integer) 19;
    Var_42 = (MR_Integer) ((MR_Unsigned) Var_44 + (MR_Unsigned) Var_46);
{
#define MR_PROC_LABEL mercury_drive__x32_reset_2_p_0

	MR_Integer I;
	MR_Integer V;
	MR_Word IO0;
	MR_Word IO;

	I = Var_42 ;
	V = MVBR_9 ;
	IO0 = (MR_Word)(MR_Integer) 0 ;
		{
md_cells[(unsigned) I] = (unsigned) V; IO = IO0;

		;}
#undef MR_PROC_LABEL
}
    Var_51 = (MR_Integer) 0;
    Var_50 = mercury_drive__sh_1_f_0(Var_51);
    Var_52 = (MR_Integer) 22;
    Var_47 = (MR_Integer) ((MR_Unsigned) Var_50 + (MR_Unsigned) Var_52);
    Var_48 = (MR_Integer) 240;
{
#define MR_PROC_LABEL mercury_drive__x32_reset_2_p_0

	MR_Integer I;
	MR_Integer V;
	MR_Word IO0;
	MR_Word IO;

	I = Var_47 ;
	V = Var_48 ;
	IO0 = (MR_Word)(MR_Integer) 0 ;
		{
md_cells[(unsigned) I] = (unsigned) V; IO = IO0;

		;}
#undef MR_PROC_LABEL
}
    Var_57 = (MR_Integer) 1;
    Var_56 = mercury_drive__sh_1_f_0(Var_57);
    Var_58 = (MR_Integer) 15;
    Var_53 = (MR_Integer) ((MR_Unsigned) Var_56 + (MR_Unsigned) Var_58);
    Var_54 = (MR_Integer) 100924928;
{
#define MR_PROC_LABEL mercury_drive__x32_reset_2_p_0

	MR_Integer I;
	MR_Integer V;
	MR_Word IO0;
	MR_Word IO;

	I = Var_53 ;
	V = Var_54 ;
	IO0 = (MR_Word)(MR_Integer) 0 ;
		{
md_cells[(unsigned) I] = (unsigned) V; IO = IO0;

		;}
#undef MR_PROC_LABEL
}
    Var_62 = (MR_Integer) 1;
    Var_61 = mercury_drive__sh_1_f_0(Var_62);
    Var_63 = (MR_Integer) 16;
    Var_59 = (MR_Integer) ((MR_Unsigned) Var_61 + (MR_Unsigned) Var_63);
{
#define MR_PROC_LABEL mercury_drive__x32_reset_2_p_0

	MR_Integer I;
	MR_Integer V;
	MR_Word IO0;
	MR_Word IO;

	I = Var_59 ;
	V = SPC_8 ;
	IO0 = (MR_Word)(MR_Integer) 0 ;
		{
md_cells[(unsigned) I] = (unsigned) V; IO = IO0;

		;}
#undef MR_PROC_LABEL
}
    Var_67 = (MR_Integer) 1;
    Var_66 = mercury_drive__sh_1_f_0(Var_67);
    Var_68 = (MR_Integer) 19;
    Var_64 = (MR_Integer) ((MR_Unsigned) Var_66 + (MR_Unsigned) Var_68);
{
#define MR_PROC_LABEL mercury_drive__x32_reset_2_p_0

	MR_Integer I;
	MR_Integer V;
	MR_Word IO0;
	MR_Word IO;

	I = Var_64 ;
	V = SVBR_10 ;
	IO0 = (MR_Word)(MR_Integer) 0 ;
		{
md_cells[(unsigned) I] = (unsigned) V; IO = IO0;

		;}
#undef MR_PROC_LABEL
}
    Var_73 = (MR_Integer) 1;
    Var_72 = mercury_drive__sh_1_f_0(Var_73);
    Var_74 = (MR_Integer) 22;
    Var_69 = (MR_Integer) ((MR_Unsigned) Var_72 + (MR_Unsigned) Var_74);
    Var_70 = (MR_Integer) 240;
{
#define MR_PROC_LABEL mercury_drive__x32_reset_2_p_0

	MR_Integer I;
	MR_Integer V;
	MR_Word IO0;
	MR_Word IO;

	I = Var_69 ;
	V = Var_70 ;
	IO0 = (MR_Word)(MR_Integer) 0 ;
		{
md_cells[(unsigned) I] = (unsigned) V; IO = IO0;

		;}
#undef MR_PROC_LABEL
}
    Var_78 = (MR_Integer) 299392;
    Var_79 = (MR_Integer) 0;
    Var_75 = (MR_Integer) ((MR_Unsigned) Var_78 + (MR_Unsigned) Var_79);
    Var_76 = (MR_Integer) 3;
{
#define MR_PROC_LABEL mercury_drive__x32_reset_2_p_0

	MR_Integer I;
	MR_Integer V;
	MR_Word IO0;
	MR_Word IO;

	I = Var_75 ;
	V = Var_76 ;
	IO0 = (MR_Word)(MR_Integer) 0 ;
		{
md_cells[(unsigned) I] = (unsigned) V; IO = IO0;

		;}
#undef MR_PROC_LABEL
}
    Var_83 = (MR_Integer) 299392;
    Var_84 = (MR_Integer) 33;
    Var_80 = (MR_Integer) ((MR_Unsigned) Var_83 + (MR_Unsigned) Var_84);
    Var_81 = (MR_Integer) 1024;
{
#define MR_PROC_LABEL mercury_drive__x32_reset_2_p_0

	MR_Integer I;
	MR_Integer V;
	MR_Word IO0;
	MR_Word IO;

	I = Var_80 ;
	V = Var_81 ;
	IO0 = (MR_Word)(MR_Integer) 0 ;
		{
md_cells[(unsigned) I] = (unsigned) V; IO = IO0;

		;}
#undef MR_PROC_LABEL
}
  }
}

static MR_Integer MR_CALL 
mercury_drive__sh_1_f_0(
  MR_Integer C_3)
{
  {
    MR_Integer HeadVar__2_2;
    MR_Integer Var_4 = (MR_Integer) 299264;
    MR_Integer Var_5;
    MR_Integer Var_6 = (MR_Integer) 64;

    Var_5 = (MR_Integer) ((MR_Unsigned) C_3 * (MR_Unsigned) Var_6);
    HeadVar__2_2 = (MR_Integer) ((MR_Unsigned) Var_4 + (MR_Unsigned) Var_5);
    return HeadVar__2_2;
  }
}

static void MR_CALL 
mercury_drive__cd_reset_2_p_0(void)
{
  {
    MR_bool succeeded;
    MR_Integer MainOff0_4;
    MR_Integer MainLen0_5;
    MR_Integer MainOff_6;
    MR_Integer MainLen_7;
    MR_Integer SpOff_8;
    MR_Integer SpLen_9;
    MR_Integer Var_12 = (MR_Integer) 48;
    MR_Integer Var_13;
    MR_Integer Var_15;
    MR_Integer Var_17;
    MR_Integer Var_18;
    MR_Integer Var_19;
    MR_Integer Var_21;
    MR_Integer Var_22;
    MR_Integer Var_23;
    MR_Integer Var_24;
    MR_Integer Var_25;
    MR_Integer Var_26;
    MR_Integer Var_30;
    MR_Integer Var_31;
    MR_Integer Var_33;
    MR_Integer Var_34;
    MR_Integer Var_35;
    MR_Integer Var_36;
    MR_Integer Var_38;
    MR_Integer Var_39;
    MR_Integer Var_40;
    MR_Integer Var_41;
    MR_Integer Var_43;
    MR_Integer Var_44;
    MR_Integer Var_45;
    MR_Integer Var_27;

    MainOff0_4 = mercury_drive__cart32_1_f_0(Var_12);
    Var_13 = (MR_Integer) 52;
    MainLen0_5 = mercury_drive__cart32_1_f_0(Var_13);
    succeeded = (MainOff0_4 == (MR_Integer) 0);
    if (succeeded)
      MainOff_6 = (MR_Integer) 2048;
    else
      MainOff_6 = MainOff0_4;
    succeeded = (MainLen0_5 == (MR_Integer) 0);
    if (succeeded)
      MainLen_7 = (MR_Integer) 30720;
    else
    {
      MR_Integer Var_14 = (MR_Integer) 524288;

      MainLen_7 = mercury__int__min_2_f_0(MainLen0_5, Var_14);
    }
    Var_17 = (MR_Integer) 299008;
    Var_18 = (MR_Integer) 88;
    Var_15 = (MR_Integer) ((MR_Unsigned) Var_17 + (MR_Unsigned) Var_18);
{
#define MR_PROC_LABEL mercury_drive__cd_reset_2_p_0

	MR_Integer I;
	MR_Integer V;
	MR_Word IO0;
	MR_Word IO;

	I = Var_15 ;
	V = MainOff_6 ;
	IO0 = (MR_Word)(MR_Integer) 0 ;
		{
md_cells[(unsigned) I] = (unsigned) V; IO = IO0;

		;}
#undef MR_PROC_LABEL
}
    Var_21 = (MR_Integer) 299008;
    Var_22 = (MR_Integer) 89;
    Var_19 = (MR_Integer) ((MR_Unsigned) Var_21 + (MR_Unsigned) Var_22);
{
#define MR_PROC_LABEL mercury_drive__cd_reset_2_p_0

	MR_Integer I;
	MR_Integer V;
	MR_Word IO0;
	MR_Word IO;

	I = Var_19 ;
	V = MainLen_7 ;
	IO0 = (MR_Word)(MR_Integer) 0 ;
		{
md_cells[(unsigned) I] = (unsigned) V; IO = IO0;

		;}
#undef MR_PROC_LABEL
}
    Var_23 = (MR_Integer) 64;
    SpOff_8 = mercury_drive__cart32_1_f_0(Var_23);
    Var_25 = (MR_Integer) 68;
    Var_24 = mercury_drive__cart32_1_f_0(Var_25);
    Var_26 = (MR_Integer) 524288;
    SpLen_9 = mercury__int__min_2_f_0(Var_24, Var_26);
    Var_27 = (MR_Integer) 0;
    succeeded = (SpLen_9 > Var_27);
    if (succeeded)
    {
      MR_Integer Var_28 = (MR_Integer) 303104;

      mercury_drive__copy_cart_to_cells_5_p_0(SpOff_8, Var_28, SpLen_9);
    }
    Var_33 = (MR_Integer) 299008;
    Var_34 = (MR_Integer) 60;
    Var_30 = (MR_Integer) ((MR_Unsigned) Var_33 + (MR_Unsigned) Var_34);
    Var_31 = (MR_Integer) 0;
{
#define MR_PROC_LABEL mercury_drive__cd_reset_2_p_0

	MR_Integer I;
	MR_Integer V;
	MR_Word IO0;
	MR_Word IO;

	I = Var_30 ;
	V = Var_31 ;
	IO0 = (MR_Word)(MR_Integer) 0 ;
		{
md_cells[(unsigned) I] = (unsigned) V; IO = IO0;

		;}
#undef MR_PROC_LABEL
}
    Var_38 = (MR_Integer) 299008;
    Var_39 = (MR_Integer) 61;
    Var_35 = (MR_Integer) ((MR_Unsigned) Var_38 + (MR_Unsigned) Var_39);
    Var_36 = (MR_Integer) 1;
{
#define MR_PROC_LABEL mercury_drive__cd_reset_2_p_0

	MR_Integer I;
	MR_Integer V;
	MR_Word IO0;
	MR_Word IO;

	I = Var_35 ;
	V = Var_36 ;
	IO0 = (MR_Word)(MR_Integer) 0 ;
		{
md_cells[(unsigned) I] = (unsigned) V; IO = IO0;

		;}
#undef MR_PROC_LABEL
}
    Var_43 = (MR_Integer) 299136;
    Var_44 = (MR_Integer) 1;
    Var_40 = (MR_Integer) ((MR_Unsigned) Var_43 + (MR_Unsigned) Var_44);
    Var_41 = (MR_Integer) 255;
{
#define MR_PROC_LABEL mercury_drive__cd_reset_2_p_0

	MR_Integer I;
	MR_Integer V;
	MR_Word IO0;
	MR_Word IO;

	I = Var_40 ;
	V = Var_41 ;
	IO0 = (MR_Word)(MR_Integer) 0 ;
		{
md_cells[(unsigned) I] = (unsigned) V; IO = IO0;

		;}
#undef MR_PROC_LABEL
}
    Var_45 = (MR_Integer) 0;
    mercury_drive__rf_init_pan_3_p_0(Var_45);
  }
}

static void MR_CALL 
mercury_drive__rf_init_pan_3_p_0(
  MR_Integer C_4)
{
  while (MR_TRUE)
  {
    MR_bool succeeded;
    MR_Integer Var_8 = (MR_Integer) 8;

    // setup for model_det tailcalls optimized into a loop
    ;
    succeeded = (C_4 < Var_8);
    if (succeeded)
    {
      MR_Integer Var_9;
      MR_Integer Var_10;
      MR_Integer Var_12;
      MR_Integer Var_13;
      MR_Integer Var_14 = (MR_Integer) 299136;
      MR_Integer Var_15 = (MR_Integer) 16;
      MR_Integer Var_16;
      MR_Integer Var_17;
      MR_Integer Var_18;
      MR_Integer Var_19;
      MR_Integer Var_21;
      MR_Integer next_value_of_C_4;

      Var_13 = (MR_Integer) ((MR_Unsigned) Var_14 + (MR_Unsigned) Var_15);
      Var_17 = (MR_Integer) 8;
      Var_16 = (MR_Integer) ((MR_Unsigned) C_4 * (MR_Unsigned) Var_17);
      Var_12 = (MR_Integer) ((MR_Unsigned) Var_13 + (MR_Unsigned) Var_16);
      Var_18 = (MR_Integer) 1;
      Var_9 = (MR_Integer) ((MR_Unsigned) Var_12 + (MR_Unsigned) Var_18);
      Var_10 = (MR_Integer) 255;
{
#define MR_PROC_LABEL mercury_drive__rf_init_pan_3_p_0

	MR_Integer I;
	MR_Integer V;
	MR_Word IO0;
	MR_Word IO;

	I = Var_9 ;
	V = Var_10 ;
	IO0 = (MR_Word)(MR_Integer) 0 ;
		{
md_cells[(unsigned) I] = (unsigned) V; IO = IO0;

		;}
#undef MR_PROC_LABEL
}
      Var_21 = (MR_Integer) 1;
      Var_19 = (MR_Integer) ((MR_Unsigned) C_4 + (MR_Unsigned) Var_21);
      // direct tailcall eliminated
      ;
      next_value_of_C_4 = Var_19;
      C_4 = next_value_of_C_4;
      continue;
    }
    break;
  }
}

static void MR_CALL 
mercury_drive__copy_cart_to_cells_5_p_0(
  MR_Integer Src_6,
  MR_Integer Dst_7,
  MR_Integer N_8)
{
  while (MR_TRUE)
  {
    MR_bool succeeded;
    MR_Integer Var_12 = (MR_Integer) 0;

    // setup for model_det tailcalls optimized into a loop
    ;
    succeeded = (N_8 > Var_12);
    if (succeeded)
    {
      MR_Integer Var_13;
      MR_Integer Var_15;
      MR_Integer Var_16;
      MR_Integer Var_17;
      MR_Integer Var_19;
      MR_Integer Var_20;
      MR_Integer Var_21;
      MR_Integer next_value_of_Src_6;
      MR_Integer next_value_of_Dst_7;
      MR_Integer next_value_of_N_8;

{
#define MR_PROC_LABEL mercury_drive__copy_cart_to_cells_5_p_0

	MR_Integer I;
	MR_Integer V;

	I = Src_6 ;
		{
V = (unsigned long long) I < md_rom_size ? md_rom[(unsigned)I] : 255;

		;}
#undef MR_PROC_LABEL
	 Var_13  = V;
}
{
#define MR_PROC_LABEL mercury_drive__copy_cart_to_cells_5_p_0

	MR_Integer I;
	MR_Integer V;
	MR_Word IO0;
	MR_Word IO;

	I = Dst_7 ;
	V = Var_13 ;
	IO0 = (MR_Word)(MR_Integer) 0 ;
		{
md_cells[(unsigned) I] = (unsigned) V; IO = IO0;

		;}
#undef MR_PROC_LABEL
}
      Var_19 = (MR_Integer) 1;
      Var_15 = (MR_Integer) ((MR_Unsigned) Src_6 + (MR_Unsigned) Var_19);
      Var_20 = (MR_Integer) 1;
      Var_16 = (MR_Integer) ((MR_Unsigned) Dst_7 + (MR_Unsigned) Var_20);
      Var_21 = (MR_Integer) 1;
      Var_17 = (MR_Integer) ((MR_Unsigned) N_8 - (MR_Unsigned) Var_21);
      // direct tailcall eliminated
      ;
      next_value_of_Src_6 = Var_15;
      next_value_of_Dst_7 = Var_16;
      next_value_of_N_8 = Var_17;
      Src_6 = next_value_of_Src_6;
      Dst_7 = next_value_of_Dst_7;
      N_8 = next_value_of_N_8;
      continue;
    }
    break;
  }
}

static MR_Integer MR_CALL 
mercury_drive__cart32_1_f_0(
  MR_Integer A_3)
{
  {
    MR_Integer HeadVar__2_2;
    MR_Integer Var_4;
    MR_Integer Var_5;
    MR_Integer Var_6;
    MR_Integer Var_7;
    MR_Integer Var_8;
    MR_Integer Var_9;

    Var_5 = mercury_drive__cart16_1_f_0(A_3);
    Var_6 = (MR_Integer) 16;
    Var_4 = (Var_5 << Var_6);
    Var_9 = (MR_Integer) 2;
    Var_8 = (MR_Integer) ((MR_Unsigned) A_3 + (MR_Unsigned) Var_9);
    Var_7 = mercury_drive__cart16_1_f_0(Var_8);
    HeadVar__2_2 = (Var_4 | Var_7);
    return HeadVar__2_2;
  }
}

static MR_Integer MR_CALL 
mercury_drive__cart16_1_f_0(
  MR_Integer A_3)
{
  {
    MR_Integer HeadVar__2_2;
    MR_Integer Var_4;
    MR_Integer Var_5;
    MR_Integer Var_6;
    MR_Integer Var_7;
    MR_Integer Var_8;
    MR_Integer Var_9;

{
#define MR_PROC_LABEL mercury_drive__cart16_1_f_0

	MR_Integer I;
	MR_Integer V;

	I = A_3 ;
		{
V = (unsigned long long) I < md_rom_size ? md_rom[(unsigned)I] : 255;

		;}
#undef MR_PROC_LABEL
	 Var_5  = V;
}
    Var_6 = (MR_Integer) 8;
    Var_4 = (Var_5 << Var_6);
    Var_9 = (MR_Integer) 1;
    Var_8 = (MR_Integer) ((MR_Unsigned) A_3 + (MR_Unsigned) Var_9);
{
#define MR_PROC_LABEL mercury_drive__cart16_1_f_0

	MR_Integer I;
	MR_Integer V;

	I = Var_8 ;
		{
V = (unsigned long long) I < md_rom_size ? md_rom[(unsigned)I] : 255;

		;}
#undef MR_PROC_LABEL
	 Var_7  = V;
}
    HeadVar__2_2 = (Var_4 | Var_7);
    return HeadVar__2_2;
  }
}

static MR_Integer MR_CALL 
mercury_drive__detect_hw_0_f_0(void)
{
  {
    MR_bool succeeded;
    MR_Integer HeadVar__1_1;

    {
      MR_Integer Var_22;
      MR_Integer Var_23 = (MR_Integer) 0;
      MR_Integer Var_24;
      MR_Integer Var_25;
      MR_Integer Var_26;
      MR_Integer Var_27;
      MR_Integer Var_28;
      MR_Integer Var_29;
      MR_Integer Var_30;
      MR_Integer Var_31;
      MR_Integer Var_32;
      MR_Integer Var_33;
      MR_Integer Var_34;
      MR_Integer Var_35;
      MR_Integer Var_36;
      MR_Integer Var_37;

{
#define MR_PROC_LABEL mercury_drive__detect_hw_0_f_0

	MR_Integer I;
	MR_Integer V;

	I = Var_23 ;
		{
V = (unsigned long long) I < md_rom_size ? md_rom[(unsigned)I] : 255;

		;}
#undef MR_PROC_LABEL
	 Var_22  = V;
}
      succeeded = (Var_22 == (MR_Integer) 83);
      if (succeeded)
      {
        Var_25 = (MR_Integer) 1;
{
#define MR_PROC_LABEL mercury_drive__detect_hw_0_f_0

	MR_Integer I;
	MR_Integer V;

	I = Var_25 ;
		{
V = (unsigned long long) I < md_rom_size ? md_rom[(unsigned)I] : 255;

		;}
#undef MR_PROC_LABEL
	 Var_24  = V;
}
        succeeded = (Var_24 == (MR_Integer) 69);
        if (succeeded)
        {
          Var_27 = (MR_Integer) 2;
{
#define MR_PROC_LABEL mercury_drive__detect_hw_0_f_0

	MR_Integer I;
	MR_Integer V;

	I = Var_27 ;
		{
V = (unsigned long long) I < md_rom_size ? md_rom[(unsigned)I] : 255;

		;}
#undef MR_PROC_LABEL
	 Var_26  = V;
}
          succeeded = (Var_26 == (MR_Integer) 71);
          if (succeeded)
          {
            Var_29 = (MR_Integer) 3;
{
#define MR_PROC_LABEL mercury_drive__detect_hw_0_f_0

	MR_Integer I;
	MR_Integer V;

	I = Var_29 ;
		{
V = (unsigned long long) I < md_rom_size ? md_rom[(unsigned)I] : 255;

		;}
#undef MR_PROC_LABEL
	 Var_28  = V;
}
            succeeded = (Var_28 == (MR_Integer) 65);
            if (succeeded)
            {
              Var_31 = (MR_Integer) 4;
{
#define MR_PROC_LABEL mercury_drive__detect_hw_0_f_0

	MR_Integer I;
	MR_Integer V;

	I = Var_31 ;
		{
V = (unsigned long long) I < md_rom_size ? md_rom[(unsigned)I] : 255;

		;}
#undef MR_PROC_LABEL
	 Var_30  = V;
}
              succeeded = (Var_30 == (MR_Integer) 68);
              if (succeeded)
              {
                Var_33 = (MR_Integer) 5;
{
#define MR_PROC_LABEL mercury_drive__detect_hw_0_f_0

	MR_Integer I;
	MR_Integer V;

	I = Var_33 ;
		{
V = (unsigned long long) I < md_rom_size ? md_rom[(unsigned)I] : 255;

		;}
#undef MR_PROC_LABEL
	 Var_32  = V;
}
                succeeded = (Var_32 == (MR_Integer) 73);
                if (succeeded)
                {
                  Var_35 = (MR_Integer) 6;
{
#define MR_PROC_LABEL mercury_drive__detect_hw_0_f_0

	MR_Integer I;
	MR_Integer V;

	I = Var_35 ;
		{
V = (unsigned long long) I < md_rom_size ? md_rom[(unsigned)I] : 255;

		;}
#undef MR_PROC_LABEL
	 Var_34  = V;
}
                  succeeded = (Var_34 == (MR_Integer) 83);
                  if (succeeded)
                  {
                    Var_37 = (MR_Integer) 7;
{
#define MR_PROC_LABEL mercury_drive__detect_hw_0_f_0

	MR_Integer I;
	MR_Integer V;

	I = Var_37 ;
		{
V = (unsigned long long) I < md_rom_size ? md_rom[(unsigned)I] : 255;

		;}
#undef MR_PROC_LABEL
	 Var_36  = V;
}
                    succeeded = (Var_36 == (MR_Integer) 67);
                  }
                }
              }
            }
          }
        }
      }
    }
    if (!(succeeded))
    {
      MR_Integer Var_2;
      MR_Integer Var_3 = (MR_Integer) 256;
      MR_Integer Var_4;
      MR_Integer Var_5;
      MR_Integer Var_6;
      MR_Integer Var_7;
      MR_Integer Var_8;
      MR_Integer Var_9;
      MR_Integer Var_10;
      MR_Integer Var_11;
      MR_Integer Var_12;
      MR_Integer Var_13;
      MR_Integer Var_14;
      MR_Integer Var_15;
      MR_Integer Var_16;
      MR_Integer Var_17;
      MR_Integer Var_18;
      MR_Integer Var_19;
      MR_Integer Var_20;
      MR_Integer Var_21;

{
#define MR_PROC_LABEL mercury_drive__detect_hw_0_f_0

	MR_Integer I;
	MR_Integer V;

	I = Var_3 ;
		{
V = (unsigned long long) I < md_rom_size ? md_rom[(unsigned)I] : 255;

		;}
#undef MR_PROC_LABEL
	 Var_2  = V;
}
      succeeded = (Var_2 == (MR_Integer) 83);
      if (succeeded)
      {
        Var_5 = (MR_Integer) 257;
{
#define MR_PROC_LABEL mercury_drive__detect_hw_0_f_0

	MR_Integer I;
	MR_Integer V;

	I = Var_5 ;
		{
V = (unsigned long long) I < md_rom_size ? md_rom[(unsigned)I] : 255;

		;}
#undef MR_PROC_LABEL
	 Var_4  = V;
}
        succeeded = (Var_4 == (MR_Integer) 69);
        if (succeeded)
        {
          Var_7 = (MR_Integer) 258;
{
#define MR_PROC_LABEL mercury_drive__detect_hw_0_f_0

	MR_Integer I;
	MR_Integer V;

	I = Var_7 ;
		{
V = (unsigned long long) I < md_rom_size ? md_rom[(unsigned)I] : 255;

		;}
#undef MR_PROC_LABEL
	 Var_6  = V;
}
          succeeded = (Var_6 == (MR_Integer) 71);
          if (succeeded)
          {
            Var_9 = (MR_Integer) 259;
{
#define MR_PROC_LABEL mercury_drive__detect_hw_0_f_0

	MR_Integer I;
	MR_Integer V;

	I = Var_9 ;
		{
V = (unsigned long long) I < md_rom_size ? md_rom[(unsigned)I] : 255;

		;}
#undef MR_PROC_LABEL
	 Var_8  = V;
}
            succeeded = (Var_8 == (MR_Integer) 65);
            if (succeeded)
            {
              Var_11 = (MR_Integer) 261;
{
#define MR_PROC_LABEL mercury_drive__detect_hw_0_f_0

	MR_Integer I;
	MR_Integer V;

	I = Var_11 ;
		{
V = (unsigned long long) I < md_rom_size ? md_rom[(unsigned)I] : 255;

		;}
#undef MR_PROC_LABEL
	 Var_10  = V;
}
              succeeded = (Var_10 == (MR_Integer) 77);
              if (succeeded)
              {
                Var_13 = (MR_Integer) 262;
{
#define MR_PROC_LABEL mercury_drive__detect_hw_0_f_0

	MR_Integer I;
	MR_Integer V;

	I = Var_13 ;
		{
V = (unsigned long long) I < md_rom_size ? md_rom[(unsigned)I] : 255;

		;}
#undef MR_PROC_LABEL
	 Var_12  = V;
}
                succeeded = (Var_12 == (MR_Integer) 69);
                if (succeeded)
                {
                  Var_15 = (MR_Integer) 263;
{
#define MR_PROC_LABEL mercury_drive__detect_hw_0_f_0

	MR_Integer I;
	MR_Integer V;

	I = Var_15 ;
		{
V = (unsigned long long) I < md_rom_size ? md_rom[(unsigned)I] : 255;

		;}
#undef MR_PROC_LABEL
	 Var_14  = V;
}
                  succeeded = (Var_14 == (MR_Integer) 71);
                  if (succeeded)
                  {
                    Var_17 = (MR_Integer) 264;
{
#define MR_PROC_LABEL mercury_drive__detect_hw_0_f_0

	MR_Integer I;
	MR_Integer V;

	I = Var_17 ;
		{
V = (unsigned long long) I < md_rom_size ? md_rom[(unsigned)I] : 255;

		;}
#undef MR_PROC_LABEL
	 Var_16  = V;
}
                    succeeded = (Var_16 == (MR_Integer) 65);
                    if (succeeded)
                    {
                      Var_19 = (MR_Integer) 266;
{
#define MR_PROC_LABEL mercury_drive__detect_hw_0_f_0

	MR_Integer I;
	MR_Integer V;

	I = Var_19 ;
		{
V = (unsigned long long) I < md_rom_size ? md_rom[(unsigned)I] : 255;

		;}
#undef MR_PROC_LABEL
	 Var_18  = V;
}
                      succeeded = (Var_18 == (MR_Integer) 67);
                      if (succeeded)
                      {
                        Var_21 = (MR_Integer) 267;
{
#define MR_PROC_LABEL mercury_drive__detect_hw_0_f_0

	MR_Integer I;
	MR_Integer V;

	I = Var_21 ;
		{
V = (unsigned long long) I < md_rom_size ? md_rom[(unsigned)I] : 255;

		;}
#undef MR_PROC_LABEL
	 Var_20  = V;
}
                        succeeded = (Var_20 == (MR_Integer) 68);
                      }
                    }
                  }
                }
              }
            }
          }
        }
      }
    }
    if (succeeded)
      HeadVar__1_1 = (MR_Integer) 1;
    else
    {
      {
        MR_Integer Var_46;
        MR_Integer Var_47 = (MR_Integer) 256;
        MR_Integer Var_48;
        MR_Integer Var_49;
        MR_Integer Var_50;
        MR_Integer Var_51;
        MR_Integer Var_52;
        MR_Integer Var_53;
        MR_Integer Var_54;
        MR_Integer Var_55;
        MR_Integer Var_56;
        MR_Integer Var_57;
        MR_Integer Var_58;
        MR_Integer Var_59;

{
#define MR_PROC_LABEL mercury_drive__detect_hw_0_f_0

	MR_Integer I;
	MR_Integer V;

	I = Var_47 ;
		{
V = (unsigned long long) I < md_rom_size ? md_rom[(unsigned)I] : 255;

		;}
#undef MR_PROC_LABEL
	 Var_46  = V;
}
        succeeded = (Var_46 == (MR_Integer) 83);
        if (succeeded)
        {
          Var_49 = (MR_Integer) 257;
{
#define MR_PROC_LABEL mercury_drive__detect_hw_0_f_0

	MR_Integer I;
	MR_Integer V;

	I = Var_49 ;
		{
V = (unsigned long long) I < md_rom_size ? md_rom[(unsigned)I] : 255;

		;}
#undef MR_PROC_LABEL
	 Var_48  = V;
}
          succeeded = (Var_48 == (MR_Integer) 69);
          if (succeeded)
          {
            Var_51 = (MR_Integer) 258;
{
#define MR_PROC_LABEL mercury_drive__detect_hw_0_f_0

	MR_Integer I;
	MR_Integer V;

	I = Var_51 ;
		{
V = (unsigned long long) I < md_rom_size ? md_rom[(unsigned)I] : 255;

		;}
#undef MR_PROC_LABEL
	 Var_50  = V;
}
            succeeded = (Var_50 == (MR_Integer) 71);
            if (succeeded)
            {
              Var_53 = (MR_Integer) 259;
{
#define MR_PROC_LABEL mercury_drive__detect_hw_0_f_0

	MR_Integer I;
	MR_Integer V;

	I = Var_53 ;
		{
V = (unsigned long long) I < md_rom_size ? md_rom[(unsigned)I] : 255;

		;}
#undef MR_PROC_LABEL
	 Var_52  = V;
}
              succeeded = (Var_52 == (MR_Integer) 65);
              if (succeeded)
              {
                Var_55 = (MR_Integer) 261;
{
#define MR_PROC_LABEL mercury_drive__detect_hw_0_f_0

	MR_Integer I;
	MR_Integer V;

	I = Var_55 ;
		{
V = (unsigned long long) I < md_rom_size ? md_rom[(unsigned)I] : 255;

		;}
#undef MR_PROC_LABEL
	 Var_54  = V;
}
                succeeded = (Var_54 == (MR_Integer) 51);
                if (succeeded)
                {
                  Var_57 = (MR_Integer) 262;
{
#define MR_PROC_LABEL mercury_drive__detect_hw_0_f_0

	MR_Integer I;
	MR_Integer V;

	I = Var_57 ;
		{
V = (unsigned long long) I < md_rom_size ? md_rom[(unsigned)I] : 255;

		;}
#undef MR_PROC_LABEL
	 Var_56  = V;
}
                  succeeded = (Var_56 == (MR_Integer) 50);
                  if (succeeded)
                  {
                    Var_59 = (MR_Integer) 263;
{
#define MR_PROC_LABEL mercury_drive__detect_hw_0_f_0

	MR_Integer I;
	MR_Integer V;

	I = Var_59 ;
		{
V = (unsigned long long) I < md_rom_size ? md_rom[(unsigned)I] : 255;

		;}
#undef MR_PROC_LABEL
	 Var_58  = V;
}
                    succeeded = (Var_58 == (MR_Integer) 88);
                  }
                }
              }
            }
          }
        }
      }
      if (!(succeeded))
      {
        MR_Integer Var_38;
        MR_Integer Var_39 = (MR_Integer) 960;
        MR_Integer Var_40;
        MR_Integer Var_41;
        MR_Integer Var_42;
        MR_Integer Var_43;
        MR_Integer Var_44;
        MR_Integer Var_45;

{
#define MR_PROC_LABEL mercury_drive__detect_hw_0_f_0

	MR_Integer I;
	MR_Integer V;

	I = Var_39 ;
		{
V = (unsigned long long) I < md_rom_size ? md_rom[(unsigned)I] : 255;

		;}
#undef MR_PROC_LABEL
	 Var_38  = V;
}
        succeeded = (Var_38 == (MR_Integer) 77);
        if (succeeded)
        {
          Var_41 = (MR_Integer) 961;
{
#define MR_PROC_LABEL mercury_drive__detect_hw_0_f_0

	MR_Integer I;
	MR_Integer V;

	I = Var_41 ;
		{
V = (unsigned long long) I < md_rom_size ? md_rom[(unsigned)I] : 255;

		;}
#undef MR_PROC_LABEL
	 Var_40  = V;
}
          succeeded = (Var_40 == (MR_Integer) 65);
          if (succeeded)
          {
            Var_43 = (MR_Integer) 962;
{
#define MR_PROC_LABEL mercury_drive__detect_hw_0_f_0

	MR_Integer I;
	MR_Integer V;

	I = Var_43 ;
		{
V = (unsigned long long) I < md_rom_size ? md_rom[(unsigned)I] : 255;

		;}
#undef MR_PROC_LABEL
	 Var_42  = V;
}
            succeeded = (Var_42 == (MR_Integer) 82);
            if (succeeded)
            {
              Var_45 = (MR_Integer) 963;
{
#define MR_PROC_LABEL mercury_drive__detect_hw_0_f_0

	MR_Integer I;
	MR_Integer V;

	I = Var_45 ;
		{
V = (unsigned long long) I < md_rom_size ? md_rom[(unsigned)I] : 255;

		;}
#undef MR_PROC_LABEL
	 Var_44  = V;
}
              succeeded = (Var_44 == (MR_Integer) 83);
            }
          }
        }
      }
      if (succeeded)
        HeadVar__1_1 = (MR_Integer) 2;
      else
        HeadVar__1_1 = (MR_Integer) 0;
    }
    return HeadVar__1_1;
  }
}

static void MR_CALL 
mercury_drive__clear_4_p_0(
  MR_Integer I_5,
  MR_Integer E_6)
{
  while (MR_TRUE)
  {
    MR_bool succeeded = (I_5 < E_6);

    // setup for model_det tailcalls optimized into a loop
    ;
    if (succeeded)
    {
      MR_Integer Var_10 = (MR_Integer) 0;
      MR_Integer Var_12;
      MR_Integer Var_14;
      MR_Integer next_value_of_I_5;

{
#define MR_PROC_LABEL mercury_drive__clear_4_p_0

	MR_Integer I;
	MR_Integer V;
	MR_Word IO0;
	MR_Word IO;

	I = I_5 ;
	V = Var_10 ;
	IO0 = (MR_Word)(MR_Integer) 0 ;
		{
md_cells[(unsigned) I] = (unsigned) V; IO = IO0;

		;}
#undef MR_PROC_LABEL
}
      Var_14 = (MR_Integer) 1;
      Var_12 = (MR_Integer) ((MR_Unsigned) I_5 + (MR_Unsigned) Var_14);
      // direct tailcall eliminated
      ;
      next_value_of_I_5 = Var_12;
      I_5 = next_value_of_I_5;
      continue;
    }
    break;
  }
}

void mercury__mercury_drive__init(void)
{
}

void mercury__mercury_drive__init_type_tables(void)
{
}

void mercury__mercury_drive__init_debugger(void)
{
	MR_fatal_error("debugger initialization in MLDS grade");
}

// Ensure everything is compiled with the same grade.
const char *mercury__mercury_drive__grade_check(void)
{
    return &MR_GRADE_VAR;
}

// :- end_module mercury_drive.
