// BYOND bug 2993698: Dream Maker 516.1691 hangs on ++, --, and * with ?. or ?[]
// https://www.byond.com/forum/post/2993698
// Affected: BYOND 516.1691 (compiler). Resolved by Lummox JR in 516.1692:
// "Regression: Some null-conditional expressions with the ?. ?: and ?[] operators could hang the compiler."
// Compiling ++/-- on a null-conditional var or list index (a?.v++, --a?.v, L?[1]++) or
// dereferencing a pointer reached through ?. (*a?.p) hung the compiler.
/datum/nc_increment_box
	var/v = 0
	var/p

/proc/RunTest()
	var/datum/nc_increment_box/a = new
	a?.v++
	++a?.v
	a?.v--
	--a?.v
	a?.v++
	ASSERT(a.v == 1)

	var/list/L = list(5)
	L?[1]++
	ASSERT(L[1] == 6)

	var/target = 3
	a.p = &target
	ASSERT(*a?.p == 3)

	var/datum/nc_increment_box/n = null
	n?.v++
	ASSERT(isnull(n))
