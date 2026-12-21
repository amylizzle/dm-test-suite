// BYOND bug 2993674: #pragma optimize ** on is accepted but leaves the optimisation off
// https://www.byond.com/forum/post/2993674
// Affected: BYOND 516.1690 (compiler). Resolved by Lummox JR in 516.1691:
// "A bug in the new #pragma optimize prevented it from changing states properly."
// By default a ** 2 is compiled as a * a. `#pragma optimize ** off` turns that off, and
// `#pragma optimize ** on` should turn it back on.
/datum/pragma_power/proc/operator**(b)
	return "power"

/datum/pragma_power/proc/operator*(b)
	return "multiply"

/proc/RunTest()
	var/datum/pragma_power/a = new
	ASSERT(a ** 2 == "multiply")
#pragma optimize ** off
	ASSERT(a ** 2 == "power")
#pragma optimize ** on
	ASSERT(a ** 2 == "multiply")
