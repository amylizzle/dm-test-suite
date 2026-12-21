// BYOND bug 2993781: Explicit output() and browse_rsc() leak references on exception
// https://www.byond.com/forum/post/2993781
// Affected: BYOND 516 before 516.1693 (an old bug, not a regression). Reported and resolved by Lummox JR in 516.1693:
// "An old reference leak with certain outputs, such as explicit output() or browse_rsc() calls, where the
// output target leaked a reference when the output action threw an error."
// When `target << browse_rsc(...)` throws, the target must not keep an extra reference.
/proc/RunTest()
	var/mob/M = new
	var/before = refcount(M)
	var/caught = 0
	for(var/i in 1 to 3)
		try
			M << browse_rsc(world, "file")
		catch
			caught++
	ASSERT(caught == 3)
	ASSERT(refcount(M) == before)
