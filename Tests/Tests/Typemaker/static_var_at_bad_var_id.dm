// BYOND bug 2993156: "invalid variable" on a static/global var after exactly 65468 unique var definitions
// https://www.byond.com/forum/post/2993156
// Also reported as https://www.byond.com/forum/post/2993170 (bug 2993170), which looks like the same bug.
// Affected: BYOND 516 (516.1688 and 516.1689; 2993170 says as far back as 516.1659).
// Resolved by Lummox JR in 516.1690:
// "Global and static vars could accidentally end up with an invalid internal ID when crossing the 64K threshold."
// A proc static (or global) var whose var id lands on one specific position fails to
// compile with "invalid variable". The exact position depends on how many var names the
// rest of the project declares, so this test declares 65440 filler type vars and then
// 60 statics in a row, so that one of the statics covers the bad position even if the
// count shifts by a few. On 516.1689 in this repo's test environment it is sv_27.
#define VAR_ID_1(p,a,b,c,d) var/p##a##b##c##d
#define VAR_ID_10(p,a,b,c) VAR_ID_1(p,a,b,c,0);VAR_ID_1(p,a,b,c,1);VAR_ID_1(p,a,b,c,2);VAR_ID_1(p,a,b,c,3);VAR_ID_1(p,a,b,c,4);VAR_ID_1(p,a,b,c,5);VAR_ID_1(p,a,b,c,6);VAR_ID_1(p,a,b,c,7);VAR_ID_1(p,a,b,c,8);VAR_ID_1(p,a,b,c,9)
#define VAR_ID_100(p,a,b) VAR_ID_10(p,a,b,0);VAR_ID_10(p,a,b,1);VAR_ID_10(p,a,b,2);VAR_ID_10(p,a,b,3);VAR_ID_10(p,a,b,4);VAR_ID_10(p,a,b,5);VAR_ID_10(p,a,b,6);VAR_ID_10(p,a,b,7);VAR_ID_10(p,a,b,8);VAR_ID_10(p,a,b,9)
#define VAR_ID_1000(p,a) VAR_ID_100(p,a,0);VAR_ID_100(p,a,1);VAR_ID_100(p,a,2);VAR_ID_100(p,a,3);VAR_ID_100(p,a,4);VAR_ID_100(p,a,5);VAR_ID_100(p,a,6);VAR_ID_100(p,a,7);VAR_ID_100(p,a,8);VAR_ID_100(p,a,9)

