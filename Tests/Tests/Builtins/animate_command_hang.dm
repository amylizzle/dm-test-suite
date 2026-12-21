// BYOND bug 2993683: animate() with command= hangs the server on the 4th animate() call on the same object
// https://www.byond.com/forum/post/2993683
// Affected: BYOND 516 (tested from 516.1687). Resolved by Lummox JR in 516.1691:
// "Animations with multiple steps including commands could cause hangs."
// If the first animate() call on an object passed command, the fourth call never returned and
// Dream Daemon spun at 100% CPU.
/proc/RunTest()
	var/obj/O = new
	var/calls = 0
	animate(O, alpha = 5, time = 10, command = "cmd")
	calls++
	for(var/i in 2 to 4)
		animate(O, alpha = 5 * i, time = 10)
		calls++
	ASSERT(calls == 4)
