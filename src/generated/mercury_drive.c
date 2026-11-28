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
** version 22.01.8-1~trixie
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

static MR_Integer MR_CALL 
mercury_drive__z_0_f_0(void);

static void MR_CALL 
mercury_drive__interrupt_3_p_0(
  MR_Integer Level_4);

static void MR_CALL 
mercury_drive__cpu_budget_3_p_0(
  MR_Integer N_4);

static void MR_CALL 
mercury_drive__cpu_3_p_0(
  MR_Integer O_4);

static void MR_CALL 
mercury_drive__exchange_4_p_0(
  MR_Integer A_5,
  MR_Integer B_6);

static void MR_CALL 
mercury_drive__shifts_6_p_0(
  MR_Integer O_7,
  MR_Integer R_8,
  MR_Integer N_9,
  MR_Integer Q_10);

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
mercury_drive__misc_7_p_0(
  MR_Integer O_8,
  MR_Integer M_9,
  MR_Integer N_10,
  MR_Integer R_11,
  MR_Integer Q_12);

static void MR_CALL 
mercury_drive__movem_5_p_0(
  MR_Integer O_6,
  MR_Integer M_7,
  MR_Integer N_8);

static void MR_CALL 
mercury_drive__movem_regs_9_p_0(
  MR_Integer I_10,
  MR_Integer B_11,
  MR_Integer S_12,
  MR_Integer M_13,
  MR_Integer L_14,
  MR_Integer A_15,
  MR_Integer * End_16);

static void MR_CALL 
mercury_drive__pop_4_p_0(
  MR_Integer S_5,
  MR_Integer * V_6);

static void MR_CALL 
mercury_drive__fault_3_p_0(
  MR_Integer O_4);

static void MR_CALL 
mercury_drive__push_4_p_0(
  MR_Integer S_5,
  MR_Integer V_6);

static void MR_CALL 
mercury_drive__cond_4_p_0(
  MR_Integer K_5,
  MR_Integer * T_6);

static void MR_CALL 
mercury_drive__mathflags_8_p_0(
  MR_Integer Sub_9,
  MR_Integer S_10,
  MR_Integer A0_11,
  MR_Integer B0_12,
  MR_Integer V_13,
  MR_Integer X_14);

static void MR_CALL 
mercury_drive__flags_4_p_0(
  MR_Integer S_5,
  MR_Integer V_6);

static MR_Integer MR_CALL 
mercury_drive__nz_2_f_0(
  MR_Integer S_4,
  MR_Integer V_5);

static void MR_CALL 
mercury_drive__operand_6_p_0(
  MR_Integer O_7,
  MR_Integer S_8,
  MR_Integer * E_9,
  MR_Integer * V_10);

static void MR_CALL 
mercury_drive__dst_5_p_0(
  MR_Integer E_6,
  MR_Integer S_7,
  MR_Integer V_8);

static void MR_CALL 
mercury_drive__bus_write_5_p_0(
  MR_Integer A0_6,
  MR_Integer S_7,
  MR_Integer V0_8);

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
mercury_drive__src_5_p_0(
  MR_Integer E_6,
  MR_Integer S_7,
  MR_Integer * V_8);

static void MR_CALL 
mercury_drive__ea_6_p_0(
  MR_Integer M_7,
  MR_Integer R_8,
  MR_Integer S_9,
  MR_Integer * E_10);

static void MR_CALL 
mercury_drive__index_addr_4_p_0(
  MR_Integer Base_5,
  MR_Integer * A_6);

static void MR_CALL 
mercury_drive__fetchlong_3_p_0(
  MR_Integer * V_4);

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

static void MR_CALL 
mercury_drive__fetch_3_p_0(
  MR_Integer * V_4);

static void MR_CALL 
mercury_drive__samples_4_p_0(
  MR_Integer I_5,
  MR_Integer End_6);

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
mercury_drive__clear_4_p_0(
  MR_Integer I_5,
  MR_Integer E_6);













#line 11 "mercury_drive.m"
void 
md_reset(void)
#line 11 "mercury_drive.m"
{
#line 11 "mercury_drive.m"
	mercury_drive__reset_2_p_0();
}

#line 12 "mercury_drive.m"
void 
md_frame(
  MR_Integer Pad_4)
#line 12 "mercury_drive.m"
{
#line 12 "mercury_drive.m"
	mercury_drive__frame_3_p_0((MR_Integer) Pad_4);
}


