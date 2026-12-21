// BYOND bug 2993657: Nulling a var from the Del() its owner's del() triggers releases the value twice ("Bad ref" on Linux)
// https://www.byond.com/forum/post/2993657
// Affected: BYOND 516.1689 (Linux). Resolved by Lummox JR in 516.1690:
// "The default proc for Del(), required to be called by all instances, did not clear out the value
// of src in its overridden caller. In some cases, such as dealing with circular references, this
// could result in a "bad ref" error message."
// del(O) releases O's vars; a child deleted that way that nulls its owner's var to itself in Del()
// must not be released a second time (which logs "BUG: Bad ref ... in DecRefCount").
/datum/del_owner
	var/datum/del_child/child

/datum/del_child
	var/datum/del_owner/owner

/datum/del_child/New(datum/del_owner/O)
	owner = O

/datum/del_child/Del()
	owner.child = null
	..()

/proc/RunTest()
	var/datum/del_owner/O = new
	O.child = new /datum/del_child(O)
	del(O)
	ASSERT(isnull(O))
