// BYOND bug 2993176: Using an alist in `vis_contents` or `locate(type) in` crashes Dream Daemon
// https://www.byond.com/forum/post/2993176
// Affected: BYOND 516 (516.1648 to 516.1689). Resolved by Lummox JR in 516.1690:
// "Certain internal iterations through an alist could cause a crash."
// locate(/obj) in a non-empty alist, and assigning a list that contains an alist to
// vis_contents, both crash Dream Daemon instead of returning null / raising an error.
/proc/RunTest()
	var/obj/O = new
	var/alist/A = alist("key" = O)
	ASSERT(isnull(locate(/obj) in A))

	// An alist is not a valid vis_contents entry. A runtime error is fine; a crash is not.
	var/obj/holder = new
	try
		holder.vis_contents = list(alist("a" = 1))
	catch
