// BYOND bug 2993733: operator>> overload memory corruption after 1689
// https://www.byond.com/forum/post/2993733
// Affected: BYOND 516.1689 to 516.1692. Resolved by Lummox JR in 516.1693: "Input overloads could crash."
// Using `S >> r` on a datum with an operator>> overload corrupted memory, and Dream Daemon crashed
// once the world shut down.
/datum/input_overload_crash/proc/operator>>(v)
	return "x"

/proc/RunTest()
	var/datum/input_overload_crash/S = new
	var/r
	var/list/L = list()
	for(var/i in 1 to 1000)
		L += "s[i]"
		S >> r
	ASSERT(L.len == 1000)
	ASSERT(r == "x")
