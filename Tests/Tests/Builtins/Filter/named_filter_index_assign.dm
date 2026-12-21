// BYOND bug 2993729: Named filters don't overwrite one another properly via filters[]
// https://www.byond.com/forum/post/2993729 (follow-up to https://www.byond.com/forum/post/2992239)
// Affected: BYOND 516.1689 to 516.1692. Resolved by Lummox JR in 516.1693:
// "Setting a filter at a numerical index didn't properly remove an old filter of the same name."
// Assigning a named filter to filters[i] should replace the filter at i and remove any other filter
// with the same name.
/proc/RunTest()
	var/obj/O = new
	O.filters += filter(type = "outline", size = 1, name = "a")
	O.filters += filter(type = "outline", size = 3, name = "b")
	O.filters[1] = filter(type = "outline", size = 2, name = "b")
	ASSERT(length(O.filters) == 1)
	var/dm_filter/F = O.filters[1]
	ASSERT(F:name == "b")
	ASSERT(F.size == 2)
