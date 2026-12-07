// BYOND bug 2993172: `G/10` silently drops `/10` in parameter defaults and global var initializers
// https://www.byond.com/forum/post/2993172
// Affected: BYOND 516 (also 515.1637 and 515.1647). Resolved by Lummox JR in 516.1690:
// "The compiler misinterpreted a slash as a path operator instead of division in some uncommon cases, such as when providing a default argument to a proc like proc/f(x = G/10)."
// With no space before the slash, G/10 compiles as G alone.
var/div_test_G = 20
var/div_test_global = div_test_G/10

/proc/div_test_default(x = div_test_G/10)
	return x

/proc/RunTest()
	ASSERT(div_test_default() == 2)
	ASSERT(div_test_global == 2)
