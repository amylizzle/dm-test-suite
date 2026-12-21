// BYOND bug 2993744: *a?.p = b.x and *a?.p += b.x write through b.p on 516.1692
// https://www.byond.com/forum/post/2993744
// Affected: BYOND 516.1690 to 516.1692 (compiler). Resolved by Lummox JR in 516.1693:
// "Previous fixes to the ?. operator caused a regression to pointer operations when combined with the null-conditional operator."
// Writing through a pointer reached with ?. should write through a.p, not through b.p.
/datum/nc_pointer_box
	var/p
	var/x

/proc/nc_pointer_assign(datum/nc_pointer_box/a, datum/nc_pointer_box/b)
	*a?.p = b.x

/proc/nc_pointer_add(datum/nc_pointer_box/a, datum/nc_pointer_box/b)
	*a?.p += b.x

/proc/RunTest()
	var/local_a = 10
	var/local_b = 200
	var/datum/nc_pointer_box/a = new
	var/datum/nc_pointer_box/b = new
	a.p = &local_a
	b.p = &local_b
	b.x = 77

	nc_pointer_assign(a, b)
	ASSERT(local_a == 77)
	ASSERT(local_b == 200)

	local_a = 10
	local_b = 200
	nc_pointer_add(a, b)
	ASSERT(local_a == 87)
	ASSERT(local_b == 200)
