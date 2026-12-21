// BYOND bug 2993699: a.x ||= a.y and a.x &&= a.y give "Cannot read null.y" on 516.1691
// https://www.byond.com/forum/post/2993699
// Affected: BYOND 516.1691 (compiler). Resolved by Lummox JR in 516.1692:
// "Regression: the ||= and &&= operators didn't compile correctly."
// When the right-hand side of ||= or &&= read a var of the same object, it failed with
// "Cannot read null.y". The same happened with implicit src inside a datum proc.
/datum/logical_assign_rhs
	var/x
	var/y

/datum/logical_assign_rhs/proc/or_self()
	x ||= y

/datum/logical_assign_rhs/proc/and_self()
	x &&= y

/proc/logical_assign_rhs_or(datum/logical_assign_rhs/a)
	a.x ||= a.y

/proc/logical_assign_rhs_and(datum/logical_assign_rhs/a)
	a.x &&= a.y

/proc/RunTest()
	var/datum/logical_assign_rhs/a = new
	a.y = 7
	logical_assign_rhs_or(a)
	ASSERT(a.x == 7)

	a = new
	a.x = 1
	a.y = 7
	logical_assign_rhs_and(a)
	ASSERT(a.x == 7)

	a = new
	a.y = 8
	a.or_self()
	ASSERT(a.x == 8)

	a = new
	a.x = 1
	a.y = 8
	a.and_self()
	ASSERT(a.x == 8)
