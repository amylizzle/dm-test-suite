// BYOND bug 2993672: The result of overloaded ++a or --a becomes a bad ref when a is cleared
// https://www.byond.com/forum/post/2993672
// Affected: BYOND 516.1690. Resolved by Lummox JR in 516.1691:
// "Prefixed ++ and -- operators could cause future bad reference errors when returning a new
// object from an overloaded operator proc, by not properly incrementing the reference."
// When operator++/operator-- returns a new datum, result = ++a must hold a proper reference to it.
/datum/prefix_inc_ref/proc/operator++()
	return new /datum/prefix_inc_ref

/datum/prefix_inc_ref/proc/operator--()
	return new /datum/prefix_inc_ref

/proc/RunTest()
	var/datum/prefix_inc_ref/a = new
	var/datum/prefix_inc_ref/result = ++a
	a = null
	ASSERT(istype(result, /datum/prefix_inc_ref))

	a = new
	result = --a
	a = null
	ASSERT(istype(result, /datum/prefix_inc_ref))
