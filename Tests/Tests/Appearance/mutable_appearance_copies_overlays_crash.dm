// BYOND bug 2993700: Adding .appearance from two /mutable_appearance copies to overlays crashes Dream Daemon
// https://www.byond.com/forum/post/2993700
// Affected: BYOND 516.1690 and 516.1691. Resolved by Lummox JR in 516.1692:
// "Mutable appearances could still lose references during a copy."
// Copying a shared /mutable_appearance twice (changing it in between), reading .appearance from both
// copies and adding them to an object's overlays crashed Dream Daemon.
/proc/mutable_appearance_copies_build()
	. = list()
	var/mutable_appearance/base = new /mutable_appearance()
	base.icon_state = "test"
	for(var/i in 1 to 2)
		base.pixel_w = i
		. += new /mutable_appearance(base)

/proc/RunTest()
	var/obj/holder = new /obj()
	var/list/made = mutable_appearance_copies_build()
	for(var/i in 1 to length(made))
		var/mutable_appearance/ma = made[i]
		made[i] = ma.appearance
	holder.overlays += made
	ASSERT(length(holder.overlays) == 2)
