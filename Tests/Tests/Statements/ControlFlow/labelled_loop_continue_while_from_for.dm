// BYOND bug 2993697: Loop labels still broken in 1691
// https://www.byond.com/forum/post/2993697
// Affected: BYOND 516.1690 and 516.1691 (compiler). Resolved by Lummox JR in 516.1692:
// "Another regression with compiling labeled loops was found."
// `continue outer` from a for loop nested in a labelled while loop gave
// "label must be associated with a loop".
/proc/RunTest()
	var/outer_count = 0
	var/inner_count = 0
	outer:
		while(outer_count < 3)
			outer_count++
			for(var/i = 1 to 2)
				inner_count++
				continue outer
	ASSERT(outer_count == 3)
	ASSERT(inner_count == 3)
