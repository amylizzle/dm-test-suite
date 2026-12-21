// BYOND bug 2993823: 4-argument rgb() with a null alpha disagrees between compile time and runtime
// https://www.byond.com/forum/post/2993823
// Affected: BYOND 516.1693 (the runtime result has been "#ff000000" since at least 515.1637). Open, no response yet.
// rgb(255, 0, 0, null) gives "#ff0000" when the compiler folds it, but "#ff000000" when any
// argument is only known at runtime. A null alpha should mean "no alpha" in both cases.
/proc/RunTest()
	var/a = null
	var/r = 255
	// Folded at compile time
	ASSERT(rgb(255, 0, 0, null) == "#ff0000")
	ASSERT(rgb(255, 0, 0, alpha = null) == "#ff0000")
	// With an explicit colour space the runtime already agrees
	ASSERT(rgb(255, 0, 0, a, COLORSPACE_RGB) == "#ff0000")
	// Evaluated at runtime
	ASSERT(rgb(255, 0, 0, a) == "#ff0000")
	ASSERT(rgb(r, 0, 0, null) == "#ff0000")
	ASSERT(rgb(255, 0, 0, alpha = a) == "#ff0000")
