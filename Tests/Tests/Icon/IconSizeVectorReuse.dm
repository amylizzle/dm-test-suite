// BYOND bug 2993746: Reading the vector returned by icon.Size() a second time gives "bad vector"
// https://www.byond.com/forum/post/2993746
// Affected: BYOND 516.1690 to 516.1692. Resolved by Lummox JR in 516.1693:
// "icon.Size() never incremented the string or vector references it returned."
// The vector returned by icon.Size() should stay valid for as long as it is held. Before the fix,
// reading v.y in a statement after one that read v.x failed with "bad vector".
/datum/size_vector_holder
	var/text

/proc/RunTest()
	var/icon/I = icon()
	var/vector/v = I.Size()
	var/datum/size_vector_holder/H = new
	H.text = "[v.x]"
	H.text = "[v.y]"
	ASSERT(H.text == "0")
	ASSERT(v.x == 0)
	ASSERT(v.y == 0)
