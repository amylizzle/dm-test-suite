// BYOND bug 2993671: Overloaded ++ and -- as statements leave a garbage number in the var
// https://www.byond.com/forum/post/2993671
// Affected: BYOND 516.1690 (516.1689 instead discarded the result). Resolved by Lummox JR in 516.1691:
// "Statement-only versions of the ++ and -- operators (where prefix vs. postfix didn't matter)
// behaved incorrectly on overload, assigning a garbage numerical value into the var."
// a++ or --a as a statement of its own should store the overload's return value in a.
/datum/inc_statement_value/proc/operator++()
	return 42

/datum/inc_statement_value/proc/operator--()
	return 43

/proc/RunTest()
	var/a = new /datum/inc_statement_value
	a++
	ASSERT(a == 42)

	a = new /datum/inc_statement_value
	--a
	ASSERT(a == 43)
