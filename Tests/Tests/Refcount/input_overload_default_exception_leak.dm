// BYOND bug 2993734: operators<< & >> still leak refs after 1689
// https://www.byond.com/forum/post/2993734
// Affected: BYOND 516.1689 to 516.1692. Resolved by Lummox JR in 516.1693:
// "Overloaded input and output operators could leak references when falling back on a default that
// threw an exception (e.g., "bad input source")."
// The report called the operator procs directly, which Lummox JR said is not supported; this test
// uses the >> operator itself. When an operator>> overload calls ..() and the default throws
// "bad input src", no extra references may be left behind.
#include "_helpers.dm"

/datum/input_overload_fallback/proc/operator>>(x, source)
	return ..()

/proc/RunTest()
	var/datum/input_overload_fallback/R = new
	var/datum/held = new
	var/v = held
	BYOND_POP_CACHE
	var/held_before = refcount(held)
	var/reader_before = refcount(R)
	var/caught = 0
	for(var/i in 1 to 3)
		try
			R >> v
		catch
			caught++
	ASSERT(caught == 3)
	BYOND_POP_CACHE
	ASSERT(refcount(R) == reader_before)
	ASSERT(refcount(held) == held_before)
