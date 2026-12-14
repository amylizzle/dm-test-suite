// BYOND bug 2993499: call(object, proc)(arglist(L)) leaks a reference to the list L
// https://www.byond.com/forum/post/2993499
// Affected: BYOND 516 (516.1689; reported as introduced in 515.1590). Resolved by Lummox JR in 516.1690:
// "call() on an object, when the arguments were specified as an arglist, could leak the reference count to the arglist."
// Calling a proc with call(Object, ProcPath)(arglist(L)) left an extra reference to L behind,
// so the list (and everything in it) was never freed. Calling Object.Proc(arglist(L)) directly does not.
/datum/call_arglist_target/proc/Take(a)
	return a

/proc/RunTest()
	var/datum/call_arglist_target/T = new
	var/list/L = list(new /datum)
	var/before = refcount(L)

	// Direct call: no leak.
	T.Take(arglist(L))
	ASSERT(refcount(L) == before)

	// call(object, proc)(arglist()): must not leak either.
	call(T, /datum/call_arglist_target/proc/Take)(arglist(L))
	ASSERT(refcount(L) == before)
