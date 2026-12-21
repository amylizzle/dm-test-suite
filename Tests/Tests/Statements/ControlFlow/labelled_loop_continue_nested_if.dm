// BYOND bug 2993712: Loop labels still broken in 1692
// https://www.byond.com/forum/post/2993712
// Affected: BYOND 516.1690 to 516.1692 (compiler). Resolved by Lummox JR in 516.1693:
// "Yet another loop label regression from 516.1690 was found, not caught in previous test cases."
// `continue outer` inside if/else blocks nested in a for loop inside a labelled while loop gave
// "label must be associated with a loop".
/proc/RunTest()
	var/iterations = 0
	var/inner = 0
	outer:
		while(TRUE)
			iterations++
			if(TRUE)
				for(var/j = 1 to 2)
					inner++
					if(TRUE)
						if(TRUE)
							if(iterations < 3)
								continue outer
							else
								break outer
	ASSERT(iterations == 3)
	ASSERT(inner == 3)