/datum/var_id_filler/f0 {VAR_ID_1000(v0_,0);VAR_ID_1000(v0_,1);VAR_ID_1000(v0_,2);VAR_ID_1000(v0_,3);VAR_ID_1000(v0_,4);VAR_ID_1000(v0_,5);VAR_ID_1000(v0_,6);VAR_ID_1000(v0_,7);VAR_ID_1000(v0_,8);VAR_ID_1000(v0_,9)}
/datum/var_id_filler/f1 {VAR_ID_1000(v1_,0);VAR_ID_1000(v1_,1);VAR_ID_1000(v1_,2);VAR_ID_1000(v1_,3);VAR_ID_1000(v1_,4);VAR_ID_1000(v1_,5);VAR_ID_1000(v1_,6);VAR_ID_1000(v1_,7);VAR_ID_1000(v1_,8);VAR_ID_1000(v1_,9)}
/datum/var_id_filler/f2 {VAR_ID_1000(v2_,0);VAR_ID_1000(v2_,1);VAR_ID_1000(v2_,2);VAR_ID_1000(v2_,3);VAR_ID_1000(v2_,4);VAR_ID_1000(v2_,5);VAR_ID_1000(v2_,6);VAR_ID_1000(v2_,7);VAR_ID_1000(v2_,8);VAR_ID_1000(v2_,9)}
/datum/var_id_filler/f3 {VAR_ID_1000(v3_,0);VAR_ID_1000(v3_,1);VAR_ID_1000(v3_,2);VAR_ID_1000(v3_,3);VAR_ID_1000(v3_,4);VAR_ID_1000(v3_,5);VAR_ID_1000(v3_,6);VAR_ID_1000(v3_,7);VAR_ID_1000(v3_,8);VAR_ID_1000(v3_,9)}
/datum/var_id_filler/f4 {VAR_ID_1000(v4_,0);VAR_ID_1000(v4_,1);VAR_ID_1000(v4_,2);VAR_ID_1000(v4_,3);VAR_ID_1000(v4_,4);VAR_ID_1000(v4_,5);VAR_ID_1000(v4_,6);VAR_ID_1000(v4_,7);VAR_ID_1000(v4_,8);VAR_ID_1000(v4_,9)}
/datum/var_id_filler/f5 {VAR_ID_1000(v5_,0);VAR_ID_1000(v5_,1);VAR_ID_1000(v5_,2);VAR_ID_1000(v5_,3);VAR_ID_1000(v5_,4);VAR_ID_1000(v5_,5);VAR_ID_1000(v5_,6);VAR_ID_1000(v5_,7);VAR_ID_1000(v5_,8);VAR_ID_1000(v5_,9)}
/datum/var_id_filler/f6 {VAR_ID_1000(v6_,0)}
/datum/var_id_filler/f7 {VAR_ID_1000(v7_,0)}
/datum/var_id_filler/f8 {VAR_ID_1000(v8_,0)}
/datum/var_id_filler/f9 {VAR_ID_1000(v9_,0)}
/datum/var_id_filler/f10 {VAR_ID_1000(v10_,0)}
/datum/var_id_filler/f11 {VAR_ID_100(v11_,0,0)}
/datum/var_id_filler/f12 {VAR_ID_100(v12_,0,0)}
/datum/var_id_filler/f13 {VAR_ID_100(v13_,0,0)}
/datum/var_id_filler/f14 {VAR_ID_100(v14_,0,0)}
/datum/var_id_filler/f15 {VAR_ID_10(v15_,0,0,0)}
/datum/var_id_filler/f16 {VAR_ID_10(v16_,0,0,0)}
/datum/var_id_filler/f17 {VAR_ID_10(v17_,0,0,0)}
/datum/var_id_filler/f18 {VAR_ID_10(v18_,0,0,0)}
/datum/var_id_holder/proc/statics()
	var/static/list/sv_0 = list(0)
	var/static/list/sv_1 = list(1)
	var/static/list/sv_2 = list(2)
	var/static/list/sv_3 = list(3)
	var/static/list/sv_4 = list(4)
	var/static/list/sv_5 = list(5)
	var/static/list/sv_6 = list(6)
	var/static/list/sv_7 = list(7)
	var/static/list/sv_8 = list(8)
	var/static/list/sv_9 = list(9)
	var/static/list/sv_10 = list(10)
	var/static/list/sv_11 = list(11)
	var/static/list/sv_12 = list(12)
	var/static/list/sv_13 = list(13)
	var/static/list/sv_14 = list(14)
	var/static/list/sv_15 = list(15)
	var/static/list/sv_16 = list(16)
	var/static/list/sv_17 = list(17)
	var/static/list/sv_18 = list(18)
	var/static/list/sv_19 = list(19)
	var/static/list/sv_20 = list(20)
	var/static/list/sv_21 = list(21)
	var/static/list/sv_22 = list(22)
	var/static/list/sv_23 = list(23)
	var/static/list/sv_24 = list(24)
	var/static/list/sv_25 = list(25)
	var/static/list/sv_26 = list(26)
	var/static/list/sv_27 = list(27)
	var/static/list/sv_28 = list(28)
	var/static/list/sv_29 = list(29)
	var/static/list/sv_30 = list(30)
	var/static/list/sv_31 = list(31)
	var/static/list/sv_32 = list(32)
	var/static/list/sv_33 = list(33)
	var/static/list/sv_34 = list(34)
	var/static/list/sv_35 = list(35)
	var/static/list/sv_36 = list(36)
	var/static/list/sv_37 = list(37)
	var/static/list/sv_38 = list(38)
	var/static/list/sv_39 = list(39)
	var/static/list/sv_40 = list(40)
	var/static/list/sv_41 = list(41)
	var/static/list/sv_42 = list(42)
	var/static/list/sv_43 = list(43)
	var/static/list/sv_44 = list(44)
	var/static/list/sv_45 = list(45)
	var/static/list/sv_46 = list(46)
	var/static/list/sv_47 = list(47)
	var/static/list/sv_48 = list(48)
	var/static/list/sv_49 = list(49)
	var/static/list/sv_50 = list(50)
	var/static/list/sv_51 = list(51)
	var/static/list/sv_52 = list(52)
	var/static/list/sv_53 = list(53)
	var/static/list/sv_54 = list(54)
	var/static/list/sv_55 = list(55)
	var/static/list/sv_56 = list(56)
	var/static/list/sv_57 = list(57)
	var/static/list/sv_58 = list(58)
	var/static/list/sv_59 = list(59)
	. = 0
	. += sv_0[1]
	. += sv_1[1]
	. += sv_2[1]
	. += sv_3[1]
	. += sv_4[1]
	. += sv_5[1]
	. += sv_6[1]
	. += sv_7[1]
	. += sv_8[1]
	. += sv_9[1]
	. += sv_10[1]
	. += sv_11[1]
	. += sv_12[1]
	. += sv_13[1]
	. += sv_14[1]
	. += sv_15[1]
	. += sv_16[1]
	. += sv_17[1]
	. += sv_18[1]
	. += sv_19[1]
	. += sv_20[1]
	. += sv_21[1]
	. += sv_22[1]
	. += sv_23[1]
	. += sv_24[1]
	. += sv_25[1]
	. += sv_26[1]
	. += sv_27[1]
	. += sv_28[1]
	. += sv_29[1]
	. += sv_30[1]
	. += sv_31[1]
	. += sv_32[1]
	. += sv_33[1]
	. += sv_34[1]
	. += sv_35[1]
	. += sv_36[1]
	. += sv_37[1]
	. += sv_38[1]
	. += sv_39[1]
	. += sv_40[1]
	. += sv_41[1]
	. += sv_42[1]
	. += sv_43[1]
	. += sv_44[1]
	. += sv_45[1]
	. += sv_46[1]
	. += sv_47[1]
	. += sv_48[1]
	. += sv_49[1]
	. += sv_50[1]
	. += sv_51[1]
	. += sv_52[1]
	. += sv_53[1]
	. += sv_54[1]
	. += sv_55[1]
	. += sv_56[1]
	. += sv_57[1]
	. += sv_58[1]
	. += sv_59[1]

/proc/RunTest()
	var/datum/var_id_holder/H = new
	ASSERT(H.statics() == 1770)
