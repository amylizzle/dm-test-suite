// BYOND bug 2993673: Assigning through ?. still calls the proc on the wrong object in two cases in 1690
// https://www.byond.com/forum/post/2993673
// Affected: BYOND 516.1690 and earlier (also 515.1637 and 516.1689), compiler. Resolved by Lummox JR in 516.1691:
// "New cases of ?. misbehaving on the left-hand side of an assignment were discovered and fixed."
// He confirmed the two follow-up cases posted in the thread were fixed by the same change.
// In each case the assignment must target the object reached through ?., not another object
// accessed elsewhere in the statement.
/datum/nc_target
	var/x
	var/value = "holder"
	var/datum/nc_target/child
	var/datum/nc_target_settings/settings

/datum/nc_target/proc/self(arg)
	return src

/datum/nc_target_settings
	var/value = "settings"

/proc/RunTest()
	var/datum/nc_target/a = new
	var/datum/nc_target/b = new

	// The call's argument reads a var of another object
	a.x = 1
	b.x = 2
	a?.self(b.x).x = 9
	ASSERT(a.x == 9)
	ASSERT(b.x == 2)

	// The right-hand side of a compound assignment reads a var of another object
	a.x = 1
	b.x = 2
	a?.self().x += b.x
	ASSERT(a.x == 3)
	ASSERT(b.x == 2)

	// ||= and &&= through a?.child.x must test and write the same object
	var/datum/nc_target/c = new
	a.child = b
	b.child = c
	b.x = null
	c.x = null
	a?.child.x ||= 5
	ASSERT(b.x == 5)
	ASSERT(isnull(c.x))
	b.x = 1
	c.x = null
	a?.child.x &&= 7
	ASSERT(b.x == 7)
	ASSERT(isnull(c.x))

	// a?.child::value must give the child's initial value, not the holder's
	a.settings = new
	ASSERT(a.settings::value == "settings")
	ASSERT(a?.settings::value == "settings")
