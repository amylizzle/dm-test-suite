// BYOND bug 2993670: Clearing render_target or render_source on a copy of an appearance gives a bad ref
// https://www.byond.com/forum/post/2993670
// Affected: BYOND 516.1690 (the second case also 516.1689). Resolved by Lummox JR in 516.1691:
// "The previous version's fix to render_source and render_target refcounting in mutable appearances
// was incomplete, resulting in bad reference errors." He confirmed the follow-up case in the thread
// was the same issue.
// 1. Clearing render_target on a copy made from an obj's appearance must not break the original's text.
// 2. copy.appearance = source must keep render_target/render_source after the obj is gone.
/proc/RunTest()
	var/obj/source = new
	source.render_target = "sample[world.time]"
	var/mutable_appearance/copy = new(source.appearance)
	copy.render_target = ""
	var/text = "original target = [source.render_target]"
	ASSERT(text == "original target = sample0")

	var/n = 1
	var/obj/source2 = new
	source2.render_target = "*target_[n]"
	source2.render_source = "*source_[n]"
	var/mutable_appearance/copy2 = new
	copy2.appearance = source2
	copy2.layer = 3
	source2 = null
	var/list/others = list()
	for(var/i in 1 to 10)
		others += "other_[i]"
	text = "target [copy2.render_target], source [copy2.render_source]"
	ASSERT(text == "target *target_1, source *source_1")
