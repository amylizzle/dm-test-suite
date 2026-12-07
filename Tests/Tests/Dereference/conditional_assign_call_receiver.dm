// BYOND bug 2993171: Assigning through `?.` evaluates the left-hand call or list access on the wrong object
// https://www.byond.com/forum/post/2993171
// Affected: BYOND 516 (also 515.1637 and 515.1647). Resolved by Lummox JR in 516.1690:
// "The null-conditional ?. ?: and ?[] operators behaved incorrectly on the left-hand side of an assignment, when they were part of a longer chain like a?.f().x."
// In a?.me().x = b.five(), the right-hand side touching b makes me() run on b.
/datum/safe_nav_d
	var/x = 1

/datum/safe_nav_d/proc/me()
	return src

/datum/safe_nav_d/proc/five()
	return 5

/proc/RunTest()
	var/datum/safe_nav_d/a = new
	var/datum/safe_nav_d/b = new
	a?.me().x = b.five()
	ASSERT(a.x == 5)
	ASSERT(b.x == 1)
