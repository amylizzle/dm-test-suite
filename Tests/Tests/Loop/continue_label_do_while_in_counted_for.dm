// BYOND bug 2993174: `continue LABEL` on a `do`-`while` inside a counted `for` crashes Dream Daemon
// https://www.byond.com/forum/post/2993174
// Affected: BYOND 516 (also 515.1637 and 515.1647). Resolved by Lummox JR in 516.1690:
// "Labeling a while() or do-while() loop, nested inside a for(), could cause wrong behavior or crashes when continuing to the label."
/proc/RunTest()
	var/count = 0
	for(var/j in 1 to 1)
		inner:
			do
				count++
				continue inner
			while(0)
	ASSERT(count == 1)

	count = 0
	for(var/k = 1 to 1)
		inner2:
			do
				count++
				continue inner2
			while(0)
	ASSERT(count == 1)