void MR_CALL 
mercury_drive__frame_3_p_0(
  MR_Integer Pad_4)
{
  {
    MR_bool succeeded;
    MR_Integer F_6;
    MR_Integer W_7;
    MR_Integer Var_10 = (MR_Integer) 30;
    MR_Integer Var_12;
    MR_Integer Var_14;
    MR_Integer Var_16;
    MR_Integer Var_17;
    MR_Integer Var_19;
    MR_Integer Var_20;
    MR_Integer Var_22;
    MR_Integer Var_23;
    MR_Integer Var_24;
    MR_Integer Var_25;
    MR_Integer Var_27;
    MR_Integer Var_28;

{
#define MR_PROC_LABEL mercury_drive__frame_3_p_0

	MR_Integer I;
	MR_Integer V;
	MR_Word IO0;
	MR_Word IO;

	I = Var_10 ;
	V = Pad_4 ;
	IO0 = (MR_Word)(MR_Integer) 0 ;
		{
md_cells[(unsigned) I] = (unsigned) V; IO = IO0;

		;}
#undef MR_PROC_LABEL
}
    Var_12 = (MR_Integer) 0;
    mercury_drive__scanlines_3_p_0(Var_12);
    Var_14 = (MR_Integer) 22;
{
#define MR_PROC_LABEL mercury_drive__frame_3_p_0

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
	 F_6  = V;
}
    Var_16 = (MR_Integer) 22;
    Var_19 = (MR_Integer) 1;
    Var_17 = (MR_Integer) ((MR_Unsigned) F_6 + (MR_Unsigned) Var_19);
{
#define MR_PROC_LABEL mercury_drive__frame_3_p_0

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
    Var_22 = (MR_Integer) 131712;
    Var_23 = (MR_Integer) 12;
    Var_20 = (MR_Integer) ((MR_Unsigned) Var_22 + (MR_Unsigned) Var_23);
{
#define MR_PROC_LABEL mercury_drive__frame_3_p_0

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
	 W_7  = V;
}
    Var_24 = (MR_Integer) 23;
    Var_28 = (MR_Integer) 1;
    Var_27 = (W_7 & Var_28);
    succeeded = (Var_27 == (MR_Integer) 1);
    if (succeeded)
      Var_25 = (MR_Integer) 320;
    else
      Var_25 = (MR_Integer) 256;
{
#define MR_PROC_LABEL mercury_drive__frame_3_p_0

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
  }
}

static void MR_CALL 
mercury_drive__scanlines_3_p_0(
  MR_Integer K_4)
{
  while (MR_TRUE)
  {
    MR_bool succeeded;
    MR_Integer Var_20 = (MR_Integer) 262;

    // setup for model_det tailcalls optimized into a loop
    ;
    succeeded = (K_4 < Var_20);
    if (succeeded)
    {
      MR_Integer Y_6;
      MR_Integer Active_12;
      MR_Integer Blank_13;
      MR_Integer Bus_14;
      MR_Integer Run_15;
      MR_Integer Var_21;
      MR_Integer Var_22 = (MR_Integer) 224;
      MR_Integer Var_23;
      MR_Integer Var_24;
      MR_Integer Var_43;
      MR_Integer Var_71;
      MR_Integer Var_73;
      MR_Integer Var_74;
      MR_Integer Var_76;
      MR_Integer Var_77;
      MR_Integer Var_79;
      MR_Integer Var_81;
      MR_Integer Var_82;
      MR_Integer Var_84;
      MR_Integer Var_85;
      MR_Integer Var_87;
      MR_Integer Var_115;
      MR_Integer Var_116;
      MR_Integer Var_118;
      MR_Integer Var_119;
      MR_Integer Var_120;
      MR_Integer Var_121;
      MR_Integer Var_122;
      MR_Integer Var_123;
      MR_Integer Var_124;
      MR_Integer Var_125;
      MR_Integer Var_126;
      MR_Integer Var_128;
      MR_Integer Var_45;
      MR_Integer next_value_of_K_4;

      Var_21 = (MR_Integer) ((MR_Unsigned) K_4 + (MR_Unsigned) Var_22);
      Var_23 = (MR_Integer) 262;
      Y_6 = (Var_21 % Var_23);
      Var_24 = (MR_Integer) 33;
      mercury_drive__wr_4_p_0(Var_24, Y_6);
      succeeded = (Y_6 == (MR_Integer) 224);
      if (succeeded)
      {
        MR_Integer St_7;
        MR_Integer IE_8;
        MR_Integer Var_26 = (MR_Integer) 28;
        MR_Integer Var_28;
        MR_Integer Var_29;
        MR_Integer Var_31;
        MR_Integer Var_32;
        MR_Integer Var_34;
        MR_Integer Var_35;
        MR_Integer Var_36;
        MR_Integer Var_37;

        mercury_drive__rd_4_p_0(Var_26, &St_7);
        Var_28 = (MR_Integer) 28;
        Var_31 = (MR_Integer) 136;
        Var_29 = (St_7 | Var_31);
        mercury_drive__wr_4_p_0(Var_28, Var_29);
        Var_34 = mercury_drive__vr_0_f_0();
        Var_35 = (MR_Integer) 1;
        Var_32 = (MR_Integer) ((MR_Unsigned) Var_34 + (MR_Unsigned) Var_35);
        mercury_drive__rd_4_p_0(Var_32, &IE_8);
        Var_37 = (MR_Integer) 32;
        Var_36 = (IE_8 & Var_37);
        succeeded = (Var_36 != (MR_Integer) 0);
        if (succeeded)
        {
          MR_Integer Var_38 = (MR_Integer) 6;

          mercury_drive__interrupt_3_p_0(Var_38);
        }
      }
      else
      {
        succeeded = (Y_6 == (MR_Integer) 0);
        if (succeeded)
        {
          MR_Integer Var_40 = (MR_Integer) 28;
          MR_Integer Var_41 = (MR_Integer) 0;

          mercury_drive__wr_4_p_0(Var_40, Var_41);
        }
      }
      Var_43 = (MR_Integer) 44;
      mercury_drive__cpu_budget_3_p_0(Var_43);
      Var_45 = (MR_Integer) 224;
      succeeded = (Y_6 < Var_45);
      if (succeeded)
      {
        MR_Integer HC_9;
        MR_Integer Var_47;

        mercury_drive__draw_line_3_p_0(Y_6);
        Var_47 = (MR_Integer) 53;
        mercury_drive__rd_4_p_0(Var_47, &HC_9);
        succeeded = (HC_9 == (MR_Integer) 0);
        if (succeeded)
        {
          MR_Integer Reload_10;
          MR_Integer HE_11;
          MR_Integer Var_49;
          MR_Integer Var_51;
          MR_Integer Var_52;
          MR_Integer Var_53;
          MR_Integer Var_55;
          MR_Integer Var_57;
          MR_Integer Var_58;

          Var_51 = mercury_drive__vr_0_f_0();
          Var_52 = (MR_Integer) 10;
          Var_49 = (MR_Integer) ((MR_Unsigned) Var_51 + (MR_Unsigned) Var_52);
          mercury_drive__rd_4_p_0(Var_49, &Reload_10);
          Var_53 = (MR_Integer) 53;
          mercury_drive__wr_4_p_0(Var_53, Reload_10);
          Var_55 = mercury_drive__vr_0_f_0();
          mercury_drive__rd_4_p_0(Var_55, &HE_11);
          Var_58 = (MR_Integer) 16;
          Var_57 = (HE_11 & Var_58);
          succeeded = (Var_57 != (MR_Integer) 0);
          if (succeeded)
          {
            MR_Integer Var_59 = (MR_Integer) 4;

            mercury_drive__interrupt_3_p_0(Var_59);
          }
        }
        else
        {
          MR_Integer Var_61 = (MR_Integer) 53;
          MR_Integer Var_62;
          MR_Integer Var_64 = (MR_Integer) 1;

          Var_62 = (MR_Integer) ((MR_Unsigned) HC_9 - (MR_Unsigned) Var_64);
          mercury_drive__wr_4_p_0(Var_61, Var_62);
        }
      }
      else
      {
        MR_Integer Var_65;
        MR_Integer Var_67;
        MR_Integer Var_68;
        MR_Integer Var_69;
        MR_Integer Reload_129;

        Var_67 = mercury_drive__vr_0_f_0();
        Var_68 = (MR_Integer) 10;
        Var_65 = (MR_Integer) ((MR_Unsigned) Var_67 + (MR_Unsigned) Var_68);
        mercury_drive__rd_4_p_0(Var_65, &Reload_129);
        Var_69 = (MR_Integer) 53;
        mercury_drive__wr_4_p_0(Var_69, Reload_129);
      }
      Var_71 = (MR_Integer) 28;
      mercury_drive__rd_4_p_0(Var_71, &Active_12);
      Var_73 = (MR_Integer) 28;
      Var_76 = (MR_Integer) 4;
      Var_74 = (Active_12 | Var_76);
      mercury_drive__wr_4_p_0(Var_73, Var_74);
      Var_77 = (MR_Integer) 11;
      mercury_drive__cpu_budget_3_p_0(Var_77);
      Var_79 = (MR_Integer) 28;
      mercury_drive__rd_4_p_0(Var_79, &Blank_13);
      Var_81 = (MR_Integer) 28;
      Var_84 = (MR_Integer) 65531;
      Var_82 = (Blank_13 & Var_84);
      mercury_drive__wr_4_p_0(Var_81, Var_82);
      Var_85 = (MR_Integer) 41;
      mercury_drive__rd_4_p_0(Var_85, &Bus_14);
      Var_87 = (MR_Integer) 42;
      mercury_drive__rd_4_p_0(Var_87, &Run_15);
      succeeded = (Bus_14 == (MR_Integer) 0);
      if (succeeded)
        succeeded = (Run_15 == (MR_Integer) 1);
      if (succeeded)
      {
        MR_Integer Var_113;

        succeeded = (Y_6 == (MR_Integer) 224);
        if (succeeded)
        {
          MR_Integer IFF_16;
          MR_Integer Var_89;
          MR_Integer Var_91;
          MR_Integer Var_92;

          Var_91 = mercury_drive__z_0_f_0();
          Var_92 = (MR_Integer) 12;
          Var_89 = (MR_Integer) ((MR_Unsigned) Var_91 + (MR_Unsigned) Var_92);
          mercury_drive__rd_4_p_0(Var_89, &IFF_16);
          succeeded = (IFF_16 == (MR_Integer) 1);
          if (succeeded)
          {
            MR_Integer ZPC_17;
            MR_Integer Var_93;
            MR_Integer Var_95;
            MR_Integer Var_96;
            MR_Integer Var_98;
            MR_Integer Var_99;
            MR_Integer Var_101;
            MR_Integer Var_102;
            MR_Integer Var_103;
            MR_Integer Var_104;
            MR_Integer Var_106;
            MR_Integer Var_107;
            MR_Integer Var_108;
            MR_Integer Var_109;
            MR_Integer Var_111;
            MR_Integer Var_112;

            Var_95 = mercury_drive__z_0_f_0();
            Var_96 = (MR_Integer) 9;
            Var_93 = (MR_Integer) ((MR_Unsigned) Var_95 + (MR_Unsigned) Var_96);
            mercury_drive__rd_4_p_0(Var_93, &ZPC_17);
            mercury_drive__zpush_3_p_0(ZPC_17);
            Var_101 = mercury_drive__z_0_f_0();
            Var_102 = (MR_Integer) 9;
            Var_98 = (MR_Integer) ((MR_Unsigned) Var_101 + (MR_Unsigned) Var_102);
            Var_99 = (MR_Integer) 56;
            mercury_drive__wr_4_p_0(Var_98, Var_99);
            Var_106 = mercury_drive__z_0_f_0();
            Var_107 = (MR_Integer) 12;
            Var_103 = (MR_Integer) ((MR_Unsigned) Var_106 + (MR_Unsigned) Var_107);
            Var_104 = (MR_Integer) 0;
            mercury_drive__wr_4_p_0(Var_103, Var_104);
            Var_111 = mercury_drive__z_0_f_0();
            Var_112 = (MR_Integer) 11;
            Var_108 = (MR_Integer) ((MR_Unsigned) Var_111 + (MR_Unsigned) Var_112);
            Var_109 = (MR_Integer) 0;
            mercury_drive__wr_4_p_0(Var_108, Var_109);
          }
        }
        Var_113 = (MR_Integer) 30;
        mercury_drive__zbudget_3_p_0(Var_113);
      }
      Var_119 = (MR_Integer) 800;
      Var_118 = (MR_Integer) ((MR_Unsigned) K_4 * (MR_Unsigned) Var_119);
      Var_120 = (MR_Integer) 262;
      Var_115 = (Var_118 / Var_120);
      Var_123 = (MR_Integer) 1;
      Var_122 = (MR_Integer) ((MR_Unsigned) K_4 + (MR_Unsigned) Var_123);
      Var_124 = (MR_Integer) 800;
      Var_121 = (MR_Integer) ((MR_Unsigned) Var_122 * (MR_Unsigned) Var_124);
      Var_125 = (MR_Integer) 262;
      Var_116 = (Var_121 / Var_125);
      mercury_drive__samples_4_p_0(Var_115, Var_116);
      Var_128 = (MR_Integer) 1;
      Var_126 = (MR_Integer) ((MR_Unsigned) K_4 + (MR_Unsigned) Var_128);
      // direct tailcall eliminated
      ;
      next_value_of_K_4 = Var_126;
      K_4 = next_value_of_K_4;
      continue;
    }
    break;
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

static MR_Integer MR_CALL 
mercury_drive__z_0_f_0(void)
{
  {
    MR_Integer HeadVar__1_1 = (MR_Integer) 133376;

    return HeadVar__1_1;
  }
}

static void MR_CALL 
mercury_drive__interrupt_3_p_0(
  MR_Integer Level_4)
{
  {
    MR_bool succeeded;
    MR_Integer F_6;
    MR_Integer Bad_7;
    MR_Integer Var_12 = (MR_Integer) 17;
    MR_Integer Var_14;
    MR_Integer Var_16;
    MR_Integer Var_17;
    MR_Integer Var_18;
    MR_Integer Var_19;

{
#define MR_PROC_LABEL mercury_drive__interrupt_3_p_0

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
	 F_6  = V;
}
    Var_14 = (MR_Integer) 19;
{
#define MR_PROC_LABEL mercury_drive__interrupt_3_p_0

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
	 Bad_7  = V;
}
    Var_18 = (MR_Integer) 8;
    Var_17 = (F_6 >> Var_18);
    Var_19 = (MR_Integer) 7;
    Var_16 = (Var_17 & Var_19);
    succeeded = (Var_16 < Level_4);
    if (succeeded)
      succeeded = (Bad_7 == (MR_Integer) 0);
    if (succeeded)
    {
      MR_Integer P_8;
      MR_Integer Handler_9;
      MR_Integer Var_20 = (MR_Integer) 16;
      MR_Integer Var_22;
      MR_Integer Var_24;
      MR_Integer Var_26;
      MR_Integer Var_27;
      MR_Integer Var_29;
      MR_Integer Var_30;
      MR_Integer Var_31;
      MR_Integer Var_32;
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

{
#define MR_PROC_LABEL mercury_drive__interrupt_3_p_0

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
	 P_8  = V;
}
      Var_22 = (MR_Integer) 4;
      mercury_drive__push_4_p_0(Var_22, P_8);
      Var_24 = (MR_Integer) 2;
      mercury_drive__push_4_p_0(Var_24, F_6);
      Var_30 = (MR_Integer) 24;
      Var_29 = (MR_Integer) ((MR_Unsigned) Var_30 + (MR_Unsigned) Level_4);
      Var_31 = (MR_Integer) 4;
      Var_26 = (MR_Integer) ((MR_Unsigned) Var_29 * (MR_Unsigned) Var_31);
      Var_27 = (MR_Integer) 4;
      mercury_drive__bus_read_5_p_0(Var_26, Var_27, &Handler_9);
      Var_32 = (MR_Integer) 16;
{
#define MR_PROC_LABEL mercury_drive__interrupt_3_p_0

	MR_Integer I;
	MR_Integer V;
	MR_Word IO0;
	MR_Word IO;

	I = Var_32 ;
	V = Handler_9 ;
	IO0 = (MR_Word)(MR_Integer) 0 ;
		{
md_cells[(unsigned) I] = (unsigned) V; IO = IO0;

		;}
#undef MR_PROC_LABEL
}
      Var_34 = (MR_Integer) 17;
      Var_39 = (MR_Integer) 63743;
      Var_38 = (F_6 & Var_39);
      Var_40 = (MR_Integer) 8192;
      Var_37 = (Var_38 | Var_40);
      Var_42 = (MR_Integer) 8;
      Var_41 = (Level_4 << Var_42);
      Var_35 = (Var_37 | Var_41);
{
#define MR_PROC_LABEL mercury_drive__interrupt_3_p_0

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
      Var_43 = (MR_Integer) 18;
      Var_44 = (MR_Integer) 0;
{
#define MR_PROC_LABEL mercury_drive__interrupt_3_p_0

	MR_Integer I;
	MR_Integer V;
	MR_Word IO0;
	MR_Word IO;

	I = Var_43 ;
	V = Var_44 ;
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
mercury_drive__cpu_budget_3_p_0(
  MR_Integer N_4)
{
  while (MR_TRUE)
  {
    MR_bool succeeded;
    MR_Integer Var_11 = (MR_Integer) 0;

    // setup for model_det tailcalls optimized into a loop
    ;
    succeeded = (N_4 > Var_11);
    if (succeeded)
    {
      MR_Integer S_6;
      MR_Integer Var_12 = (MR_Integer) 18;

{
#define MR_PROC_LABEL mercury_drive__cpu_budget_3_p_0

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
	 S_6  = V;
}
      succeeded = (S_6 == (MR_Integer) 0);
      if (succeeded)
      {
        MR_Integer P_7;
        MR_Integer O_8;
        MR_Integer Var_14 = (MR_Integer) 16;
        MR_Integer Var_16;
        MR_Integer Var_20;
        MR_Integer Var_22;
        MR_Integer next_value_of_N_4;

{
#define MR_PROC_LABEL mercury_drive__cpu_budget_3_p_0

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
	 P_7  = V;
}
        Var_16 = (MR_Integer) 50;
{
#define MR_PROC_LABEL mercury_drive__cpu_budget_3_p_0

	MR_Integer I;
	MR_Integer V;
	MR_Word IO0;
	MR_Word IO;

	I = Var_16 ;
	V = P_7 ;
	IO0 = (MR_Word)(MR_Integer) 0 ;
		{
md_cells[(unsigned) I] = (unsigned) V; IO = IO0;

		;}
#undef MR_PROC_LABEL
}
        mercury_drive__fetch_3_p_0(&O_8);
        mercury_drive__cpu_3_p_0(O_8);
        Var_22 = (MR_Integer) 1;
        Var_20 = (MR_Integer) ((MR_Unsigned) N_4 - (MR_Unsigned) Var_22);
        // direct tailcall eliminated
        ;
        next_value_of_N_4 = Var_20;
        N_4 = next_value_of_N_4;
        continue;
      }
    }
    break;
  }
}

static void MR_CALL 
mercury_drive__cpu_3_p_0(
  MR_Integer O_4)
{
  {
    MR_bool succeeded;
    MR_Integer G_6;
    MR_Integer R_7;
    MR_Integer M_8;
    MR_Integer N_9;
    MR_Integer Q_10;
    MR_Integer Var_40 = (MR_Integer) 12;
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

    G_6 = (O_4 >> Var_40);
    Var_42 = (MR_Integer) 9;
    Var_41 = (O_4 >> Var_42);
    Var_43 = (MR_Integer) 7;
    R_7 = (Var_41 & Var_43);
    Var_45 = (MR_Integer) 3;
    Var_44 = (O_4 >> Var_45);
    Var_46 = (MR_Integer) 7;
    M_8 = (Var_44 & Var_46);
    Var_47 = (MR_Integer) 7;
    N_9 = (O_4 & Var_47);
    Var_49 = (MR_Integer) 6;
    Var_48 = (O_4 >> Var_49);
    Var_50 = (MR_Integer) 3;
    Q_10 = (Var_48 & Var_50);
    Var_51 = (MR_Integer) 1;
    succeeded = (G_6 >= Var_51);
    if (succeeded)
    {
      Var_52 = (MR_Integer) 3;
      succeeded = (G_6 <= Var_52);
    }
    if (succeeded)
    {
      MR_Integer S_11;
      MR_Integer V_13;
      MR_Integer DM_14;
      MR_Integer Var_54;
      MR_Integer Var_55;
      MR_Integer Var_56;
      MR_Integer Var_12;

      succeeded = (G_6 == (MR_Integer) 1);
      if (succeeded)
        S_11 = (MR_Integer) 1;
      else
      {
        succeeded = (G_6 == (MR_Integer) 2);
        if (succeeded)
          S_11 = (MR_Integer) 4;
        else
          S_11 = (MR_Integer) 2;
      }
      mercury_drive__operand_6_p_0(O_4, S_11, &Var_12, &V_13);
      Var_55 = (MR_Integer) 6;
      Var_54 = (O_4 >> Var_55);
      Var_56 = (MR_Integer) 7;
      DM_14 = (Var_54 & Var_56);
      succeeded = (DM_14 == (MR_Integer) 1);
      if (succeeded)
      {
        MR_Integer Var_57;
        MR_Integer Var_58;
        MR_Integer Var_60 = (MR_Integer) 8;

        Var_57 = (MR_Integer) ((MR_Unsigned) Var_60 + (MR_Unsigned) R_7);
        Var_58 = mercury_drive__signed_2_f_0(V_13, S_11);
        mercury_drive__wr_4_p_0(Var_57, Var_58);
      }
      else
      {
        MR_Integer E_15;

        mercury_drive__ea_6_p_0(DM_14, R_7, S_11, &E_15);
        mercury_drive__dst_5_p_0(E_15, S_11, V_13);
        mercury_drive__flags_4_p_0(S_11, V_13);
      }
    }
    else
    {
      succeeded = (G_6 == (MR_Integer) 7);
      if (succeeded)
      {
        MR_Integer Var_64 = (MR_Integer) 1;
        MR_Integer Var_66;
        MR_Integer V_297;

        V_297 = mercury_drive__signed_2_f_0(O_4, Var_64);
        mercury_drive__wr_4_p_0(R_7, V_297);
        Var_66 = (MR_Integer) 4;
        mercury_drive__flags_4_p_0(Var_66, V_297);
      }
      else
      {
        succeeded = (G_6 == (MR_Integer) 6);
        if (succeeded)
        {
          MR_Integer P_16;
          MR_Integer K_17;
          MR_Integer Off_19;
          MR_Integer Var_68 = (MR_Integer) 16;
          MR_Integer Var_70;
          MR_Integer Var_71;
          MR_Integer Var_72;
          MR_Integer Var_73;
          MR_Integer Var_74;

          mercury_drive__rd_4_p_0(Var_68, &P_16);
          Var_71 = (MR_Integer) 8;
          Var_70 = (O_4 >> Var_71);
          Var_72 = (MR_Integer) 15;
          K_17 = (Var_70 & Var_72);
          Var_74 = (MR_Integer) 255;
          Var_73 = (O_4 & Var_74);
          succeeded = (Var_73 == (MR_Integer) 0);
          if (succeeded)
          {
            MR_Integer D_18;
            MR_Integer Var_76;

            mercury_drive__fetch_3_p_0(&D_18);
            Var_76 = (MR_Integer) 2;
            Off_19 = mercury_drive__signed_2_f_0(D_18, Var_76);
          }
          else
          {
            MR_Integer Var_77 = (MR_Integer) 1;

            Off_19 = mercury_drive__signed_2_f_0(O_4, Var_77);
          }
          succeeded = (K_17 == (MR_Integer) 1);
          if (succeeded)
          {
            MR_Integer Ret_20;
            MR_Integer Var_78 = (MR_Integer) 16;
            MR_Integer Var_80;
            MR_Integer Var_82;
            MR_Integer Var_83;

            mercury_drive__rd_4_p_0(Var_78, &Ret_20);
            Var_80 = (MR_Integer) 4;
            mercury_drive__push_4_p_0(Var_80, Ret_20);
            Var_82 = (MR_Integer) 16;
            Var_83 = (MR_Integer) ((MR_Unsigned) P_16 + (MR_Unsigned) Off_19);
            mercury_drive__wr_4_p_0(Var_82, Var_83);
          }
          else
          {
            MR_Integer T_21;

            mercury_drive__cond_4_p_0(K_17, &T_21);
            succeeded = (T_21 == (MR_Integer) 1);
            if (succeeded)
            {
              MR_Integer Var_86 = (MR_Integer) 16;
              MR_Integer Var_87 = (MR_Integer) ((MR_Unsigned) P_16 + (MR_Unsigned) Off_19);

              mercury_drive__wr_4_p_0(Var_86, Var_87);
            }
          }
        }
        else
        {
          succeeded = (G_6 == (MR_Integer) 5);
          if (succeeded)
          {
            succeeded = (Q_10 == (MR_Integer) 3);
            if (succeeded)
            {
              MR_Integer Var_89;
              MR_Integer Var_90 = (MR_Integer) 8;
              MR_Integer Var_91;
              MR_Integer K_311;
              MR_Integer T_313;

              Var_89 = (O_4 >> Var_90);
              Var_91 = (MR_Integer) 15;
              K_311 = (Var_89 & Var_91);
              mercury_drive__cond_4_p_0(K_311, &T_313);
              succeeded = (M_8 == (MR_Integer) 1);
              if (succeeded)
              {
                MR_Integer Var_93 = (MR_Integer) 16;
                MR_Integer P_301;
                MR_Integer D_302;

                mercury_drive__rd_4_p_0(Var_93, &P_301);
                mercury_drive__fetch_3_p_0(&D_302);
                succeeded = (T_313 == (MR_Integer) 0);
                if (succeeded)
                {
                  MR_Integer New_22;
                  MR_Integer Var_97;
                  MR_Integer Var_98;
                  MR_Integer Var_99;
                  MR_Integer Var_100;
                  MR_Integer Var_101;
                  MR_Integer Var_103;
                  MR_Integer V_298;

                  mercury_drive__rd_4_p_0(N_9, &V_298);
                  Var_98 = (MR_Integer) 1;
                  Var_97 = (MR_Integer) ((MR_Unsigned) V_298 - (MR_Unsigned) Var_98);
                  Var_99 = (MR_Integer) 65535;
                  New_22 = (Var_97 & Var_99);
                  Var_103 = (MR_Integer) 16777216;
                  Var_100 = (MR_Integer) ((MR_Unsigned) Var_103 + (MR_Unsigned) N_9);
                  Var_101 = (MR_Integer) 2;
                  mercury_drive__dst_5_p_0(Var_100, Var_101, New_22);
                  succeeded = (New_22 != (MR_Integer) 65535);
                  if (succeeded)
                  {
                    MR_Integer Var_104 = (MR_Integer) 16;
                    MR_Integer Var_105;
                    MR_Integer Var_107;
                    MR_Integer Var_108 = (MR_Integer) 2;

                    Var_107 = mercury_drive__signed_2_f_0(D_302, Var_108);
                    Var_105 = (MR_Integer) ((MR_Unsigned) P_301 + (MR_Unsigned) Var_107);
                    mercury_drive__wr_4_p_0(Var_104, Var_105);
                  }
                }
              }
              else
              {
                MR_Integer Var_109 = (MR_Integer) 1;
                MR_Integer Var_111;
                MR_Integer Var_112;
                MR_Integer E_303;

                mercury_drive__ea_6_p_0(M_8, N_9, Var_109, &E_303);
                Var_111 = (MR_Integer) 1;
                succeeded = (T_313 == (MR_Integer) 1);
                if (succeeded)
                  Var_112 = (MR_Integer) 255;
                else
                  Var_112 = (MR_Integer) 0;
                mercury_drive__dst_5_p_0(E_303, Var_111, Var_112);
              }
            }
            else
            {
              MR_Integer B_23;
              MR_Integer A_24;
              MR_Integer Sub_25;
              MR_Integer Var_115;
              MR_Integer Var_116;
              MR_Integer Var_117;
              MR_Integer S_314;
              MR_Integer V_315;
              MR_Integer E_316;

              succeeded = (R_7 == (MR_Integer) 0);
              if (succeeded)
                B_23 = (MR_Integer) 8;
              else
                B_23 = R_7;
              succeeded = (M_8 == (MR_Integer) 1);
              if (succeeded)
                S_314 = (MR_Integer) 4;
              else
                S_314 = mercury_drive__siz_1_f_0(Q_10);
              mercury_drive__operand_6_p_0(O_4, S_314, &E_316, &A_24);
              Var_116 = (MR_Integer) 8;
              Var_115 = (O_4 >> Var_116);
              Var_117 = (MR_Integer) 1;
              Sub_25 = (Var_115 & Var_117);
              succeeded = (Sub_25 == (MR_Integer) 1);
              if (succeeded)
                V_315 = (MR_Integer) ((MR_Unsigned) A_24 - (MR_Unsigned) B_23);
              else
                V_315 = (MR_Integer) ((MR_Unsigned) A_24 + (MR_Unsigned) B_23);
              mercury_drive__dst_5_p_0(E_316, S_314, V_315);
              succeeded = (M_8 == (MR_Integer) 1);
              if (!(succeeded))
              {
                MR_Integer Var_119 = (MR_Integer) 1;

                mercury_drive__mathflags_8_p_0(Sub_25, S_314, A_24, B_23, V_315, Var_119);
              }
            }
          }
          else
          {
            succeeded = (G_6 == (MR_Integer) 0);
            if (succeeded)
            {
              switch (O_4) {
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
                MR_Integer I_26;
                MR_Integer F_27;
                MR_Integer Var_122;
                MR_Integer Var_124;
                MR_Integer Var_125;
                MR_Integer Var_127;
                MR_Integer Var_128;
                MR_Integer Var_129;
                MR_Integer Var_130;
                MR_Integer V_324;

                mercury_drive__fetch_3_p_0(&I_26);
                Var_122 = (MR_Integer) 17;
                mercury_drive__rd_4_p_0(Var_122, &F_27);
                succeeded = (O_4 == (MR_Integer) 60);
                if (succeeded)
                  V_324 = (F_27 | I_26);
                else
                {
                  succeeded = (O_4 == (MR_Integer) 572);
                  if (succeeded)
                    V_324 = (F_27 & I_26);
                  else
                    V_324 = (F_27 ^ I_26);
                }
                Var_124 = (MR_Integer) 17;
                Var_128 = (MR_Integer) 65504;
                Var_127 = (F_27 & Var_128);
                Var_130 = (MR_Integer) 31;
                Var_129 = (V_324 & Var_130);
                Var_125 = (Var_127 | Var_129);
                mercury_drive__wr_4_p_0(Var_124, Var_125);
              }
              else
              {
                succeeded = (O_4 == (MR_Integer) 2684);
                if (succeeded)
                {
                  MR_Integer Var_132;
                  MR_Integer Var_134;
                  MR_Integer Var_135;
                  MR_Integer I_325;
                  MR_Integer F_326;

                  mercury_drive__fetch_3_p_0(&I_325);
                  Var_132 = (MR_Integer) 17;
                  mercury_drive__rd_4_p_0(Var_132, &F_326);
                  Var_134 = (MR_Integer) 17;
                  Var_135 = (F_326 ^ I_325);
                  mercury_drive__wr_4_p_0(Var_134, Var_135);
                }
                else
                {
                  succeeded = (O_4 == (MR_Integer) 124);
                  if (succeeded)
                  {
                    MR_Integer Var_138;
                    MR_Integer Var_140;
                    MR_Integer Var_141;
                    MR_Integer I_327;
                    MR_Integer F_328;

                    mercury_drive__fetch_3_p_0(&I_327);
                    Var_138 = (MR_Integer) 17;
                    mercury_drive__rd_4_p_0(Var_138, &F_328);
                    Var_140 = (MR_Integer) 17;
                    Var_141 = (F_328 | I_327);
                    mercury_drive__wr_4_p_0(Var_140, Var_141);
                  }
                  else
                  {
                    succeeded = (O_4 == (MR_Integer) 636);
                    if (succeeded)
                    {
                      MR_Integer Var_144;
                      MR_Integer Var_146;
                      MR_Integer Var_147;
                      MR_Integer I_329;
                      MR_Integer F_330;

                      mercury_drive__fetch_3_p_0(&I_329);
                      Var_144 = (MR_Integer) 17;
                      mercury_drive__rd_4_p_0(Var_144, &F_330);
                      Var_146 = (MR_Integer) 17;
                      Var_147 = (F_330 & I_329);
                      mercury_drive__wr_4_p_0(Var_146, Var_147);
                    }
                    else
                    {
                      {
                        MR_Integer Var_151;
                        MR_Integer Var_152 = (MR_Integer) 61696;

                        Var_151 = (O_4 & Var_152);
                        succeeded = (Var_151 == (MR_Integer) 256);
                      }
                      if (!(succeeded))
                      {
                        MR_Integer Var_149;
                        MR_Integer Var_150 = (MR_Integer) 65280;

                        Var_149 = (O_4 & Var_150);
                        succeeded = (Var_149 == (MR_Integer) 2048);
                      }
                      if (succeeded)
                      {
                        MR_Integer BN_28;
                        MR_Integer Bit_29;
                        MR_Integer Var_158;
                        MR_Integer Var_159;
                        MR_Integer Var_160;
                        MR_Integer Var_161;
                        MR_Integer Var_162;
                        MR_Integer Var_163;
                        MR_Integer Var_164;
                        MR_Integer Var_166;
                        MR_Integer Var_167;
                        MR_Integer Var_169;
                        MR_Integer Var_170;
                        MR_Integer Var_171;
                        MR_Integer S_331;
                        MR_Integer E_332;
                        MR_Integer A_333;
                        MR_Integer F_334;
                        MR_Integer Var_153;
                        MR_Integer Var_154 = (MR_Integer) 256;
                        MR_Integer Var_172;

                        Var_153 = (O_4 & Var_154);
                        succeeded = (Var_153 == (MR_Integer) 0);
                        if (succeeded)
                          mercury_drive__fetch_3_p_0(&BN_28);
                        else
                          mercury_drive__rd_4_p_0(R_7, &BN_28);
                        succeeded = (M_8 == (MR_Integer) 0);
                        if (succeeded)
                          S_331 = (MR_Integer) 4;
                        else
                          S_331 = (MR_Integer) 1;
                        mercury_drive__operand_6_p_0(O_4, S_331, &E_332, &A_333);
                        Var_158 = (MR_Integer) 1;
                        Var_162 = (MR_Integer) 8;
                        Var_161 = (MR_Integer) ((MR_Unsigned) S_331 * (MR_Unsigned) Var_162);
                        Var_163 = (MR_Integer) 1;
                        Var_160 = (MR_Integer) ((MR_Unsigned) Var_161 - (MR_Unsigned) Var_163);
                        Var_159 = (BN_28 & Var_160);
                        Bit_29 = mercury__int__f_60_60_2_f_0(Var_158, Var_159);
                        Var_164 = (MR_Integer) 17;
                        mercury_drive__rd_4_p_0(Var_164, &F_334);
                        Var_166 = (MR_Integer) 17;
                        Var_170 = (MR_Integer) 65531;
                        Var_169 = (F_334 & Var_170);
                        Var_172 = (A_333 & Bit_29);
                        succeeded = (Var_172 == (MR_Integer) 0);
                        if (succeeded)
                          Var_171 = (MR_Integer) 4;
                        else
                          Var_171 = (MR_Integer) 0;
                        Var_167 = (Var_169 | Var_171);
                        mercury_drive__wr_4_p_0(Var_166, Var_167);
                        succeeded = (Q_10 == (MR_Integer) 1);
                        if (succeeded)
                        {
                          MR_Integer Var_173 = (A_333 ^ Bit_29);

                          mercury_drive__dst_5_p_0(E_332, S_331, Var_173);
                        }
                        else
                        {
                          succeeded = (Q_10 == (MR_Integer) 2);
                          if (succeeded)
                          {
                            MR_Integer Var_175;
                            MR_Integer Var_177 = ~(Bit_29);

                            Var_175 = (A_333 & Var_177);
                            mercury_drive__dst_5_p_0(E_332, S_331, Var_175);
                          }
                          else
                          {
                            succeeded = (Q_10 == (MR_Integer) 3);
                            if (succeeded)
                            {
                              MR_Integer Var_178 = (A_333 | Bit_29);

                              mercury_drive__dst_5_p_0(E_332, S_331, Var_178);
                            }
                          }
                        }
                      }
                      else
                      {
                        MR_Integer Var_183;
                        MR_Integer Var_184;
                        MR_Integer Var_185;
                        MR_Integer S_345;
                        MR_Integer E_347;
                        MR_Integer K_348;
                        MR_Integer B_349;
                        MR_Integer A_350;

                        S_345 = mercury_drive__siz_1_f_0(Q_10);
                        succeeded = (S_345 == (MR_Integer) 4);
                        if (succeeded)
                          mercury_drive__fetchlong_3_p_0(&B_349);
                        else
                          mercury_drive__fetch_3_p_0(&B_349);
                        mercury_drive__operand_6_p_0(O_4, S_345, &E_347, &A_350);
                        Var_184 = (MR_Integer) 8;
                        Var_183 = (O_4 >> Var_184);
                        Var_185 = (MR_Integer) 15;
                        K_348 = (Var_183 & Var_185);
                        succeeded = (K_348 == (MR_Integer) 0);
                        if (succeeded)
                        {
                          MR_Integer V_335 = (A_350 | B_349);

                          mercury_drive__dst_5_p_0(E_347, S_345, V_335);
                          mercury_drive__flags_4_p_0(S_345, V_335);
                        }
                        else
                        {
                          succeeded = (K_348 == (MR_Integer) 2);
                          if (succeeded)
                          {
                            MR_Integer V_336 = (A_350 & B_349);

                            mercury_drive__dst_5_p_0(E_347, S_345, V_336);
                            mercury_drive__flags_4_p_0(S_345, V_336);
                          }
                          else
                          {
                            succeeded = (K_348 == (MR_Integer) 10);
                            if (succeeded)
                            {
                              MR_Integer V_337 = (A_350 ^ B_349);

                              mercury_drive__dst_5_p_0(E_347, S_345, V_337);
                              mercury_drive__flags_4_p_0(S_345, V_337);
                            }
                            else
                            {
                              succeeded = (K_348 == (MR_Integer) 4);
                              if (succeeded)
                              {
                                MR_Integer Var_193;
                                MR_Integer Var_194;
                                MR_Integer V_338 = (MR_Integer) ((MR_Unsigned) A_350 - (MR_Unsigned) B_349);

                                mercury_drive__dst_5_p_0(E_347, S_345, V_338);
                                Var_193 = (MR_Integer) 1;
                                Var_194 = (MR_Integer) 1;
                                mercury_drive__mathflags_8_p_0(Var_193, S_345, A_350, B_349, V_338, Var_194);
                              }
                              else
                              {
                                succeeded = (K_348 == (MR_Integer) 6);
                                if (succeeded)
                                {
                                  MR_Integer Var_197;
                                  MR_Integer Var_198;
                                  MR_Integer V_339 = (MR_Integer) ((MR_Unsigned) A_350 + (MR_Unsigned) B_349);

                                  mercury_drive__dst_5_p_0(E_347, S_345, V_339);
                                  Var_197 = (MR_Integer) 0;
                                  Var_198 = (MR_Integer) 1;
                                  mercury_drive__mathflags_8_p_0(Var_197, S_345, A_350, B_349, V_339, Var_198);
                                }
                                else
                                {
                                  succeeded = (K_348 == (MR_Integer) 12);
                                  if (succeeded)
                                  {
                                    MR_Integer Var_200 = (MR_Integer) 1;
                                    MR_Integer Var_201 = (MR_Integer) ((MR_Unsigned) A_350 - (MR_Unsigned) B_349);
                                    MR_Integer Var_202 = (MR_Integer) 0;

                                    mercury_drive__mathflags_8_p_0(Var_200, S_345, A_350, B_349, Var_201, Var_202);
                                  }
                                  else
                                    mercury_drive__fault_3_p_0(O_4);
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
              succeeded = (G_6 == (MR_Integer) 4);
              if (succeeded)
                mercury_drive__misc_7_p_0(O_4, M_8, N_9, R_7, Q_10);
              else
              {
                MR_Integer Var_206;
                MR_Integer Var_207 = (MR_Integer) 61944;

                Var_206 = (O_4 & Var_207);
                succeeded = (Var_206 == (MR_Integer) 49472);
                if (succeeded)
                  mercury_drive__exchange_4_p_0(R_7, N_9);
                else
                {
                  MR_Integer Var_209;
                  MR_Integer Var_210 = (MR_Integer) 61944;

                  Var_209 = (O_4 & Var_210);
                  succeeded = (Var_209 == (MR_Integer) 49480);
                  if (succeeded)
                  {
                    MR_Integer Var_211;
                    MR_Integer Var_212;
                    MR_Integer Var_214 = (MR_Integer) 8;
                    MR_Integer Var_215;

                    Var_211 = (MR_Integer) ((MR_Unsigned) Var_214 + (MR_Unsigned) R_7);
                    Var_215 = (MR_Integer) 8;
                    Var_212 = (MR_Integer) ((MR_Unsigned) Var_215 + (MR_Unsigned) N_9);
                    mercury_drive__exchange_4_p_0(Var_211, Var_212);
                  }
                  else
                  {
                    MR_Integer Var_216;
                    MR_Integer Var_217 = (MR_Integer) 61944;

                    Var_216 = (O_4 & Var_217);
                    succeeded = (Var_216 == (MR_Integer) 49544);
                    if (succeeded)
                    {
                      MR_Integer Var_218;
                      MR_Integer Var_220 = (MR_Integer) 8;

                      Var_218 = (MR_Integer) ((MR_Unsigned) Var_220 + (MR_Unsigned) N_9);
                      mercury_drive__exchange_4_p_0(R_7, Var_218);
                    }
                    else
                    {
                      succeeded = (G_6 == (MR_Integer) 14);
                      if (succeeded)
                        mercury_drive__shifts_6_p_0(O_4, R_7, N_9, Q_10);
                      else
                      {
                        if ((((MR_Unsigned) ((MR_Integer) ((MR_Unsigned) G_6 - (MR_Unsigned) 8))) <= ((MR_Unsigned) 5)))
                          if (((MR_Unsigned) 59U & (((MR_Integer) 1 << ((MR_Integer) ((MR_Unsigned) G_6 - (MR_Unsigned) 8))))))
                            succeeded = MR_TRUE;
                          else
                            succeeded = MR_FALSE;
                        else
                          succeeded = MR_FALSE;
                        if (succeeded)
                        {
                          MR_Integer Op_30;
                          MR_Integer Var_222;
                          MR_Integer Var_223 = (MR_Integer) 6;
                          MR_Integer Var_224;

                          Var_222 = (O_4 >> Var_223);
                          Var_224 = (MR_Integer) 7;
                          Op_30 = (Var_222 & Var_224);
                          succeeded = (Q_10 == (MR_Integer) 3);
                          if (succeeded)
                          {
                            switch (G_6) {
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
                              MR_Integer Var_225 = (MR_Integer) 2;
                              MR_Integer B_400;
                              MR_Integer A_401;
                              MR_Integer Var_31;

                              mercury_drive__operand_6_p_0(O_4, Var_225, &Var_31, &B_400);
                              mercury_drive__rd_4_p_0(R_7, &A_401);
                              succeeded = (G_6 == (MR_Integer) 12);
                              if (succeeded)
                              {
                                MR_Integer Var_235;
                                MR_Integer V_388;

                                succeeded = (Op_30 == (MR_Integer) 7);
                                if (succeeded)
                                {
                                  MR_Integer Var_228;
                                  MR_Integer Var_229 = (MR_Integer) 2;
                                  MR_Integer Var_230;
                                  MR_Integer Var_231;

                                  Var_228 = mercury_drive__signed_2_f_0(A_401, Var_229);
                                  Var_231 = (MR_Integer) 2;
                                  Var_230 = mercury_drive__signed_2_f_0(B_400, Var_231);
                                  V_388 = (MR_Integer) ((MR_Unsigned) Var_228 * (MR_Unsigned) Var_230);
                                }
                                else
                                {
                                  MR_Integer Var_232;
                                  MR_Integer Var_233 = (MR_Integer) 65535;

                                  Var_232 = (A_401 & Var_233);
                                  V_388 = (MR_Integer) ((MR_Unsigned) Var_232 * (MR_Unsigned) B_400);
                                }
                                mercury_drive__wr_4_p_0(R_7, V_388);
                                Var_235 = (MR_Integer) 4;
                                mercury_drive__flags_4_p_0(Var_235, V_388);
                              }
                              else
                              {
                                succeeded = (B_400 == (MR_Integer) 0);
                                if (succeeded)
                                  mercury_drive__fault_3_p_0(O_4);
                                else
                                {
                                  MR_Integer Rem_32;
                                  MR_Integer D_391;

                                  succeeded = (Op_30 == (MR_Integer) 7);
                                  if (succeeded)
                                  {
                                    MR_Integer Var_238;
                                    MR_Integer Var_239 = (MR_Integer) 4;
                                    MR_Integer Var_240;
                                    MR_Integer Var_241;
                                    MR_Integer Var_242;
                                    MR_Integer Var_243;
                                    MR_Integer Var_244;
                                    MR_Integer Var_245;

                                    Var_238 = mercury_drive__signed_2_f_0(A_401, Var_239);
                                    Var_241 = (MR_Integer) 2;
                                    Var_240 = mercury_drive__signed_2_f_0(B_400, Var_241);
                                    D_391 = mercury__int__f_47_47_2_f_0(Var_238, Var_240);
                                    Var_243 = (MR_Integer) 4;
                                    Var_242 = mercury_drive__signed_2_f_0(A_401, Var_243);
                                    Var_245 = (MR_Integer) 2;
                                    Var_244 = mercury_drive__signed_2_f_0(B_400, Var_245);
                                    Rem_32 = mercury__int__rem_2_f_0(Var_242, Var_244);
                                  }
                                  else
                                  {
                                    D_391 = mercury__int__f_47_47_2_f_0(A_401, B_400);
                                    Rem_32 = mercury__int__rem_2_f_0(A_401, B_400);
                                  }
                                  switch (Op_30) {
                                    default:
                                      succeeded = MR_FALSE;
                                      break;
                                    case (MR_Integer) 3:
                                      {
                                        MR_Integer Var_246 = (MR_Integer) 65535;

                                        succeeded = (D_391 > Var_246);
                                      }
                                      break;
                                    case (MR_Integer) 7:
                                      {
                                        {
                                          MR_Integer Var_248 = (MR_Integer) -32768;

                                          succeeded = (D_391 < Var_248);
                                        }
                                        if (!(succeeded))
                                        {
                                          MR_Integer Var_247 = (MR_Integer) 32767;

                                          succeeded = (D_391 > Var_247);
                                        }
                                      }
                                      break;
                                  }
                                  if (succeeded)
                                  {
                                    MR_Integer Var_249 = (MR_Integer) 17;
                                    MR_Integer Var_251;
                                    MR_Integer Var_252;
                                    MR_Integer Var_254;
                                    MR_Integer Var_255;
                                    MR_Integer Var_256;
                                    MR_Integer F_389;

                                    mercury_drive__rd_4_p_0(Var_249, &F_389);
                                    Var_251 = (MR_Integer) 17;
                                    Var_255 = (MR_Integer) 65520;
                                    Var_254 = (F_389 & Var_255);
                                    Var_256 = (MR_Integer) 2;
                                    Var_252 = (Var_254 | Var_256);
                                    mercury_drive__wr_4_p_0(Var_251, Var_252);
                                  }
                                  else
                                  {
                                    MR_Integer Var_257;
                                    MR_Integer Var_259;
                                    MR_Integer Var_260 = (MR_Integer) 16;
                                    MR_Integer Var_261;
                                    MR_Integer Var_262;
                                    MR_Integer Var_263;

                                    Var_259 = (Rem_32 << Var_260);
                                    Var_262 = (MR_Integer) 65535;
                                    Var_261 = (D_391 & Var_262);
                                    Var_257 = (Var_259 | Var_261);
                                    mercury_drive__wr_4_p_0(R_7, Var_257);
                                    Var_263 = (MR_Integer) 2;
                                    mercury_drive__flags_4_p_0(Var_263, D_391);
                                  }
                                }
                              }
                            }
                            else
                            {
                              MR_Integer B0_34;
                              MR_Integer Var_266;
                              MR_Integer Var_268;
                              MR_Integer S_403;
                              MR_Integer B_404;
                              MR_Integer A_405;
                              MR_Integer Var_33;

                              succeeded = (Op_30 == (MR_Integer) 3);
                              if (succeeded)
                                S_403 = (MR_Integer) 2;
                              else
                                S_403 = (MR_Integer) 4;
                              mercury_drive__operand_6_p_0(O_4, S_403, &Var_33, &B0_34);
                              B_404 = mercury_drive__signed_2_f_0(B0_34, S_403);
                              Var_268 = (MR_Integer) 8;
                              Var_266 = (MR_Integer) ((MR_Unsigned) Var_268 + (MR_Unsigned) R_7);
                              mercury_drive__rd_4_p_0(Var_266, &A_405);
                              succeeded = (G_6 == (MR_Integer) 11);
                              if (succeeded)
                              {
                                MR_Integer Var_269 = (MR_Integer) 1;
                                MR_Integer Var_270 = (MR_Integer) 4;
                                MR_Integer Var_271 = (MR_Integer) ((MR_Unsigned) A_405 - (MR_Unsigned) B_404);
                                MR_Integer Var_272 = (MR_Integer) 0;

                                mercury_drive__mathflags_8_p_0(Var_269, Var_270, A_405, B_404, Var_271, Var_272);
                              }
                              else
                              {
                                MR_Integer Var_274;
                                MR_Integer Var_275;
                                MR_Integer Var_277 = (MR_Integer) 8;

                                Var_274 = (MR_Integer) ((MR_Unsigned) Var_277 + (MR_Unsigned) R_7);
                                succeeded = (G_6 == (MR_Integer) 9);
                                if (succeeded)
                                  Var_275 = (MR_Integer) ((MR_Unsigned) A_405 - (MR_Unsigned) B_404);
                                else
                                  Var_275 = (MR_Integer) ((MR_Unsigned) A_405 + (MR_Unsigned) B_404);
                                mercury_drive__wr_4_p_0(Var_274, Var_275);
                              }
                            }
                          }
                          else
                          {
                            MR_Integer EA_35;
                            MR_Integer DR_36;
                            MR_Integer Dest_37;
                            MR_Integer Var_279;
                            MR_Integer S_425;
                            MR_Integer E_427;
                            MR_Integer D_428;
                            MR_Integer B_429;
                            MR_Integer A_430;
                            MR_Integer Var_281;

                            S_425 = mercury_drive__siz_1_f_0(Q_10);
                            mercury_drive__operand_6_p_0(O_4, S_425, &E_427, &EA_35);
                            Var_279 = (MR_Integer) 16777216;
                            DR_36 = (MR_Integer) ((MR_Unsigned) Var_279 + (MR_Unsigned) R_7);
                            mercury_drive__src_5_p_0(DR_36, S_425, &D_428);
                            Var_281 = (MR_Integer) 4;
                            succeeded = (Op_30 < Var_281);
                            if (succeeded)
                            {
                              A_430 = D_428;
                              B_429 = EA_35;
                              Dest_37 = DR_36;
                            }
                            else
                            {
                              A_430 = EA_35;
                              B_429 = D_428;
                              Dest_37 = E_427;
                            }
                            succeeded = (G_6 == (MR_Integer) 8);
                            if (succeeded)
                            {
                              MR_Integer V_412 = (A_430 | B_429);

                              mercury_drive__dst_5_p_0(Dest_37, S_425, V_412);
                              mercury_drive__flags_4_p_0(S_425, V_412);
                            }
                            else
                            {
                              succeeded = (G_6 == (MR_Integer) 12);
                              if (succeeded)
                              {
                                MR_Integer V_413 = (A_430 & B_429);

                                mercury_drive__dst_5_p_0(Dest_37, S_425, V_413);
                                mercury_drive__flags_4_p_0(S_425, V_413);
                              }
                              else
                              {
                                MR_Integer Var_286;

                                succeeded = (G_6 == (MR_Integer) 11);
                                if (succeeded)
                                {
                                  Var_286 = (MR_Integer) 4;
                                  succeeded = (Op_30 >= Var_286);
                                }
                                if (succeeded)
                                {
                                  MR_Integer V_414 = (A_430 ^ B_429);

                                  mercury_drive__dst_5_p_0(Dest_37, S_425, V_414);
                                  mercury_drive__flags_4_p_0(S_425, V_414);
                                }
                                else
                                {
                                  succeeded = (G_6 == (MR_Integer) 11);
                                  if (succeeded)
                                  {
                                    MR_Integer Var_289 = (MR_Integer) 1;
                                    MR_Integer Var_290 = (MR_Integer) ((MR_Unsigned) A_430 - (MR_Unsigned) B_429);
                                    MR_Integer Var_291 = (MR_Integer) 0;

                                    mercury_drive__mathflags_8_p_0(Var_289, S_425, A_430, B_429, Var_290, Var_291);
                                  }
                                  else
                                  {
                                    MR_Integer Var_294;
                                    MR_Integer V_415;
                                    MR_Integer Sub_416;

                                    succeeded = (G_6 == (MR_Integer) 9);
                                    if (succeeded)
                                      Sub_416 = (MR_Integer) 1;
                                    else
                                      Sub_416 = (MR_Integer) 0;
                                    succeeded = (Sub_416 == (MR_Integer) 1);
                                    if (succeeded)
                                      V_415 = (MR_Integer) ((MR_Unsigned) A_430 - (MR_Unsigned) B_429);
                                    else
                                      V_415 = (MR_Integer) ((MR_Unsigned) A_430 + (MR_Unsigned) B_429);
                                    mercury_drive__dst_5_p_0(Dest_37, S_425, V_415);
                                    Var_294 = (MR_Integer) 1;
                                    mercury_drive__mathflags_8_p_0(Sub_416, S_425, A_430, B_429, V_415, Var_294);
                                  }
                                }
                              }
                            }
                          }
                        }
                        else
                          mercury_drive__fault_3_p_0(O_4);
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
mercury_drive__shifts_6_p_0(
  MR_Integer O_7,
  MR_Integer R_8,
  MR_Integer N_9,
  MR_Integer Q_10)
{
  {
    MR_bool succeeded = (Q_10 == (MR_Integer) 3);
    MR_Integer E_12;
    MR_Integer A_13;
    MR_Integer S_14;
    MR_Integer K_15;
    MR_Integer Count_16;
    MR_Integer F_18;
    MR_Integer Dir_19;
    MR_Integer V_20;
    MR_Integer C_21;
    MR_Integer X_22;
    MR_Integer OV_23;
    MR_Integer XF_24;
    MR_Integer CF_25;
    MR_Integer Var_42;
    MR_Integer Var_44;
    MR_Integer Var_45;
    MR_Integer Var_46;
    MR_Integer Var_47;
    MR_Integer Var_48;
    MR_Integer Var_49;
    MR_Integer Var_50;
    MR_Integer Var_51;
    MR_Integer Var_52;
    MR_Integer Var_59;
    MR_Integer Var_60;
    MR_Integer Var_62;
    MR_Integer Var_63;
    MR_Integer Var_64;
    MR_Integer Var_65;
    MR_Integer Var_66;
    MR_Integer Var_67;
    MR_Integer Var_68;
    MR_Integer Var_69;

    if (succeeded)
    {
      MR_Integer Var_28 = (MR_Integer) 2;
      MR_Integer Var_30;
      MR_Integer Var_31;
      MR_Integer Var_32;

      mercury_drive__operand_6_p_0(O_7, Var_28, &E_12, &A_13);
      S_14 = (MR_Integer) 2;
      Var_31 = (MR_Integer) 9;
      Var_30 = (O_7 >> Var_31);
      Var_32 = (MR_Integer) 3;
      K_15 = (Var_30 & Var_32);
      Count_16 = (MR_Integer) 1;
    }
    else
    {
      MR_Integer Var_33;
      MR_Integer Var_35;
      MR_Integer Var_36;
      MR_Integer Var_37;
      MR_Integer Var_38;
      MR_Integer Var_39;

      S_14 = mercury_drive__siz_1_f_0(Q_10);
      Var_33 = (MR_Integer) 16777216;
      E_12 = (MR_Integer) ((MR_Unsigned) Var_33 + (MR_Unsigned) N_9);
      mercury_drive__src_5_p_0(E_12, S_14, &A_13);
      Var_36 = (MR_Integer) 3;
      Var_35 = (O_7 >> Var_36);
      Var_37 = (MR_Integer) 3;
      K_15 = (Var_35 & Var_37);
      Var_39 = (MR_Integer) 32;
      Var_38 = (O_7 & Var_39);
      succeeded = (Var_38 == (MR_Integer) 0);
      if (succeeded)
      {
        succeeded = (R_8 == (MR_Integer) 0);
        if (succeeded)
          Count_16 = (MR_Integer) 8;
        else
          Count_16 = R_8;
      }
      else
      {
        MR_Integer C0_17;
        MR_Integer Var_41;

{
#define MR_PROC_LABEL mercury_drive__shifts_6_p_0

	MR_Integer I;
	MR_Integer V;
	MR_Word IO0;
	MR_Word IO;

	I = R_8 ;
	IO0 = (MR_Word)(MR_Integer) 0 ;
		{
V = md_cells[(unsigned) I]; IO = IO0;

		;}
#undef MR_PROC_LABEL
	 C0_17  = V;
}
        Var_41 = (MR_Integer) 63;
        Count_16 = (C0_17 & Var_41);
      }
    }
    Var_42 = (MR_Integer) 17;
{
#define MR_PROC_LABEL mercury_drive__shifts_6_p_0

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
	 F_18  = V;
}
    Var_45 = (MR_Integer) 8;
    Var_44 = (O_7 >> Var_45);
    Var_46 = (MR_Integer) 1;
    Dir_19 = (Var_44 & Var_46);
    Var_51 = (MR_Integer) 4;
    Var_50 = (F_18 >> Var_51);
    Var_52 = (MR_Integer) 1;
    Var_47 = (Var_50 & Var_52);
    Var_48 = (MR_Integer) 0;
    Var_49 = (MR_Integer) 0;
    mercury_drive__shift_n_12_p_0(Count_16, Dir_19, K_15, S_14, A_13, Var_47, Var_48, Var_49, &V_20, &C_21, &X_22, &OV_23);
    mercury_drive__dst_5_p_0(E_12, S_14, V_20);
    succeeded = (K_15 == (MR_Integer) 3);
    if (!(succeeded))
      succeeded = (Count_16 == (MR_Integer) 0);
    if (succeeded)
    {
      MR_Integer Var_54 = (MR_Integer) 16;

      XF_24 = (F_18 & Var_54);
    }
    else
    {
      MR_Integer Var_55 = (MR_Integer) 4;

      XF_24 = (X_22 << Var_55);
    }
    succeeded = (Count_16 == (MR_Integer) 0);
    if (succeeded)
      succeeded = (K_15 == (MR_Integer) 2);
    if (succeeded)
    {
      MR_Integer Var_56;
      MR_Integer Var_57 = (MR_Integer) 4;
      MR_Integer Var_58;

      Var_56 = (F_18 >> Var_57);
      Var_58 = (MR_Integer) 1;
      CF_25 = (Var_56 & Var_58);
    }
    else
      CF_25 = C_21;
    Var_59 = (MR_Integer) 17;
    Var_66 = (MR_Integer) 65504;
    Var_65 = (F_18 & Var_66);
    Var_64 = (Var_65 | XF_24);
    Var_67 = mercury_drive__nz_2_f_0(S_14, V_20);
    Var_63 = (Var_64 | Var_67);
    Var_69 = (MR_Integer) 1;
    Var_68 = (OV_23 << Var_69);
    Var_62 = (Var_63 | Var_68);
    Var_60 = (Var_62 | CF_25);
{
#define MR_PROC_LABEL mercury_drive__shifts_6_p_0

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
mercury_drive__misc_7_p_0(
  MR_Integer O_8,
  MR_Integer M_9,
  MR_Integer N_10,
  MR_Integer R_11,
  MR_Integer Q_12)
{
  {
    MR_bool succeeded = (O_8 == (MR_Integer) 20081);

    if (!(succeeded))
    {
      succeeded = (O_8 == (MR_Integer) 20082);
      if (succeeded)
      {
        MR_Integer F_14;
        MR_Integer Var_31;
        MR_Integer Var_33;
        MR_Integer Var_34;

        mercury_drive__fetch_3_p_0(&F_14);
        Var_31 = (MR_Integer) 17;
        mercury_drive__wr_4_p_0(Var_31, F_14);
        Var_33 = (MR_Integer) 18;
        Var_34 = (MR_Integer) 1;
        mercury_drive__wr_4_p_0(Var_33, Var_34);
      }
      else
      {
        succeeded = (O_8 == (MR_Integer) 20083);
        if (succeeded)
        {
          MR_Integer P_15;
          MR_Integer Var_36 = (MR_Integer) 2;
          MR_Integer Var_38;
          MR_Integer Var_40;
          MR_Integer Var_42;
          MR_Integer F_250;

          mercury_drive__pop_4_p_0(Var_36, &F_250);
          Var_38 = (MR_Integer) 4;
          mercury_drive__pop_4_p_0(Var_38, &P_15);
          Var_40 = (MR_Integer) 17;
          mercury_drive__wr_4_p_0(Var_40, F_250);
          Var_42 = (MR_Integer) 16;
          mercury_drive__wr_4_p_0(Var_42, P_15);
        }
        else
        {
          succeeded = (O_8 == (MR_Integer) 20085);
          if (succeeded)
          {
            MR_Integer Var_44 = (MR_Integer) 4;
            MR_Integer Var_46;
            MR_Integer P_251;

            mercury_drive__pop_4_p_0(Var_44, &P_251);
            Var_46 = (MR_Integer) 16;
            mercury_drive__wr_4_p_0(Var_46, P_251);
          }
          else
          {
            MR_Integer Var_48;
            MR_Integer Var_49 = (MR_Integer) 65528;

            Var_48 = (O_8 & Var_49);
            succeeded = (Var_48 == (MR_Integer) 20048);
            if (succeeded)
            {
              MR_Integer D_16;
              MR_Integer Old_17;
              MR_Integer SP_18;
              MR_Integer Var_51;
              MR_Integer Var_53;
              MR_Integer Var_54;
              MR_Integer Var_56;
              MR_Integer Var_58;
              MR_Integer Var_60;
              MR_Integer Var_61;
              MR_Integer Var_62;
              MR_Integer Var_64;
              MR_Integer Var_65;

              mercury_drive__fetch_3_p_0(&D_16);
              Var_53 = (MR_Integer) 8;
              Var_51 = (MR_Integer) ((MR_Unsigned) Var_53 + (MR_Unsigned) N_10);
              mercury_drive__rd_4_p_0(Var_51, &Old_17);
              Var_54 = (MR_Integer) 4;
              mercury_drive__push_4_p_0(Var_54, Old_17);
              Var_56 = (MR_Integer) 15;
              mercury_drive__rd_4_p_0(Var_56, &SP_18);
              Var_60 = (MR_Integer) 8;
              Var_58 = (MR_Integer) ((MR_Unsigned) Var_60 + (MR_Unsigned) N_10);
              mercury_drive__wr_4_p_0(Var_58, SP_18);
              Var_61 = (MR_Integer) 15;
              Var_65 = (MR_Integer) 2;
              Var_64 = mercury_drive__signed_2_f_0(D_16, Var_65);
              Var_62 = (MR_Integer) ((MR_Unsigned) SP_18 + (MR_Unsigned) Var_64);
              mercury_drive__wr_4_p_0(Var_61, Var_62);
            }
            else
            {
              MR_Integer Var_66;
              MR_Integer Var_67 = (MR_Integer) 65528;

              Var_66 = (O_8 & Var_67);
              succeeded = (Var_66 == (MR_Integer) 20056);
              if (succeeded)
              {
                MR_Integer Var_68;
                MR_Integer Var_70 = (MR_Integer) 8;
                MR_Integer Var_71;
                MR_Integer Var_73;
                MR_Integer Var_75;
                MR_Integer Var_77;
                MR_Integer Old_252;
                MR_Integer SP_253;

                Var_68 = (MR_Integer) ((MR_Unsigned) Var_70 + (MR_Unsigned) N_10);
                mercury_drive__rd_4_p_0(Var_68, &SP_253);
                Var_71 = (MR_Integer) 15;
                mercury_drive__wr_4_p_0(Var_71, SP_253);
                Var_73 = (MR_Integer) 4;
                mercury_drive__pop_4_p_0(Var_73, &Old_252);
                Var_77 = (MR_Integer) 8;
                Var_75 = (MR_Integer) ((MR_Unsigned) Var_77 + (MR_Unsigned) N_10);
                mercury_drive__wr_4_p_0(Var_75, Old_252);
              }
              else
              {
                MR_Integer Var_78;
                MR_Integer Var_79 = (MR_Integer) 65520;

                Var_78 = (O_8 & Var_79);
                succeeded = (Var_78 == (MR_Integer) 20064);
                if (succeeded)
                {
                  MR_Integer Var_80;
                  MR_Integer Var_81 = (MR_Integer) 8;

                  Var_80 = (O_8 & Var_81);
                  succeeded = (Var_80 == (MR_Integer) 0);
                  if (succeeded)
                  {
                    MR_Integer A_19;
                    MR_Integer Var_82;
                    MR_Integer Var_84 = (MR_Integer) 8;
                    MR_Integer Var_85;

                    Var_82 = (MR_Integer) ((MR_Unsigned) Var_84 + (MR_Unsigned) N_10);
                    mercury_drive__rd_4_p_0(Var_82, &A_19);
                    Var_85 = (MR_Integer) 51;
                    mercury_drive__wr_4_p_0(Var_85, A_19);
                  }
                  else
                  {
                    MR_Integer Var_87 = (MR_Integer) 51;
                    MR_Integer Var_89;
                    MR_Integer Var_91;
                    MR_Integer A_254;

                    mercury_drive__rd_4_p_0(Var_87, &A_254);
                    Var_91 = (MR_Integer) 8;
                    Var_89 = (MR_Integer) ((MR_Unsigned) Var_91 + (MR_Unsigned) N_10);
                    mercury_drive__wr_4_p_0(Var_89, A_254);
                  }
                }
                else
                {
                  MR_Integer Var_92;
                  MR_Integer Var_93 = (MR_Integer) 64384;
                  MR_Integer Var_94;

                  Var_92 = (O_8 & Var_93);
                  succeeded = (Var_92 == (MR_Integer) 18560);
                  if (succeeded)
                  {
                    Var_94 = (MR_Integer) 2;
                    succeeded = (M_9 >= Var_94);
                  }
                  if (succeeded)
                    mercury_drive__movem_5_p_0(O_8, M_9, N_10);
                  else
                  {
                    MR_Integer Var_96;
                    MR_Integer Var_97 = (MR_Integer) 65520;

                    Var_96 = (O_8 & Var_97);
                    succeeded = (Var_96 == (MR_Integer) 20032);
                    if (succeeded)
                    {
                      MR_Integer Handler_20;
                      MR_Integer Var_98 = (MR_Integer) 16;
                      MR_Integer Var_100;
                      MR_Integer Var_102;
                      MR_Integer Var_104;
                      MR_Integer Var_106;
                      MR_Integer Var_107;
                      MR_Integer Var_109;
                      MR_Integer Var_110;
                      MR_Integer Var_111;
                      MR_Integer Var_112;
                      MR_Integer Var_113;
                      MR_Integer Var_114;
                      MR_Integer Var_116;
                      MR_Integer Var_117;
                      MR_Integer Var_119;
                      MR_Integer F_255;
                      MR_Integer P_256;

                      mercury_drive__rd_4_p_0(Var_98, &P_256);
                      Var_100 = (MR_Integer) 17;
                      mercury_drive__rd_4_p_0(Var_100, &F_255);
                      Var_102 = (MR_Integer) 4;
                      mercury_drive__push_4_p_0(Var_102, P_256);
                      Var_104 = (MR_Integer) 2;
                      mercury_drive__push_4_p_0(Var_104, F_255);
                      Var_110 = (MR_Integer) 32;
                      Var_112 = (MR_Integer) 15;
                      Var_111 = (O_8 & Var_112);
                      Var_109 = (MR_Integer) ((MR_Unsigned) Var_110 + (MR_Unsigned) Var_111);
                      Var_113 = (MR_Integer) 4;
                      Var_106 = (MR_Integer) ((MR_Unsigned) Var_109 * (MR_Unsigned) Var_113);
                      Var_107 = (MR_Integer) 4;
                      mercury_drive__bus_read_5_p_0(Var_106, Var_107, &Handler_20);
                      Var_114 = (MR_Integer) 16;
                      mercury_drive__wr_4_p_0(Var_114, Handler_20);
                      Var_116 = (MR_Integer) 17;
                      Var_119 = (MR_Integer) 8192;
                      Var_117 = (F_255 | Var_119);
                      mercury_drive__wr_4_p_0(Var_116, Var_117);
                    }
                    else
                    {
                      succeeded = (O_8 == (MR_Integer) 20087);
                      if (succeeded)
                      {
                        MR_Integer C_21;
                        MR_Integer Var_120 = (MR_Integer) 2;
                        MR_Integer Var_122;
                        MR_Integer Var_124;
                        MR_Integer Var_126;
                        MR_Integer Var_127;
                        MR_Integer Var_129;
                        MR_Integer Var_130;
                        MR_Integer Var_131;
                        MR_Integer Var_132;
                        MR_Integer Var_133;
                        MR_Integer F_257;
                        MR_Integer P_258;

                        mercury_drive__pop_4_p_0(Var_120, &C_21);
                        Var_122 = (MR_Integer) 4;
                        mercury_drive__pop_4_p_0(Var_122, &P_258);
                        Var_124 = (MR_Integer) 17;
                        mercury_drive__rd_4_p_0(Var_124, &F_257);
                        Var_126 = (MR_Integer) 17;
                        Var_130 = (MR_Integer) 65280;
                        Var_129 = (F_257 & Var_130);
                        Var_132 = (MR_Integer) 31;
                        Var_131 = (C_21 & Var_132);
                        Var_127 = (Var_129 | Var_131);
                        mercury_drive__wr_4_p_0(Var_126, Var_127);
                        Var_133 = (MR_Integer) 16;
                        mercury_drive__wr_4_p_0(Var_133, P_258);
                      }
                      else
                      {
                        MR_Integer Var_135;
                        MR_Integer Var_136 = (MR_Integer) 65472;

                        Var_135 = (O_8 & Var_136);
                        succeeded = (Var_135 == (MR_Integer) 17600);
                        if (succeeded)
                        {
                          MR_Integer Var_137 = (MR_Integer) 2;
                          MR_Integer Var_139;
                          MR_Integer Var_141;
                          MR_Integer Var_142;
                          MR_Integer Var_144;
                          MR_Integer Var_145;
                          MR_Integer Var_146;
                          MR_Integer Var_147;
                          MR_Integer F_259;
                          MR_Integer C_260;
                          MR_Integer Var_22;

                          mercury_drive__operand_6_p_0(O_8, Var_137, &Var_22, &C_260);
                          Var_139 = (MR_Integer) 17;
                          mercury_drive__rd_4_p_0(Var_139, &F_259);
                          Var_141 = (MR_Integer) 17;
                          Var_145 = (MR_Integer) 65280;
                          Var_144 = (F_259 & Var_145);
                          Var_147 = (MR_Integer) 31;
                          Var_146 = (C_260 & Var_147);
                          Var_142 = (Var_144 | Var_146);
                          mercury_drive__wr_4_p_0(Var_141, Var_142);
                        }
                        else
                        {
                          {
                            MR_Integer Var_150;
                            MR_Integer Var_151 = (MR_Integer) 65472;

                            Var_150 = (O_8 & Var_151);
                            succeeded = (Var_150 == (MR_Integer) 20096);
                          }
                          if (!(succeeded))
                          {
                            MR_Integer Var_148;
                            MR_Integer Var_149 = (MR_Integer) 65472;

                            Var_148 = (O_8 & Var_149);
                            succeeded = (Var_148 == (MR_Integer) 20160);
                          }
                          if (succeeded)
                          {
                            MR_Integer E_23;
                            MR_Integer Var_152 = (MR_Integer) 4;
                            MR_Integer Var_160;
                            MR_Integer Var_154;
                            MR_Integer Var_155;

                            mercury_drive__ea_6_p_0(M_9, N_10, Var_152, &E_23);
                            Var_155 = (MR_Integer) 64;
                            Var_154 = (O_8 & Var_155);
                            succeeded = (Var_154 == (MR_Integer) 0);
                            if (succeeded)
                            {
                              MR_Integer Var_156 = (MR_Integer) 16;
                              MR_Integer Var_158;
                              MR_Integer P_261;

                              mercury_drive__rd_4_p_0(Var_156, &P_261);
                              Var_158 = (MR_Integer) 4;
                              mercury_drive__push_4_p_0(Var_158, P_261);
                            }
                            Var_160 = (MR_Integer) 16;
                            mercury_drive__wr_4_p_0(Var_160, E_23);
                          }
                          else
                          {
                            MR_Integer Var_162;
                            MR_Integer Var_163 = (MR_Integer) 61888;

                            Var_162 = (O_8 & Var_163);
                            succeeded = (Var_162 == (MR_Integer) 16832);
                            if (succeeded)
                            {
                              MR_Integer Var_164 = (MR_Integer) 4;
                              MR_Integer Var_166;
                              MR_Integer Var_168;
                              MR_Integer E_264;

                              mercury_drive__ea_6_p_0(M_9, N_10, Var_164, &E_264);
                              Var_168 = (MR_Integer) 8;
                              Var_166 = (MR_Integer) ((MR_Unsigned) Var_168 + (MR_Unsigned) R_11);
                              mercury_drive__wr_4_p_0(Var_166, E_264);
                            }
                            else
                            {
                              MR_Integer Var_169;
                              MR_Integer Var_170 = (MR_Integer) 65528;

                              Var_169 = (O_8 & Var_170);
                              succeeded = (Var_169 == (MR_Integer) 18496);
                              if (succeeded)
                              {
                                MR_Integer V_24;
                                MR_Integer Var_172;
                                MR_Integer Var_173;
                                MR_Integer Var_174;
                                MR_Integer Var_175;
                                MR_Integer Var_176;
                                MR_Integer Var_177;
                                MR_Integer Var_179;
                                MR_Integer A_265;

                                mercury_drive__rd_4_p_0(N_10, &A_265);
                                Var_174 = (MR_Integer) 16;
                                Var_173 = (A_265 << Var_174);
                                Var_176 = (MR_Integer) 16;
                                Var_175 = (A_265 >> Var_176);
                                Var_172 = (Var_173 | Var_175);
                                Var_177 = (MR_Integer) 4294967295;
                                V_24 = (Var_172 & Var_177);
                                mercury_drive__wr_4_p_0(N_10, V_24);
                                Var_179 = (MR_Integer) 4;
                                mercury_drive__flags_4_p_0(Var_179, V_24);
                              }
                              else
                              {
                                MR_Integer Var_181;
                                MR_Integer Var_182 = (MR_Integer) 65472;

                                Var_181 = (O_8 & Var_182);
                                succeeded = (Var_181 == (MR_Integer) 18496);
                                if (succeeded)
                                {
                                  MR_Integer Var_183 = (MR_Integer) 4;
                                  MR_Integer Var_185;
                                  MR_Integer E_266;

                                  mercury_drive__ea_6_p_0(M_9, N_10, Var_183, &E_266);
                                  Var_185 = (MR_Integer) 4;
                                  mercury_drive__push_4_p_0(Var_185, E_266);
                                }
                                else
                                {
                                  {
                                    MR_Integer Var_189;
                                    MR_Integer Var_190 = (MR_Integer) 65528;

                                    Var_189 = (O_8 & Var_190);
                                    succeeded = (Var_189 == (MR_Integer) 18560);
                                  }
                                  if (!(succeeded))
                                  {
                                    MR_Integer Var_187;
                                    MR_Integer Var_188 = (MR_Integer) 65528;

                                    Var_187 = (O_8 & Var_188);
                                    succeeded = (Var_187 == (MR_Integer) 18624);
                                  }
                                  if (succeeded)
                                  {
                                    MR_Integer S_25;
                                    MR_Integer Var_194;
                                    MR_Integer Var_195;
                                    MR_Integer Var_196;
                                    MR_Integer Var_198;
                                    MR_Integer A_267;
                                    MR_Integer V_268;
                                    MR_Integer Var_191;
                                    MR_Integer Var_192 = (MR_Integer) 64;

                                    Var_191 = (O_8 & Var_192);
                                    succeeded = (Var_191 == (MR_Integer) 0);
                                    if (succeeded)
                                      S_25 = (MR_Integer) 2;
                                    else
                                      S_25 = (MR_Integer) 4;
                                    mercury_drive__rd_4_p_0(N_10, &A_267);
                                    Var_195 = (MR_Integer) 2;
                                    Var_194 = (S_25 / Var_195);
                                    V_268 = mercury_drive__signed_2_f_0(A_267, Var_194);
                                    Var_198 = (MR_Integer) 16777216;
                                    Var_196 = (MR_Integer) ((MR_Unsigned) Var_198 + (MR_Unsigned) N_10);
                                    mercury_drive__dst_5_p_0(Var_196, S_25, V_268);
                                    mercury_drive__flags_4_p_0(S_25, V_268);
                                  }
                                  else
                                  {
                                    MR_Integer Var_200;
                                    MR_Integer Var_201 = (MR_Integer) 65472;

                                    Var_200 = (O_8 & Var_201);
                                    succeeded = (Var_200 == (MR_Integer) 18112);
                                    if (succeeded)
                                    {
                                      MR_Integer Var_202 = (MR_Integer) 2;
                                      MR_Integer Var_204;
                                      MR_Integer V_269;
                                      MR_Integer Var_26;

                                      mercury_drive__operand_6_p_0(O_8, Var_202, &Var_26, &V_269);
                                      Var_204 = (MR_Integer) 17;
                                      mercury_drive__wr_4_p_0(Var_204, V_269);
                                    }
                                    else
                                    {
                                      MR_Integer Var_206;
                                      MR_Integer Var_207 = (MR_Integer) 65472;

                                      Var_206 = (O_8 & Var_207);
                                      succeeded = (Var_206 == (MR_Integer) 16576);
                                      if (succeeded)
                                      {
                                        MR_Integer Var_208 = (MR_Integer) 2;
                                        MR_Integer Var_210;
                                        MR_Integer Var_212;
                                        MR_Integer F_270;
                                        MR_Integer E_271;

                                        mercury_drive__ea_6_p_0(M_9, N_10, Var_208, &E_271);
                                        Var_210 = (MR_Integer) 17;
                                        mercury_drive__rd_4_p_0(Var_210, &F_270);
                                        Var_212 = (MR_Integer) 2;
                                        mercury_drive__dst_5_p_0(E_271, Var_212, F_270);
                                      }
                                      else
                                      {
                                        MR_Integer Var_214;
                                        MR_Integer Var_215 = (MR_Integer) 65280;

                                        Var_214 = (O_8 & Var_215);
                                        succeeded = (Var_214 == (MR_Integer) 16896);
                                        if (succeeded)
                                        {
                                          MR_Integer Var_216;
                                          MR_Integer Var_218;
                                          MR_Integer Var_219;
                                          MR_Integer Var_221;
                                          MR_Integer Var_222;
                                          MR_Integer E_272;

                                          Var_216 = mercury_drive__siz_1_f_0(Q_12);
                                          mercury_drive__ea_6_p_0(M_9, N_10, Var_216, &E_272);
                                          Var_218 = mercury_drive__siz_1_f_0(Q_12);
                                          Var_219 = (MR_Integer) 0;
                                          mercury_drive__dst_5_p_0(E_272, Var_218, Var_219);
                                          Var_221 = mercury_drive__siz_1_f_0(Q_12);
                                          Var_222 = (MR_Integer) 0;
                                          mercury_drive__flags_4_p_0(Var_221, Var_222);
                                        }
                                        else
                                        {
                                          MR_Integer Var_224;
                                          MR_Integer Var_225 = (MR_Integer) 65280;

                                          Var_224 = (O_8 & Var_225);
                                          succeeded = (Var_224 == (MR_Integer) 18944);
                                          if (succeeded)
                                          {
                                            MR_Integer Var_226;
                                            MR_Integer Var_228;
                                            MR_Integer V_273;
                                            MR_Integer Var_27;

                                            Var_226 = mercury_drive__siz_1_f_0(Q_12);
                                            mercury_drive__operand_6_p_0(O_8, Var_226, &Var_27, &V_273);
                                            Var_228 = mercury_drive__siz_1_f_0(Q_12);
                                            mercury_drive__flags_4_p_0(Var_228, V_273);
                                          }
                                          else
                                          {
                                            MR_Integer Var_230;
                                            MR_Integer Var_231 = (MR_Integer) 65280;

                                            Var_230 = (O_8 & Var_231);
                                            succeeded = (Var_230 == (MR_Integer) 17408);
                                            if (succeeded)
                                            {
                                              MR_Integer Var_233;
                                              MR_Integer Var_235;
                                              MR_Integer Var_236;
                                              MR_Integer Var_237;
                                              MR_Integer Var_238;
                                              MR_Integer Var_239;
                                              MR_Integer Var_241;
                                              MR_Integer E_274;
                                              MR_Integer V_275;
                                              MR_Integer S_276;

                                              S_276 = mercury_drive__siz_1_f_0(Q_12);
                                              mercury_drive__operand_6_p_0(O_8, S_276, &E_274, &V_275);
                                              Var_235 = (MR_Integer) 0;
                                              Var_233 = (MR_Integer) ((MR_Unsigned) Var_235 - (MR_Unsigned) V_275);
                                              mercury_drive__dst_5_p_0(E_274, S_276, Var_233);
                                              Var_236 = (MR_Integer) 1;
                                              Var_237 = (MR_Integer) 0;
                                              Var_241 = (MR_Integer) 0;
                                              Var_238 = (MR_Integer) ((MR_Unsigned) Var_241 - (MR_Unsigned) V_275);
                                              Var_239 = (MR_Integer) 1;
                                              mercury_drive__mathflags_8_p_0(Var_236, S_276, Var_237, V_275, Var_238, Var_239);
                                            }
                                            else
                                            {
                                              MR_Integer Var_242;
                                              MR_Integer Var_243 = (MR_Integer) 65280;

                                              Var_242 = (O_8 & Var_243);
                                              succeeded = (Var_242 == (MR_Integer) 17920);
                                              if (succeeded)
                                              {
                                                MR_Integer Var_245;
                                                MR_Integer Var_247;
                                                MR_Integer E_277;
                                                MR_Integer V_278;
                                                MR_Integer S_279;

                                                S_279 = mercury_drive__siz_1_f_0(Q_12);
                                                mercury_drive__operand_6_p_0(O_8, S_279, &E_277, &V_278);
                                                Var_245 = ~(V_278);
                                                mercury_drive__dst_5_p_0(E_277, S_279, Var_245);
                                                Var_247 = ~(V_278);
                                                mercury_drive__flags_4_p_0(S_279, Var_247);
                                              }
                                              else
                                                mercury_drive__fault_3_p_0(O_8);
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
mercury_drive__movem_5_p_0(
  MR_Integer O_6,
  MR_Integer M_7,
  MR_Integer N_8)
{
  {
    MR_bool succeeded;
    MR_Integer Bits_10;
    MR_Integer S_11;
    MR_Integer Load_12;
    MR_Integer Addr_13;
    MR_Integer End_14;
    MR_Integer Var_20;
    MR_Integer Var_21;
    MR_Integer Var_22;
    MR_Integer Var_27;
    MR_Integer Var_18;
    MR_Integer Var_19;

    mercury_drive__fetch_3_p_0(&Bits_10);
    Var_19 = (MR_Integer) 64;
    Var_18 = (O_6 & Var_19);
    succeeded = (Var_18 == (MR_Integer) 0);
    if (succeeded)
      S_11 = (MR_Integer) 2;
    else
      S_11 = (MR_Integer) 4;
    Var_21 = (MR_Integer) 10;
    Var_20 = (O_6 >> Var_21);
    Var_22 = (MR_Integer) 1;
    Load_12 = (Var_20 & Var_22);
    switch (M_7) {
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
      MR_Integer Var_23;
      MR_Integer Var_25 = (MR_Integer) 8;

      Var_23 = (MR_Integer) ((MR_Unsigned) Var_25 + (MR_Unsigned) N_8);
{
#define MR_PROC_LABEL mercury_drive__movem_5_p_0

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
	 Addr_13  = V;
}
    }
    else
      mercury_drive__ea_6_p_0(M_7, N_8, S_11, &Addr_13);
    Var_27 = (MR_Integer) 0;
    mercury_drive__movem_regs_9_p_0(Var_27, Bits_10, S_11, M_7, Load_12, Addr_13, &End_14);
    switch (M_7) {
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
      MR_Integer Var_29;
      MR_Integer Var_31 = (MR_Integer) 8;

      Var_29 = (MR_Integer) ((MR_Unsigned) Var_31 + (MR_Unsigned) N_8);
{
#define MR_PROC_LABEL mercury_drive__movem_5_p_0

	MR_Integer I;
	MR_Integer V;
	MR_Word IO0;
	MR_Word IO;

	I = Var_29 ;
	V = End_14 ;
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
mercury_drive__movem_regs_9_p_0(
  MR_Integer I_10,
  MR_Integer B_11,
  MR_Integer S_12,
  MR_Integer M_13,
  MR_Integer L_14,
  MR_Integer A_15,
  MR_Integer * End_16)
{
  while (MR_TRUE)
  {
    MR_bool succeeded = (I_10 == (MR_Integer) 16);

    // setup for model_det tailcalls optimized into a loop
    ;
    if (succeeded)
      *End_16 = A_15;
    else
    {
      MR_Integer Next_20;
      MR_Integer Var_33;
      MR_Integer Var_35;
      MR_Integer Var_24;
      MR_Integer Var_25;
      MR_Integer Var_26 = (MR_Integer) 1;
      MR_Integer next_value_of_I_10;
      MR_Integer next_value_of_A_15;

      Var_25 = mercury__int__f_60_60_2_f_0(Var_26, I_10);
      Var_24 = (B_11 & Var_25);
      succeeded = (Var_24 != (MR_Integer) 0);
      if (succeeded)
      {
        MR_Integer R_18;
        MR_Integer At_19;

        succeeded = (M_13 == (MR_Integer) 4);
        if (succeeded)
        {
          MR_Integer Var_27 = (MR_Integer) 15;

          R_18 = (MR_Integer) ((MR_Unsigned) Var_27 - (MR_Unsigned) I_10);
          At_19 = (MR_Integer) ((MR_Unsigned) A_15 - (MR_Unsigned) S_12);
          Next_20 = At_19;
        }
        else
        {
          R_18 = I_10;
          At_19 = A_15;
          Next_20 = (MR_Integer) ((MR_Unsigned) A_15 + (MR_Unsigned) S_12);
        }
        succeeded = (L_14 == (MR_Integer) 1);
        if (succeeded)
        {
          MR_Integer V_21;
          MR_Integer Var_29;

          mercury_drive__bus_read_5_p_0(At_19, S_12, &V_21);
          Var_29 = mercury_drive__signed_2_f_0(V_21, S_12);
{
#define MR_PROC_LABEL mercury_drive__movem_regs_9_p_0

	MR_Integer I;
	MR_Integer V;
	MR_Word IO0;
	MR_Word IO;

	I = R_18 ;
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
          MR_Integer V_36;

{
#define MR_PROC_LABEL mercury_drive__movem_regs_9_p_0

	MR_Integer I;
	MR_Integer V;
	MR_Word IO0;
	MR_Word IO;

	I = R_18 ;
	IO0 = (MR_Word)(MR_Integer) 0 ;
		{
V = md_cells[(unsigned) I]; IO = IO0;

		;}
#undef MR_PROC_LABEL
	 V_36  = V;
}
          mercury_drive__bus_write_5_p_0(At_19, S_12, V_36);
        }
      }
      else
        Next_20 = A_15;
      Var_35 = (MR_Integer) 1;
      Var_33 = (MR_Integer) ((MR_Unsigned) I_10 + (MR_Unsigned) Var_35);
      // direct tailcall eliminated
      ;
      next_value_of_I_10 = Var_33;
      next_value_of_A_15 = Next_20;
      I_10 = next_value_of_I_10;
      A_15 = next_value_of_A_15;
      continue;
    }
    break;
  }
}

static void MR_CALL 
mercury_drive__pop_4_p_0(
  MR_Integer S_5,
  MR_Integer * V_6)
{
  {
    MR_Integer P_8;
    MR_Integer Var_11 = (MR_Integer) 15;
    MR_Integer Var_14;
    MR_Integer Var_15;

{
#define MR_PROC_LABEL mercury_drive__pop_4_p_0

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
	 P_8  = V;
}
    mercury_drive__bus_read_5_p_0(P_8, S_5, V_6);
    Var_14 = (MR_Integer) 15;
    Var_15 = (MR_Integer) ((MR_Unsigned) P_8 + (MR_Unsigned) S_5);
{
#define MR_PROC_LABEL mercury_drive__pop_4_p_0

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
mercury_drive__fault_3_p_0(
  MR_Integer O_4)
{
  {
    MR_Integer P_6;
    MR_Integer Var_9 = (MR_Integer) 19;
    MR_Integer Var_10;
    MR_Integer Var_12 = (MR_Integer) 1;
    MR_Integer Var_13;
    MR_Integer Var_15;
    MR_Integer Var_17;
    MR_Integer Var_18;

    Var_10 = (MR_Integer) ((MR_Unsigned) O_4 + (MR_Unsigned) Var_12);
{
#define MR_PROC_LABEL mercury_drive__fault_3_p_0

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
    Var_13 = (MR_Integer) 50;
{
#define MR_PROC_LABEL mercury_drive__fault_3_p_0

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
    Var_15 = (MR_Integer) 20;
{
#define MR_PROC_LABEL mercury_drive__fault_3_p_0

	MR_Integer I;
	MR_Integer V;
	MR_Word IO0;
	MR_Word IO;

	I = Var_15 ;
	V = P_6 ;
	IO0 = (MR_Word)(MR_Integer) 0 ;
		{
md_cells[(unsigned) I] = (unsigned) V; IO = IO0;

		;}
#undef MR_PROC_LABEL
}
    Var_17 = (MR_Integer) 18;
    Var_18 = (MR_Integer) 1;
{
#define MR_PROC_LABEL mercury_drive__fault_3_p_0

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
mercury_drive__push_4_p_0(
  MR_Integer S_5,
  MR_Integer V_6)
{
  {
    MR_Integer P_8;
    MR_Integer Var_11 = (MR_Integer) 15;
    MR_Integer Var_13;
    MR_Integer Var_14;
    MR_Integer Var_16;

{
#define MR_PROC_LABEL mercury_drive__push_4_p_0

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
	 P_8  = V;
}
    Var_13 = (MR_Integer) 15;
    Var_14 = (MR_Integer) ((MR_Unsigned) P_8 - (MR_Unsigned) S_5);
{
#define MR_PROC_LABEL mercury_drive__push_4_p_0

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
    Var_16 = (MR_Integer) ((MR_Unsigned) P_8 - (MR_Unsigned) S_5);
    mercury_drive__bus_write_5_p_0(Var_16, S_5, V_6);
  }
}

static void MR_CALL 
mercury_drive__cond_4_p_0(
  MR_Integer K_5,
  MR_Integer * T_6)
{
  {
    MR_bool succeeded;
    MR_Integer F_8;
    MR_Integer C_9;
    MR_Integer V_10;
    MR_Integer Z_11;
    MR_Integer N_12;
    MR_Integer Var_16 = (MR_Integer) 17;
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

{
#define MR_PROC_LABEL mercury_drive__cond_4_p_0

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
	 F_8  = V;
}
    Var_18 = (MR_Integer) 1;
    C_9 = (F_8 & Var_18);
    Var_20 = (MR_Integer) 1;
    Var_19 = (F_8 >> Var_20);
    Var_21 = (MR_Integer) 1;
    V_10 = (Var_19 & Var_21);
    Var_23 = (MR_Integer) 2;
    Var_22 = (F_8 >> Var_23);
    Var_24 = (MR_Integer) 1;
    Z_11 = (Var_22 & Var_24);
    Var_26 = (MR_Integer) 3;
    Var_25 = (F_8 >> Var_26);
    Var_27 = (MR_Integer) 1;
    N_12 = (Var_25 & Var_27);
    Var_28 = (MR_Integer) 2;
    succeeded = (K_5 < Var_28);
    if (succeeded)
    {
      MR_Integer Var_29 = (MR_Integer) 1;

      *T_6 = (MR_Integer) ((MR_Unsigned) Var_29 - (MR_Unsigned) K_5);
    }
    else
    {
      MR_Integer Pos_13;
      MR_Integer Var_47;
      MR_Integer Var_48;
      MR_Integer Var_30 = (MR_Integer) 4;

      succeeded = (K_5 < Var_30);
      if (succeeded)
      {
        MR_Integer Var_31 = (MR_Integer) 1;
        MR_Integer Var_32 = (C_9 | Z_11);

        Pos_13 = (MR_Integer) ((MR_Unsigned) Var_31 - (MR_Unsigned) Var_32);
      }
      else
      {
        MR_Integer Var_33 = (MR_Integer) 6;

        succeeded = (K_5 < Var_33);
        if (succeeded)
        {
          MR_Integer Var_34 = (MR_Integer) 1;

          Pos_13 = (MR_Integer) ((MR_Unsigned) Var_34 - (MR_Unsigned) C_9);
        }
        else
        {
          MR_Integer Var_35 = (MR_Integer) 8;

          succeeded = (K_5 < Var_35);
          if (succeeded)
          {
            MR_Integer Var_36 = (MR_Integer) 1;

            Pos_13 = (MR_Integer) ((MR_Unsigned) Var_36 - (MR_Unsigned) Z_11);
          }
          else
          {
            MR_Integer Var_37 = (MR_Integer) 10;

            succeeded = (K_5 < Var_37);
            if (succeeded)
            {
              MR_Integer Var_38 = (MR_Integer) 1;

              Pos_13 = (MR_Integer) ((MR_Unsigned) Var_38 - (MR_Unsigned) V_10);
            }
            else
            {
              MR_Integer Var_39 = (MR_Integer) 12;

              succeeded = (K_5 < Var_39);
              if (succeeded)
              {
                MR_Integer Var_40 = (MR_Integer) 1;

                Pos_13 = (MR_Integer) ((MR_Unsigned) Var_40 - (MR_Unsigned) N_12);
              }
              else
              {
                MR_Integer Var_41 = (MR_Integer) 14;

                succeeded = (K_5 < Var_41);
                if (succeeded)
                {
                  MR_Integer Var_42 = (MR_Integer) 1;
                  MR_Integer Var_43 = (N_12 ^ V_10);

                  Pos_13 = (MR_Integer) ((MR_Unsigned) Var_42 - (MR_Unsigned) Var_43);
                }
                else
                {
                  MR_Integer Var_44 = (MR_Integer) 1;
                  MR_Integer Var_45;
                  MR_Integer Var_46 = (N_12 ^ V_10);

                  Var_45 = (Z_11 | Var_46);
                  Pos_13 = (MR_Integer) ((MR_Unsigned) Var_44 - (MR_Unsigned) Var_45);
                }
              }
            }
          }
        }
      }
      Var_48 = (MR_Integer) 1;
      Var_47 = (K_5 & Var_48);
      *T_6 = (Pos_13 ^ Var_47);
    }
  }
}

static void MR_CALL 
mercury_drive__mathflags_8_p_0(
  MR_Integer Sub_9,
  MR_Integer S_10,
  MR_Integer A0_11,
  MR_Integer B0_12,
  MR_Integer V_13,
  MR_Integer X_14)
{
  {
    MR_bool succeeded;
    MR_Integer A_16;
    MR_Integer B_17;
    MR_Integer C_18;
    MR_Integer O_19;
    MR_Integer OV_20;
    MR_Integer F_21;
    MR_Integer XF_22;
    MR_Integer Var_25;
    MR_Integer Var_26;
    MR_Integer Var_36;
    MR_Integer Var_40;
    MR_Integer Var_41;
    MR_Integer Var_43;
    MR_Integer Var_44;
    MR_Integer Var_45;
    MR_Integer Var_46;
    MR_Integer Var_47;
    MR_Integer Var_48;
    MR_Integer Var_34;
    MR_Integer Var_35;

    Var_25 = mercury_drive__mask_1_f_0(S_10);
    A_16 = (A0_11 & Var_25);
    Var_26 = mercury_drive__mask_1_f_0(S_10);
    B_17 = (B0_12 & Var_26);
    succeeded = (Sub_9 == (MR_Integer) 1);
    if (succeeded)
    {
      MR_Integer Var_27;
      MR_Integer Var_28;

      succeeded = (B_17 > A_16);
      if (succeeded)
        C_18 = (MR_Integer) 1;
      else
        C_18 = (MR_Integer) 0;
      Var_27 = (A_16 ^ B_17);
      Var_28 = (A_16 ^ V_13);
      O_19 = (Var_27 & Var_28);
    }
    else
    {
      MR_Integer Var_31;
      MR_Integer Var_32;
      MR_Integer Var_33;
      MR_Integer Var_29 = (MR_Integer) ((MR_Unsigned) A_16 + (MR_Unsigned) B_17);
      MR_Integer Var_30;

      Var_30 = mercury_drive__mask_1_f_0(S_10);
      succeeded = (Var_29 > Var_30);
      if (succeeded)
        C_18 = (MR_Integer) 1;
      else
        C_18 = (MR_Integer) 0;
      Var_32 = (A_16 ^ B_17);
      Var_31 = ~(Var_32);
      Var_33 = (A_16 ^ V_13);
      O_19 = (Var_31 & Var_33);
    }
    Var_35 = mercury_drive__signbit_1_f_0(S_10);
    Var_34 = (O_19 & Var_35);
    succeeded = (Var_34 != (MR_Integer) 0);
    if (succeeded)
      OV_20 = (MR_Integer) 2;
    else
      OV_20 = (MR_Integer) 0;
    Var_36 = (MR_Integer) 17;
{
#define MR_PROC_LABEL mercury_drive__mathflags_8_p_0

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
	 F_21  = V;
}
    succeeded = (X_14 == (MR_Integer) 1);
    if (succeeded)
    {
      MR_Integer Var_38 = (MR_Integer) 4;

      XF_22 = (C_18 << Var_38);
    }
    else
    {
      MR_Integer Var_39 = (MR_Integer) 16;

      XF_22 = (F_21 & Var_39);
    }
    Var_40 = (MR_Integer) 17;
    Var_47 = (MR_Integer) 65504;
    Var_46 = (F_21 & Var_47);
    Var_45 = (Var_46 | XF_22);
    Var_48 = mercury_drive__nz_2_f_0(S_10, V_13);
    Var_44 = (Var_45 | Var_48);
    Var_43 = (Var_44 | OV_20);
    Var_41 = (Var_43 | C_18);
{
#define MR_PROC_LABEL mercury_drive__mathflags_8_p_0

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

static void MR_CALL 
mercury_drive__flags_4_p_0(
  MR_Integer S_5,
  MR_Integer V_6)
{
  {
    MR_Integer F_8;
    MR_Integer Var_11 = (MR_Integer) 17;
    MR_Integer Var_13;
    MR_Integer Var_14;
    MR_Integer Var_16;
    MR_Integer Var_17;
    MR_Integer Var_18;

{
#define MR_PROC_LABEL mercury_drive__flags_4_p_0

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
	 F_8  = V;
}
    Var_13 = (MR_Integer) 17;
    Var_17 = (MR_Integer) 65520;
    Var_16 = (F_8 & Var_17);
    Var_18 = mercury_drive__nz_2_f_0(S_5, V_6);
    Var_14 = (Var_16 | Var_18);
{
#define MR_PROC_LABEL mercury_drive__flags_4_p_0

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
mercury_drive__operand_6_p_0(
  MR_Integer O_7,
  MR_Integer S_8,
  MR_Integer * E_9,
  MR_Integer * V_10)
{
  {
    MR_Integer Var_14;
    MR_Integer Var_15;
    MR_Integer Var_17;
    MR_Integer Var_18 = (MR_Integer) 3;
    MR_Integer Var_19;
    MR_Integer Var_20;

    Var_17 = (O_7 >> Var_18);
    Var_19 = (MR_Integer) 7;
    Var_14 = (Var_17 & Var_19);
    Var_20 = (MR_Integer) 7;
    Var_15 = (O_7 & Var_20);
    mercury_drive__ea_6_p_0(Var_14, Var_15, S_8, E_9);
    mercury_drive__src_5_p_0(*E_9, S_8, V_10);
  }
}

static void MR_CALL 
mercury_drive__dst_5_p_0(
  MR_Integer E_6,
  MR_Integer S_7,
  MR_Integer V_8)
{
  {
    MR_bool succeeded;
    MR_Integer Var_14 = (MR_Integer) 16777216;

    succeeded = (E_6 >= Var_14);
    if (succeeded)
    {
      MR_Integer R_10;
      MR_Integer T_11;
      MR_Integer Var_15 = (MR_Integer) 16777216;
      MR_Integer Var_17;
      MR_Integer Var_19;
      MR_Integer Var_20;
      MR_Integer Var_21;
      MR_Integer Var_22;
      MR_Integer Var_23;

      R_10 = (MR_Integer) ((MR_Unsigned) E_6 - (MR_Unsigned) Var_15);
{
#define MR_PROC_LABEL mercury_drive__dst_5_p_0

	MR_Integer I;
	MR_Integer V;
	MR_Word IO0;
	MR_Word IO;

	I = R_10 ;
	IO0 = (MR_Word)(MR_Integer) 0 ;
		{
V = md_cells[(unsigned) I]; IO = IO0;

		;}
#undef MR_PROC_LABEL
	 T_11  = V;
}
      Var_21 = mercury_drive__mask_1_f_0(S_7);
      Var_20 = ~(Var_21);
      Var_19 = (T_11 & Var_20);
      Var_23 = mercury_drive__mask_1_f_0(S_7);
      Var_22 = (V_8 & Var_23);
      Var_17 = (Var_19 | Var_22);
{
#define MR_PROC_LABEL mercury_drive__dst_5_p_0

	MR_Integer I;
	MR_Integer V;
	MR_Word IO0;
	MR_Word IO;

	I = R_10 ;
	V = Var_17 ;
	IO0 = (MR_Word)(MR_Integer) 0 ;
		{
md_cells[(unsigned) I] = (unsigned) V; IO = IO0;

		;}
#undef MR_PROC_LABEL
}
    }
    else
      mercury_drive__bus_write_5_p_0(E_6, S_7, V_8);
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
    MR_Integer Var_15 = (MR_Integer) 16777215;
    MR_Integer Var_16;

    // setup for model_det tailcalls optimized into a loop
    ;
    A_10 = (A0_6 & Var_15);
    Var_16 = mercury_drive__mask_1_f_0(S_7);
    V_11 = (V0_8 & Var_16);
    succeeded = (S_7 == (MR_Integer) 4);
    if (succeeded)
    {
      MR_Integer Var_17 = (MR_Integer) 2;
      MR_Integer Var_18;
      MR_Integer Var_20 = (MR_Integer) 16;
      MR_Integer Var_21;
      MR_Integer Var_22;
      MR_Integer Var_24;
      MR_Integer next_value_of_A0_6;
      MR_Integer next_value_of_S_7;
      MR_Integer next_value_of_V0_8;

      Var_18 = (V_11 >> Var_20);
      mercury_drive__bus_write_5_p_0(A_10, Var_17, Var_18);
      Var_24 = (MR_Integer) 2;
      Var_21 = (MR_Integer) ((MR_Unsigned) A_10 + (MR_Unsigned) Var_24);
      Var_22 = (MR_Integer) 2;
      // direct tailcall eliminated
      ;
      next_value_of_A0_6 = Var_21;
      next_value_of_S_7 = Var_22;
      next_value_of_V0_8 = V_11;
      A0_6 = next_value_of_A0_6;
      S_7 = next_value_of_S_7;
      V0_8 = next_value_of_V0_8;
      continue;
    }
    else
    {
      MR_Integer Var_25 = (MR_Integer) 14680064;

      succeeded = (A_10 >= Var_25);
      if (succeeded)
      {
        succeeded = (S_7 == (MR_Integer) 1);
        if (succeeded)
        {
          MR_Integer Var_26;
          MR_Integer Var_28 = (MR_Integer) 256;
          MR_Integer Var_29;
          MR_Integer Var_30 = (MR_Integer) 65535;

          Var_29 = (A_10 & Var_30);
          Var_26 = (MR_Integer) ((MR_Unsigned) Var_28 + (MR_Unsigned) Var_29);
          mercury_drive__wr_4_p_0(Var_26, V_11);
        }
        else
        {
          MR_Integer Var_31;
          MR_Integer Var_32;
          MR_Integer Var_34 = (MR_Integer) 256;
          MR_Integer Var_35;
          MR_Integer Var_36 = (MR_Integer) 65535;
          MR_Integer Var_37;
          MR_Integer Var_38;
          MR_Integer Var_39;
          MR_Integer Var_41;
          MR_Integer Var_42;
          MR_Integer Var_43;
          MR_Integer Var_44;
          MR_Integer Var_45;
          MR_Integer Var_46;

          Var_35 = (A_10 & Var_36);
          Var_31 = (MR_Integer) ((MR_Unsigned) Var_34 + (MR_Unsigned) Var_35);
          Var_37 = (MR_Integer) 8;
          Var_32 = (V_11 >> Var_37);
          mercury_drive__wr_4_p_0(Var_31, Var_32);
          Var_41 = (MR_Integer) 256;
          Var_44 = (MR_Integer) 1;
          Var_43 = (MR_Integer) ((MR_Unsigned) A_10 + (MR_Unsigned) Var_44);
          Var_45 = (MR_Integer) 65535;
          Var_42 = (Var_43 & Var_45);
          Var_38 = (MR_Integer) ((MR_Unsigned) Var_41 + (MR_Unsigned) Var_42);
          Var_46 = (MR_Integer) 255;
          Var_39 = (V_11 & Var_46);
          mercury_drive__wr_4_p_0(Var_38, Var_39);
        }
      }
      else
      {
        MR_Integer Var_47 = (MR_Integer) 12582912;
        MR_Integer Var_48;

        succeeded = (A_10 >= Var_47);
        if (succeeded)
        {
          Var_48 = (MR_Integer) 14680064;
          succeeded = (A_10 < Var_48);
        }
        if (succeeded)
        {
          MR_Integer P_12;
          MR_Integer Var_49 = (MR_Integer) 31;
          MR_Integer Var_50;

          P_12 = (A_10 & Var_49);
          Var_50 = (MR_Integer) 4;
          succeeded = (P_12 < Var_50);
          if (succeeded)
            mercury_drive__vdp_data_3_p_0(V_11);
          else
          {
            MR_Integer Var_52 = (MR_Integer) 8;

            succeeded = (P_12 < Var_52);
            if (succeeded)
              mercury_drive__vdp_control_3_p_0(V_11);
            else
            {
              MR_Integer Var_54 = (MR_Integer) 16;
              MR_Integer Var_55;

              succeeded = (P_12 >= Var_54);
              if (succeeded)
              {
                Var_55 = (MR_Integer) 23;
                succeeded = (P_12 <= Var_55);
              }
              if (succeeded)
              {
                MR_Integer Var_56;
                MR_Integer Var_58 = (MR_Integer) 255;

                Var_56 = (V_11 & Var_58);
                mercury_drive__psg_write_3_p_0(Var_56);
              }
            }
          }
        }
        else
        {
          succeeded = (A_10 == (MR_Integer) 10551299);
          if (succeeded)
          {
            MR_Integer Var_59 = (MR_Integer) 31;
            MR_Integer Var_60;
            MR_Integer Var_62 = (MR_Integer) 127;

            Var_60 = (V_11 & Var_62);
            mercury_drive__wr_4_p_0(Var_59, Var_60);
          }
          else
          {
            succeeded = (A_10 == (MR_Integer) 10551305);
            if (succeeded)
            {
              MR_Integer Var_63 = (MR_Integer) 32;
              MR_Integer Var_64;
              MR_Integer Var_66 = (MR_Integer) 127;

              Var_64 = (V_11 & Var_66);
              mercury_drive__wr_4_p_0(Var_63, Var_64);
            }
            else
            {
              succeeded = (A_10 == (MR_Integer) 10555648);
              if (succeeded)
              {
                MR_Integer Var_67 = (MR_Integer) 41;
                MR_Integer Var_68;

                succeeded = (V_11 == (MR_Integer) 0);
                if (succeeded)
                  Var_68 = (MR_Integer) 0;
                else
                  Var_68 = (MR_Integer) 1;
                mercury_drive__wr_4_p_0(Var_67, Var_68);
              }
              else
              {
                succeeded = (A_10 == (MR_Integer) 10555904);
                if (succeeded)
                {
                  MR_Integer Var_70 = (MR_Integer) 42;
                  MR_Integer Var_71;

                  succeeded = (V_11 == (MR_Integer) 0);
                  if (succeeded)
                    Var_71 = (MR_Integer) 0;
                  else
                    Var_71 = (MR_Integer) 1;
                  mercury_drive__wr_4_p_0(Var_70, Var_71);
                  succeeded = (V_11 == (MR_Integer) 0);
                  if (succeeded)
                  {
                    MR_Integer Var_73 = (MR_Integer) 133376;
                    MR_Integer Var_74;
                    MR_Integer Var_76 = (MR_Integer) 133376;
                    MR_Integer Var_77 = (MR_Integer) 41;
                    MR_Integer Var_78;
                    MR_Integer Var_79;
                    MR_Integer Var_81;
                    MR_Integer Var_82;

                    Var_74 = (MR_Integer) ((MR_Unsigned) Var_76 + (MR_Unsigned) Var_77);
                    mercury_drive__clear_4_p_0(Var_73, Var_74);
                    Var_81 = (MR_Integer) 133376;
                    Var_82 = (MR_Integer) 10;
                    Var_78 = (MR_Integer) ((MR_Unsigned) Var_81 + (MR_Unsigned) Var_82);
                    Var_79 = (MR_Integer) 65535;
                    mercury_drive__wr_4_p_0(Var_78, Var_79);
                  }
                }
                else
                {
                  MR_Integer Var_83 = (MR_Integer) 10485760;
                  MR_Integer Var_84;

                  succeeded = (A_10 >= Var_83);
                  if (succeeded)
                  {
                    Var_84 = (MR_Integer) 10493952;
                    succeeded = (A_10 < Var_84);
                  }
                  if (succeeded)
                  {
                    MR_Integer Var_85;
                    MR_Integer Var_86;
                    MR_Integer Var_88 = (MR_Integer) 135168;
                    MR_Integer Var_89;
                    MR_Integer Var_90 = (MR_Integer) 8191;

                    Var_89 = (A_10 & Var_90);
                    Var_85 = (MR_Integer) ((MR_Unsigned) Var_88 + (MR_Unsigned) Var_89);
                    succeeded = (S_7 == (MR_Integer) 2);
                    if (succeeded)
                    {
                      MR_Integer Var_91 = (MR_Integer) 8;

                      Var_86 = (V_11 >> Var_91);
                    }
                    else
                      Var_86 = V_11;
                    mercury_drive__wr_4_p_0(Var_85, Var_86);
                  }
                  else
                  {
                    MR_Integer Var_92 = (MR_Integer) 10502144;
                    MR_Integer Var_93;

                    succeeded = (A_10 >= Var_92);
                    if (succeeded)
                    {
                      Var_93 = (MR_Integer) 10502147;
                      succeeded = (A_10 <= Var_93);
                    }
                    if (succeeded)
                    {
                      MR_Integer Var_94;
                      MR_Integer Var_95;
                      MR_Integer Var_97 = (MR_Integer) 3;
                      MR_Integer Var_98;

                      Var_94 = (A_10 & Var_97);
                      Var_98 = (MR_Integer) 255;
                      Var_95 = (V_11 & Var_98);
                      mercury_drive__ym_write_4_p_0(Var_94, Var_95);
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
    MR_Integer Var_11 = (MR_Integer) 0;

    // setup for model_det tailcalls optimized into a loop
    ;
    succeeded = (N_5 > Var_11);
    if (succeeded)
    {
      MR_Integer W_8;
      MR_Integer Var_31;
      MR_Integer Var_32;
      MR_Integer Var_34;
      MR_Integer Var_35;
      MR_Integer Var_12;
      MR_Integer Var_13;
      MR_Integer Var_14 = (MR_Integer) 16777215;
      MR_Integer next_value_of_N_5;
      MR_Integer next_value_of_A_6;

      Var_12 = (A_6 & Var_14);
      Var_13 = (MR_Integer) 4194304;
      succeeded = (Var_12 < Var_13);
      if (succeeded)
      {
        MR_Integer Var_15;
        MR_Integer Var_16;
        MR_Integer Var_17;
        MR_Integer Var_18 = (MR_Integer) 16777215;
        MR_Integer Var_19;
        MR_Integer Var_20;
        MR_Integer Var_21;
        MR_Integer Var_22;
        MR_Integer Var_23;
        MR_Integer Var_24;

        Var_17 = (A_6 & Var_18);
{
#define MR_PROC_LABEL mercury_drive__dma_words_4_p_0

	MR_Integer I;
	MR_Integer V;

	I = Var_17 ;
		{
V = (unsigned long long) I < md_rom_size ? md_rom[(unsigned)I] : 255;

		;}
#undef MR_PROC_LABEL
	 Var_16  = V;
}
        Var_19 = (MR_Integer) 8;
        Var_15 = (Var_16 << Var_19);
        Var_23 = (MR_Integer) 1;
        Var_22 = (MR_Integer) ((MR_Unsigned) A_6 + (MR_Unsigned) Var_23);
        Var_24 = (MR_Integer) 16777215;
        Var_21 = (Var_22 & Var_24);
{
#define MR_PROC_LABEL mercury_drive__dma_words_4_p_0

	MR_Integer I;
	MR_Integer V;

	I = Var_21 ;
		{
V = (unsigned long long) I < md_rom_size ? md_rom[(unsigned)I] : 255;

		;}
#undef MR_PROC_LABEL
	 Var_20  = V;
}
        W_8 = (Var_15 | Var_20);
      }
      else
      {
        MR_Integer Var_25;
        MR_Integer Var_26;
        MR_Integer Var_27 = (MR_Integer) 16777215;

        Var_25 = (A_6 & Var_27);
        Var_26 = (MR_Integer) 14680064;
        succeeded = (Var_25 >= Var_26);
        if (succeeded)
        {
          MR_Integer Var_28 = (MR_Integer) 2;

          mercury_drive__bus_read_5_p_0(A_6, Var_28, &W_8);
        }
        else
          W_8 = (MR_Integer) 0;
      }
      mercury_drive__vdp_data_3_p_0(W_8);
      Var_34 = (MR_Integer) 1;
      Var_31 = (MR_Integer) ((MR_Unsigned) N_5 - (MR_Unsigned) Var_34);
      Var_35 = (MR_Integer) 2;
      Var_32 = (MR_Integer) ((MR_Unsigned) A_6 + (MR_Unsigned) Var_35);
      // direct tailcall eliminated
      ;
      next_value_of_N_5 = Var_31;
      next_value_of_A_6 = Var_32;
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
mercury_drive__src_5_p_0(
  MR_Integer E_6,
  MR_Integer S_7,
  MR_Integer * V_8)
{
  {
    MR_bool succeeded;
    MR_Integer Var_13 = (MR_Integer) 16777216;

    succeeded = (E_6 >= Var_13);
    if (succeeded)
    {
      MR_Integer T_10;
      MR_Integer Var_14;
      MR_Integer Var_16 = (MR_Integer) 16777216;
      MR_Integer Var_17;

      Var_14 = (MR_Integer) ((MR_Unsigned) E_6 - (MR_Unsigned) Var_16);
{
#define MR_PROC_LABEL mercury_drive__src_5_p_0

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
	 T_10  = V;
}
      Var_17 = mercury_drive__mask_1_f_0(S_7);
      *V_8 = (T_10 & Var_17);
    }
    else
      mercury_drive__bus_read_5_p_0(E_6, S_7, V_8);
  }
}

static void MR_CALL 
mercury_drive__ea_6_p_0(
  MR_Integer M_7,
  MR_Integer R_8,
  MR_Integer S_9,
  MR_Integer * E_10)
{
  {
    MR_bool succeeded;
    MR_Integer Var_18 = (MR_Integer) 2;

    succeeded = (M_7 < Var_18);
    if (succeeded)
    {
      MR_Integer Var_19;
      MR_Integer Var_20 = (MR_Integer) 16777216;
      MR_Integer Var_21;
      MR_Integer Var_22 = (MR_Integer) 3;

      Var_21 = (M_7 << Var_22);
      Var_19 = (MR_Integer) ((MR_Unsigned) Var_20 + (MR_Unsigned) Var_21);
      *E_10 = (MR_Integer) ((MR_Unsigned) Var_19 + (MR_Unsigned) R_8);
    }
    else
    {
      MR_Integer Var_23 = (MR_Integer) 7;

      succeeded = (M_7 < Var_23);
      if (succeeded)
      {
        MR_Integer B_12;
        MR_Integer Step_13;
        MR_Integer Var_24;
        MR_Integer Var_26 = (MR_Integer) 8;

        Var_24 = (MR_Integer) ((MR_Unsigned) Var_26 + (MR_Unsigned) R_8);
{
#define MR_PROC_LABEL mercury_drive__ea_6_p_0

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
	 B_12  = V;
}
        succeeded = (R_8 == (MR_Integer) 7);
        if (succeeded)
          succeeded = (S_9 == (MR_Integer) 1);
        if (succeeded)
          Step_13 = (MR_Integer) 2;
        else
          Step_13 = S_9;
        succeeded = (M_7 == (MR_Integer) 2);
        if (succeeded)
        {
          MR_Integer Var_27 = (MR_Integer) 16777215;

          *E_10 = (B_12 & Var_27);
        }
        else
        {
          succeeded = (M_7 == (MR_Integer) 3);
          if (succeeded)
          {
            MR_Integer Var_28 = (MR_Integer) 16777215;
            MR_Integer Var_29;
            MR_Integer Var_30;
            MR_Integer Var_32;

            *E_10 = (B_12 & Var_28);
            Var_32 = (MR_Integer) 8;
            Var_29 = (MR_Integer) ((MR_Unsigned) Var_32 + (MR_Unsigned) R_8);
            Var_30 = (MR_Integer) ((MR_Unsigned) B_12 + (MR_Unsigned) Step_13);
{
#define MR_PROC_LABEL mercury_drive__ea_6_p_0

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
          }
          else
          {
            succeeded = (M_7 == (MR_Integer) 4);
            if (succeeded)
            {
              MR_Integer Var_33 = (MR_Integer) ((MR_Unsigned) B_12 - (MR_Unsigned) Step_13);
              MR_Integer Var_34 = (MR_Integer) 16777215;
              MR_Integer Var_35;
              MR_Integer Var_36;
              MR_Integer Var_38;

              *E_10 = (Var_33 & Var_34);
              Var_38 = (MR_Integer) 8;
              Var_35 = (MR_Integer) ((MR_Unsigned) Var_38 + (MR_Unsigned) R_8);
              Var_36 = (MR_Integer) ((MR_Unsigned) B_12 - (MR_Unsigned) Step_13);
{
#define MR_PROC_LABEL mercury_drive__ea_6_p_0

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
              succeeded = (M_7 == (MR_Integer) 5);
              if (succeeded)
              {
                MR_Integer D_14;
                MR_Integer Var_40;
                MR_Integer Var_41;
                MR_Integer Var_42;
                MR_Integer Var_43;

                mercury_drive__fetch_3_p_0(&D_14);
                Var_42 = (MR_Integer) 2;
                Var_41 = mercury_drive__signed_2_f_0(D_14, Var_42);
                Var_40 = (MR_Integer) ((MR_Unsigned) B_12 + (MR_Unsigned) Var_41);
                Var_43 = (MR_Integer) 16777215;
                *E_10 = (Var_40 & Var_43);
              }
              else
                mercury_drive__index_addr_4_p_0(B_12, E_10);
            }
          }
        }
      }
      else
      {
        succeeded = (R_8 == (MR_Integer) 0);
        if (succeeded)
        {
          MR_Integer Var_46;
          MR_Integer Var_47;
          MR_Integer Var_48;
          MR_Integer D_67;

          mercury_drive__fetch_3_p_0(&D_67);
          Var_47 = (MR_Integer) 2;
          Var_46 = mercury_drive__signed_2_f_0(D_67, Var_47);
          Var_48 = (MR_Integer) 16777215;
          *E_10 = (Var_46 & Var_48);
        }
        else
        {
          succeeded = (R_8 == (MR_Integer) 1);
          if (succeeded)
          {
            MR_Integer Var_50;
            MR_Integer D_68;

            mercury_drive__fetchlong_3_p_0(&D_68);
            Var_50 = (MR_Integer) 16777215;
            *E_10 = (D_68 & Var_50);
          }
          else
          {
            succeeded = (R_8 == (MR_Integer) 2);
            if (succeeded)
            {
              MR_Integer P_15;
              MR_Integer Var_51 = (MR_Integer) 16;
              MR_Integer Var_54;
              MR_Integer Var_55;
              MR_Integer Var_56;
              MR_Integer Var_57;
              MR_Integer D_69;

{
#define MR_PROC_LABEL mercury_drive__ea_6_p_0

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
	 P_15  = V;
}
              mercury_drive__fetch_3_p_0(&D_69);
              Var_56 = (MR_Integer) 2;
              Var_55 = mercury_drive__signed_2_f_0(D_69, Var_56);
              Var_54 = (MR_Integer) ((MR_Unsigned) P_15 + (MR_Unsigned) Var_55);
              Var_57 = (MR_Integer) 16777215;
              *E_10 = (Var_54 & Var_57);
            }
            else
            {
              succeeded = (R_8 == (MR_Integer) 3);
              if (succeeded)
              {
                MR_Integer Var_58 = (MR_Integer) 16;
                MR_Integer P_70;

{
#define MR_PROC_LABEL mercury_drive__ea_6_p_0

	MR_Integer I;
	MR_Integer V;
	MR_Word IO0;
	MR_Word IO;

	I = Var_58 ;
	IO0 = (MR_Word)(MR_Integer) 0 ;
		{
V = md_cells[(unsigned) I]; IO = IO0;

		;}
#undef MR_PROC_LABEL
	 P_70  = V;
}
                mercury_drive__index_addr_4_p_0(P_70, E_10);
              }
              else
              {
                MR_Integer Var_63;
                MR_Integer Var_65;
                MR_Integer Var_66;
                MR_Integer D_71;

                succeeded = (S_9 == (MR_Integer) 4);
                if (succeeded)
                  mercury_drive__fetchlong_3_p_0(&D_71);
                else
                  mercury_drive__fetch_3_p_0(&D_71);
                Var_63 = (MR_Integer) 49;
{
#define MR_PROC_LABEL mercury_drive__ea_6_p_0

	MR_Integer I;
	MR_Integer V;
	MR_Word IO0;
	MR_Word IO;

	I = Var_63 ;
	V = D_71 ;
	IO0 = (MR_Word)(MR_Integer) 0 ;
		{
md_cells[(unsigned) I] = (unsigned) V; IO = IO0;

		;}
#undef MR_PROC_LABEL
}
                Var_65 = (MR_Integer) 16777216;
                Var_66 = (MR_Integer) 49;
                *E_10 = (MR_Integer) ((MR_Unsigned) Var_65 + (MR_Unsigned) Var_66);
              }
            }
          }
        }
      }
    }
  }
}

static void MR_CALL 
mercury_drive__index_addr_4_p_0(
  MR_Integer Base_5,
  MR_Integer * A_6)
{
  {
    MR_bool succeeded;
    MR_Integer E_8;
    MR_Integer X_9;
    MR_Integer I_10;
    MR_Integer Var_14;
    MR_Integer Var_16;
    MR_Integer Var_17;
    MR_Integer Var_18;
    MR_Integer Var_23;
    MR_Integer Var_24;
    MR_Integer Var_25;
    MR_Integer Var_26;
    MR_Integer Var_27;
    MR_Integer Var_19;
    MR_Integer Var_20;

    mercury_drive__fetch_3_p_0(&E_8);
    Var_17 = (MR_Integer) 12;
    Var_16 = (E_8 >> Var_17);
    Var_18 = (MR_Integer) 15;
    Var_14 = (Var_16 & Var_18);
{
#define MR_PROC_LABEL mercury_drive__index_addr_4_p_0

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
	 X_9  = V;
}
    Var_20 = (MR_Integer) 2048;
    Var_19 = (E_8 & Var_20);
    succeeded = (Var_19 == (MR_Integer) 0);
    if (succeeded)
    {
      MR_Integer Var_21 = (MR_Integer) 2;

      I_10 = mercury_drive__signed_2_f_0(X_9, Var_21);
    }
    else
    {
      MR_Integer Var_22 = (MR_Integer) 4;

      I_10 = mercury_drive__signed_2_f_0(X_9, Var_22);
    }
    Var_24 = (MR_Integer) ((MR_Unsigned) Base_5 + (MR_Unsigned) I_10);
    Var_26 = (MR_Integer) 1;
    Var_25 = mercury_drive__signed_2_f_0(E_8, Var_26);
    Var_23 = (MR_Integer) ((MR_Unsigned) Var_24 + (MR_Unsigned) Var_25);
    Var_27 = (MR_Integer) 16777215;
    *A_6 = (Var_23 & Var_27);
  }
}

static void MR_CALL 
mercury_drive__fetchlong_3_p_0(
  MR_Integer * V_4)
{
  {
    MR_Integer H_6;
    MR_Integer L_7;
    MR_Integer Var_12;
    MR_Integer Var_13;

    mercury_drive__fetch_3_p_0(&H_6);
    mercury_drive__fetch_3_p_0(&L_7);
    Var_13 = (MR_Integer) 16;
    Var_12 = (H_6 << Var_13);
    *V_4 = (Var_12 | L_7);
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

static void MR_CALL 
mercury_drive__fetch_3_p_0(
  MR_Integer * V_4)
{
  {
    MR_Integer P_6;
    MR_Integer Var_9 = (MR_Integer) 16;
    MR_Integer Var_11;
    MR_Integer Var_13;
    MR_Integer Var_14;
    MR_Integer Var_16;
    MR_Integer Var_17;
    MR_Integer Var_18;

{
#define MR_PROC_LABEL mercury_drive__fetch_3_p_0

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
    Var_11 = (MR_Integer) 2;
    mercury_drive__bus_read_5_p_0(P_6, Var_11, V_4);
    Var_13 = (MR_Integer) 16;
    Var_17 = (MR_Integer) 2;
    Var_16 = (MR_Integer) ((MR_Unsigned) P_6 + (MR_Unsigned) Var_17);
    Var_18 = (MR_Integer) 16777215;
    Var_14 = (Var_16 & Var_18);
{
#define MR_PROC_LABEL mercury_drive__fetch_3_p_0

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
      MR_Integer L_9;
      MR_Integer R_10;
      MR_Integer Var_13 = (MR_Integer) 0;
      MR_Integer Var_14 = (MR_Integer) 0;
      MR_Integer Var_16;
      MR_Integer Var_17;
      MR_Integer Var_18;
      MR_Integer Var_20;
      MR_Integer Var_21;
      MR_Integer Var_23;
      MR_Integer Var_24;
      MR_Integer Var_25;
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
      MR_Integer Var_37;
      MR_Integer Var_38;
      MR_Integer Var_39;
      MR_Integer Var_40;
      MR_Integer Var_41;
      MR_Integer Var_42;
      MR_Integer Var_44;
      MR_Integer next_value_of_I_5;

      mercury_drive__psg_sample_5_p_0(Var_13, Var_14, &P_8);
      Var_16 = (MR_Integer) 0;
      Var_17 = (MR_Integer) 0;
      Var_18 = (MR_Integer) 0;
      mercury_drive__fm_channels_7_p_0(Var_16, Var_17, Var_18, &L_9, &R_10);
      Var_23 = (MR_Integer) 294912;
      Var_25 = (MR_Integer) 2;
      Var_24 = (MR_Integer) ((MR_Unsigned) Var_25 * (MR_Unsigned) I_5);
      Var_20 = (MR_Integer) ((MR_Unsigned) Var_23 + (MR_Unsigned) Var_24);
      Var_26 = (MR_Integer) -32767;
      Var_28 = (MR_Integer) 32767;
      Var_29 = (MR_Integer) ((MR_Unsigned) P_8 + (MR_Unsigned) L_9);
      Var_27 = mercury__int__min_2_f_0(Var_28, Var_29);
      Var_21 = mercury__int__max_2_f_0(Var_26, Var_27);
{
#define MR_PROC_LABEL mercury_drive__samples_4_p_0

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
      Var_34 = (MR_Integer) 294912;
      Var_36 = (MR_Integer) 2;
      Var_35 = (MR_Integer) ((MR_Unsigned) Var_36 * (MR_Unsigned) I_5);
      Var_33 = (MR_Integer) ((MR_Unsigned) Var_34 + (MR_Unsigned) Var_35);
      Var_37 = (MR_Integer) 1;
      Var_30 = (MR_Integer) ((MR_Unsigned) Var_33 + (MR_Unsigned) Var_37);
      Var_38 = (MR_Integer) -32767;
      Var_40 = (MR_Integer) 32767;
      Var_41 = (MR_Integer) ((MR_Unsigned) P_8 + (MR_Unsigned) R_10);
      Var_39 = mercury__int__min_2_f_0(Var_40, Var_41);
      Var_31 = mercury__int__max_2_f_0(Var_38, Var_39);
{
#define MR_PROC_LABEL mercury_drive__samples_4_p_0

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
      Var_44 = (MR_Integer) 1;
      Var_42 = (MR_Integer) ((MR_Unsigned) I_5 + (MR_Unsigned) Var_44);
      // direct tailcall eliminated
      ;
      next_value_of_I_5 = Var_42;
      I_5 = next_value_of_I_5;
      continue;
    }
    break;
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
    MR_Integer SP_4;
    MR_Integer PC_5;
    MR_Integer Var_8 = (MR_Integer) 0;
    MR_Integer Var_9;
    MR_Integer Var_11 = (MR_Integer) 294912;
    MR_Integer Var_12 = (MR_Integer) 1600;
    MR_Integer Var_13;
    MR_Integer Var_14;
    MR_Integer Var_16;
    MR_Integer Var_17;
    MR_Integer Var_19;
    MR_Integer Var_21;
    MR_Integer Var_23;
    MR_Integer Var_24;
    MR_Integer Var_26;
    MR_Integer Var_27;
    MR_Integer Var_29;
    MR_Integer Var_30;
    MR_Integer Var_32;
    MR_Integer Var_33;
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
    MR_Integer Var_47;
    MR_Integer Var_48;
    MR_Integer Var_49;
    MR_Integer Var_50;
    MR_Integer Var_52;
    MR_Integer Var_53;
    MR_Integer Var_54;
    MR_Integer Var_55;
    MR_Integer Var_57;
    MR_Integer Var_58;

    Var_9 = (MR_Integer) ((MR_Unsigned) Var_11 + (MR_Unsigned) Var_12);
    mercury_drive__clear_4_p_0(Var_8, Var_9);
    Var_13 = (MR_Integer) 0;
    Var_14 = (MR_Integer) 4;
    mercury_drive__bus_read_5_p_0(Var_13, Var_14, &SP_4);
    Var_16 = (MR_Integer) 4;
    Var_17 = (MR_Integer) 4;
    mercury_drive__bus_read_5_p_0(Var_16, Var_17, &PC_5);
    Var_19 = (MR_Integer) 15;
{
#define MR_PROC_LABEL mercury_drive__reset_2_p_0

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
    Var_21 = (MR_Integer) 16;
{
#define MR_PROC_LABEL mercury_drive__reset_2_p_0

	MR_Integer I;
	MR_Integer V;
	MR_Word IO0;
	MR_Word IO;

	I = Var_21 ;
	V = PC_5 ;
	IO0 = (MR_Word)(MR_Integer) 0 ;
		{
md_cells[(unsigned) I] = (unsigned) V; IO = IO0;

		;}
#undef MR_PROC_LABEL
}
    Var_23 = (MR_Integer) 17;
    Var_24 = (MR_Integer) 9984;
{
#define MR_PROC_LABEL mercury_drive__reset_2_p_0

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
    Var_26 = (MR_Integer) 31;
    Var_27 = (MR_Integer) 64;
{
#define MR_PROC_LABEL mercury_drive__reset_2_p_0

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
    Var_32 = (MR_Integer) 131712;
    Var_33 = (MR_Integer) 15;
    Var_29 = (MR_Integer) ((MR_Unsigned) Var_32 + (MR_Unsigned) Var_33);
    Var_30 = (MR_Integer) 2;
{
#define MR_PROC_LABEL mercury_drive__reset_2_p_0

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
    Var_37 = (MR_Integer) 132096;
    Var_38 = (MR_Integer) 1;
    Var_34 = (MR_Integer) ((MR_Unsigned) Var_37 + (MR_Unsigned) Var_38);
    Var_35 = (MR_Integer) 15;
{
#define MR_PROC_LABEL mercury_drive__reset_2_p_0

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
    Var_42 = (MR_Integer) 132096;
    Var_43 = (MR_Integer) 3;
    Var_39 = (MR_Integer) ((MR_Unsigned) Var_42 + (MR_Unsigned) Var_43);
    Var_40 = (MR_Integer) 15;
{
#define MR_PROC_LABEL mercury_drive__reset_2_p_0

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
    Var_47 = (MR_Integer) 132096;
    Var_48 = (MR_Integer) 5;
    Var_44 = (MR_Integer) ((MR_Unsigned) Var_47 + (MR_Unsigned) Var_48);
    Var_45 = (MR_Integer) 15;
{
#define MR_PROC_LABEL mercury_drive__reset_2_p_0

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
    Var_52 = (MR_Integer) 132096;
    Var_53 = (MR_Integer) 7;
    Var_49 = (MR_Integer) ((MR_Unsigned) Var_52 + (MR_Unsigned) Var_53);
    Var_50 = (MR_Integer) 15;
{
#define MR_PROC_LABEL mercury_drive__reset_2_p_0

	MR_Integer I;
	MR_Integer V;
	MR_Word IO0;
	MR_Word IO;

	I = Var_49 ;
	V = Var_50 ;
	IO0 = (MR_Word)(MR_Integer) 0 ;
		{
md_cells[(unsigned) I] = (unsigned) V; IO = IO0;

		;}
#undef MR_PROC_LABEL
}
    Var_57 = (MR_Integer) 132096;
    Var_58 = (MR_Integer) 14;
    Var_54 = (MR_Integer) ((MR_Unsigned) Var_57 + (MR_Unsigned) Var_58);
    Var_55 = (MR_Integer) 32768;
{
#define MR_PROC_LABEL mercury_drive__reset_2_p_0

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

static void MR_CALL 
mercury_drive__bus_read_5_p_0(
  MR_Integer A0_6,
  MR_Integer S_7,
  MR_Integer * V_8)
{
  {
    MR_bool succeeded;
    MR_Integer A_10;
    MR_Integer Var_24 = (MR_Integer) 16777215;

    A_10 = (A0_6 & Var_24);
    succeeded = (S_7 == (MR_Integer) 4);
    if (succeeded)
    {
      MR_Integer H_11;
      MR_Integer L_12;
      MR_Integer Var_25 = (MR_Integer) 2;
      MR_Integer Var_27;
      MR_Integer Var_28;
      MR_Integer Var_30;
      MR_Integer Var_31;
      MR_Integer Var_32;

      mercury_drive__bus_read_5_p_0(A_10, Var_25, &H_11);
      Var_30 = (MR_Integer) 2;
      Var_27 = (MR_Integer) ((MR_Unsigned) A_10 + (MR_Unsigned) Var_30);
      Var_28 = (MR_Integer) 2;
      mercury_drive__bus_read_5_p_0(Var_27, Var_28, &L_12);
      Var_32 = (MR_Integer) 16;
      Var_31 = (H_11 << Var_32);
      *V_8 = (Var_31 | L_12);
    }
    else
    {
      MR_Integer Var_33 = (MR_Integer) 4194304;

      succeeded = (A_10 < Var_33);
      if (succeeded)
      {
        succeeded = (S_7 == (MR_Integer) 1);
        if (succeeded)
          *V_8 = mercury_drive__cart_1_f_0(A_10);
        else
        {
          MR_Integer Var_34;
          MR_Integer Var_35;
          MR_Integer Var_36;
          MR_Integer Var_37;
          MR_Integer Var_38;
          MR_Integer Var_39;

          Var_35 = mercury_drive__cart_1_f_0(A_10);
          Var_36 = (MR_Integer) 8;
          Var_34 = (Var_35 << Var_36);
          Var_39 = (MR_Integer) 1;
          Var_38 = (MR_Integer) ((MR_Unsigned) A_10 + (MR_Unsigned) Var_39);
          Var_37 = mercury_drive__cart_1_f_0(Var_38);
          *V_8 = (Var_34 | Var_37);
        }
      }
      else
      {
        MR_Integer Var_40 = (MR_Integer) 14680064;

        succeeded = (A_10 >= Var_40);
        if (succeeded)
        {
          MR_Integer B_13;
          MR_Integer Var_41;
          MR_Integer Var_43;
          MR_Integer Var_44;
          MR_Integer Var_45;

          Var_43 = mercury_drive__ram_0_f_0();
          Var_45 = (MR_Integer) 65535;
          Var_44 = (A_10 & Var_45);
          Var_41 = (MR_Integer) ((MR_Unsigned) Var_43 + (MR_Unsigned) Var_44);
          mercury_drive__rd_4_p_0(Var_41, &B_13);
          succeeded = (S_7 == (MR_Integer) 1);
          if (succeeded)
            *V_8 = B_13;
          else
          {
            MR_Integer C_14;
            MR_Integer Var_46;
            MR_Integer Var_48;
            MR_Integer Var_49;
            MR_Integer Var_50;
            MR_Integer Var_51;
            MR_Integer Var_52;
            MR_Integer Var_53;
            MR_Integer Var_54;

            Var_48 = mercury_drive__ram_0_f_0();
            Var_51 = (MR_Integer) 1;
            Var_50 = (MR_Integer) ((MR_Unsigned) A_10 + (MR_Unsigned) Var_51);
            Var_52 = (MR_Integer) 65535;
            Var_49 = (Var_50 & Var_52);
            Var_46 = (MR_Integer) ((MR_Unsigned) Var_48 + (MR_Unsigned) Var_49);
            mercury_drive__rd_4_p_0(Var_46, &C_14);
            Var_54 = (MR_Integer) 8;
            Var_53 = (B_13 << Var_54);
            *V_8 = (Var_53 | C_14);
          }
        }
        else
        {
          MR_Integer Var_55 = (MR_Integer) 12582912;
          MR_Integer Var_56;

          succeeded = (A_10 >= Var_55);
          if (succeeded)
          {
            Var_56 = (MR_Integer) 14680064;
            succeeded = (A_10 < Var_56);
          }
          if (succeeded)
          {
            MR_Integer P_15;
            MR_Integer W_17;
            MR_Integer Var_57 = (MR_Integer) 28;

            P_15 = (A_10 & Var_57);
            succeeded = (P_15 == (MR_Integer) 4);
            if (succeeded)
            {
              MR_Integer T_16;
              MR_Integer Var_58 = (MR_Integer) 28;
              MR_Integer Var_60;
              MR_Integer Var_61;
              MR_Integer Var_63;

              mercury_drive__rd_4_p_0(Var_58, &T_16);
              Var_60 = (MR_Integer) 26;
              Var_61 = (MR_Integer) 0;
              mercury_drive__wr_4_p_0(Var_60, Var_61);
              Var_63 = (MR_Integer) 13312;
              W_17 = (T_16 | Var_63);
            }
            else
            {
              succeeded = (P_15 == (MR_Integer) 0);
              if (succeeded)
                mercury_drive__vdp_read_3_p_0(&W_17);
              else
              {
                succeeded = (P_15 == (MR_Integer) 8);
                if (succeeded)
                {
                  MR_Integer Y_18;
                  MR_Integer Var_65 = (MR_Integer) 33;
                  MR_Integer Var_67;
                  MR_Integer Var_68;
                  MR_Integer Var_69;

                  mercury_drive__rd_4_p_0(Var_65, &Y_18);
                  Var_68 = (MR_Integer) 255;
                  Var_67 = (Y_18 & Var_68);
                  Var_69 = (MR_Integer) 8;
                  W_17 = (Var_67 << Var_69);
                }
                else
                  W_17 = (MR_Integer) 65535;
              }
            }
            succeeded = (S_7 == (MR_Integer) 1);
            if (succeeded)
            {
              MR_Integer Var_70;
              MR_Integer Var_71 = (MR_Integer) 1;

              Var_70 = (A_10 & Var_71);
              succeeded = (Var_70 == (MR_Integer) 0);
              if (succeeded)
              {
                MR_Integer Var_72 = (MR_Integer) 8;

                *V_8 = (W_17 >> Var_72);
              }
              else
              {
                MR_Integer Var_73 = (MR_Integer) 255;

                *V_8 = (W_17 & Var_73);
              }
            }
            else
              *V_8 = W_17;
          }
          else
          {
            succeeded = (A_10 == (MR_Integer) 10551299);
            if (succeeded)
            {
              MR_Integer O_19;
              MR_Integer D_20;
              MR_Integer Var_74 = (MR_Integer) 30;
              MR_Integer Var_76;
              MR_Integer Var_78;
              MR_Integer Var_95;
              MR_Integer Var_96;
              MR_Integer Var_97;
              MR_Integer B_107;
              MR_Integer P_108;
              MR_Integer Var_80;
              MR_Integer Var_81;
              MR_Integer Var_82;
              MR_Integer Var_83;

              mercury_drive__rd_4_p_0(Var_74, &B_107);
              Var_76 = (MR_Integer) 31;
              mercury_drive__rd_4_p_0(Var_76, &O_19);
              Var_78 = (MR_Integer) 32;
              mercury_drive__rd_4_p_0(Var_78, &D_20);
              Var_82 = ~(D_20);
              Var_81 = (O_19 | Var_82);
              Var_83 = (MR_Integer) 64;
              Var_80 = (Var_81 & Var_83);
              succeeded = (Var_80 == (MR_Integer) 0);
              if (succeeded)
              {
                MR_Integer Var_84;
                MR_Integer Var_85;
                MR_Integer Var_86 = (MR_Integer) 3;
                MR_Integer Var_87;
                MR_Integer Var_88;
                MR_Integer Var_89;
                MR_Integer Var_90;
                MR_Integer Var_91;

                Var_85 = (B_107 & Var_86);
                Var_89 = (MR_Integer) 2;
                Var_88 = (B_107 >> Var_89);
                Var_90 = (MR_Integer) 48;
                Var_87 = (Var_88 & Var_90);
                Var_84 = (Var_85 | Var_87);
                Var_91 = (MR_Integer) 51;
                P_108 = (Var_84 ^ Var_91);
              }
              else
              {
                MR_Integer Var_92;
                MR_Integer Var_93 = (MR_Integer) 63;
                MR_Integer Var_94;

                Var_92 = (B_107 & Var_93);
                Var_94 = (MR_Integer) 63;
                P_108 = (Var_92 ^ Var_94);
              }
              Var_96 = ~(D_20);
              Var_95 = (P_108 & Var_96);
              Var_97 = (O_19 & D_20);
              *V_8 = (Var_95 | Var_97);
            }
            else
            {
              succeeded = (A_10 == (MR_Integer) 10551297);
              if (succeeded)
                *V_8 = (MR_Integer) 160;
              else
              {
                MR_Integer Var_98 = (MR_Integer) 10485760;
                MR_Integer Var_99;

                succeeded = (A_10 >= Var_98);
                if (succeeded)
                {
                  Var_99 = (MR_Integer) 10493952;
                  succeeded = (A_10 < Var_99);
                }
                if (succeeded)
                {
                  MR_Integer Var_100;
                  MR_Integer Var_102;
                  MR_Integer Var_103;
                  MR_Integer Var_104;

                  Var_102 = mercury_drive__zram_0_f_0();
                  Var_104 = (MR_Integer) 8191;
                  Var_103 = (A_10 & Var_104);
                  Var_100 = (MR_Integer) ((MR_Unsigned) Var_102 + (MR_Unsigned) Var_103);
                  mercury_drive__rd_4_p_0(Var_100, V_8);
                }
                else
                {
                  succeeded = (A_10 == (MR_Integer) 10555648);
                  if (succeeded)
                  {
                    MR_Integer G_21;
                    MR_Integer Var_105 = (MR_Integer) 41;

                    mercury_drive__rd_4_p_0(Var_105, &G_21);
                    succeeded = (G_21 == (MR_Integer) 0);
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
