// BYOND bug 2993676: Dream Maker 516.1690 rejects continue LABEL on for and while loops
// https://www.byond.com/forum/post/2993676
// Affected: BYOND 516.1690 (compiler). Resolved by Lummox JR in 516.1691:
// "Regression: Detecting labeled on for loops was broken for some cases where it wasn't before,
// causing bogus compiler errors about the label not having an associated loop."
// `continue outer` where outer labels a for loop (or a while loop) gave
// "label must be associated with a loop".
/proc/RunTest()
	var/total = 0
	outer:
		for(var/i in 1 to 2)
			for(var/j in 1 to 2)
				total += j
				continue outer
	ASSERT(total == 2)

	var/count = 0
	total = 0
	outer_while:
		while(count < 2)
			count++
			for(var/j in 1 to 2)
				total += j
				continue outer_while
	ASSERT(total == 2)
