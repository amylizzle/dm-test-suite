// BYOND bug 2993380: Modifying an icon ~9,400 times breaks it
// https://www.byond.com/forum/post/2993380
// Affected: BYOND 516 (516.1689 and earlier). Open, no response from Lummox JR yet.
// A run-time /icon records each operation done to it and how far into that record it
// has rendered. That offset is 16 bits, so once the record passes 64 KB (about 9,400
// operations) it wraps: Dream Daemon logs "BUG: Unrecognized icon opcode", renders
// wrong pixels or freezes. Reading a pixel after each change makes the icon render
// (and store the offset) every time, as in the report.
/proc/RunTest()
	var/icon/I = icon('Tests/Icon/hanoi.dmi', "target")
	I.DrawBox(rgb(0, 0, 0), 1, 1, 32, 32)
	for(var/i in 1 to 10000)
		I.Blend(rgb(0, 0, 1), ICON_ADD)
		// The blue channel goes up by 1 each time and stops at 255.
		ASSERT(I.GetPixel(1, 1) == rgb(0, 0, min(i, 255)))
	ASSERT(I.GetPixel(32, 32) == "#0000ff")
