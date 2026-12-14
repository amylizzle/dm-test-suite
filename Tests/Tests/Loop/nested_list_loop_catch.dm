// BYOND bug 2993173: Catching an error from a nested list loop switches the outer loop to the inner list
// https://www.byond.com/forum/post/2993173
// Affected: BYOND 516 (also 515.1637 and 515.1647). Resolved by Lummox JR in 516.1690:
// for-list loops nested in a try block inside another for-list loop left the internal list stack inconsistent.
// A throw out of an inner list loop, caught outside it, left the outer list loop
// iterating over the rest of the inner list.
/proc/RunTest()
	var/list/seen = list()
	for(var/a in list(10, 20, 30))
		seen += a
		if(length(seen) == 4) // guard: without it the outer loop never ends on affected versions
			break
		try
			for(var/b in list(100, 200))
				throw "error"
		catch
	ASSERT(jointext(seen, " ") == "10 20 30")
