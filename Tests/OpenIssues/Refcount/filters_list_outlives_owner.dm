// BYOND bug 2993175: A `filters` list holds no reference to its owner and aliases the next object with that ref
// https://www.byond.com/forum/post/2993175
// Affected: BYOND 516 (also 515.1637 and 515.1647). Open, no response from Lummox JR yet.
// A filters list kept after its obj is gone operates on the next obj that gets the same ref.
// The report shows this both when the obj is dropped and when it is deleted; this test uses
// del(), which frees the ref right away.
/proc/RunTest()
	var/obj/old = new
	var/list/old_list = old.filters
	del(old)
	var/obj/fresh = new
	try // a runtime error from the stale list would be acceptable; changing fresh is not
		old_list += filter(type = "blur", size = 9)
	catch
	ASSERT(length(fresh.filters) == 0)
