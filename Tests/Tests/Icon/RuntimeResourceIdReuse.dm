// BYOND bug 2993025: The 65k runtime icon gets an already-used ID
// https://www.byond.com/forum/post/2993025
// Affected: BYOND 516 (516.1689 and earlier). Resolved by Lummox JR in 516.1690:
// "Code intended to skip over an invalid cache index for .dyn.rsc entries didn't function as intended, so games that created enough runtime resources to surpass the 64K count could produce an incorrect index for one of the files."
// When a run-time resource would get id 0xFFFF, it is given an id that an earlier
// run-time resource already has. This makes 70000 different icons and checks that
// fcopy_rsc() gives each one its own id.
/proc/RunTest()
	var/list/seen = list()
	for(var/i in 1 to 70000)
		var/icon/I = icon()
		I.DrawBox(rgb(i & 127, (i >> 7) & 127, (i >> 14) & 127), 1, 1, 32, 32)
		var/k = "\ref[fcopy_rsc(I)]"
		if(seen[k])
			CRASH("icon [i] has the same resource id as icon [seen[k]]: [k]")
		seen[k] = i
