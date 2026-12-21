// BYOND bug 2993679: G/10 silently drops the division in a global var initializer
// https://www.byond.com/forum/post/2993679
// Affected: BYOND 516.1690 and earlier (also 515.1637 and 515.1647), compiler. Resolved by Lummox JR in 516.1691:
// "The prior fix for the division operator was incomplete, and could miss cases like
// var/thing = x/10 when defining global vars."
// `G/10` with no space before the / in a global var's initial value compiled as `G`.
var/division_global_G = 20
var/division_global_spaced = division_global_G / 10
var/division_global_tight = division_global_G/10

/proc/RunTest()
	ASSERT(division_global_spaced == 2)
	ASSERT(division_global_tight == 2)
