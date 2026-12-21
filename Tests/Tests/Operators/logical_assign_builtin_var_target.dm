// BYOND bug 2993743: p.name ||= b.val and p.name &&= b.val overwrite b.name on 516.1692
// https://www.byond.com/forum/post/2993743
// Affected: BYOND 516.1692 (compiler). Resolved by Lummox JR in 516.1693:
// "The previous fix to the ||= and && caused a surprising regression in which the wrong object could be targeted."
// A logical assignment to a built-in var straight after another access to the same object
// wrote into the object on the right-hand side instead.
/obj/logical_assign_box
	var/val

/proc/logical_assign_box_or(obj/logical_assign_box/p, obj/logical_assign_box/b)
	p.name = ""
	p.name ||= b.val

/proc/logical_assign_box_and(obj/logical_assign_box/p, obj/logical_assign_box/b)
	p.name = "p_set"
	p.name &&= b.val

/proc/RunTest()
	var/obj/logical_assign_box/p = new
	var/obj/logical_assign_box/b = new
	b.name = "b_name"
	b.val = "b_val"
	logical_assign_box_or(p, b)
	ASSERT(p.name == "b_val")
	ASSERT(b.name == "b_name")

	p = new
	b = new
	b.name = "b_name"
	b.val = "b_val"
	logical_assign_box_and(p, b)
	ASSERT(p.name == "b_val")
	ASSERT(b.name == "b_name")
