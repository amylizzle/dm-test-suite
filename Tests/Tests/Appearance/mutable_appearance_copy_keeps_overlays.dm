// BYOND bug 2993677: A mutable appearance loses its overlays after copy.appearance = source
// https://www.byond.com/forum/post/2993677
// Affected: BYOND 516.1689 and 516.1690. Resolved by Lummox JR in 516.1691:
// "Copying to a mutable appearance via its appearance var didn't properly reference the original
// appearance, so if the original was deleted before the copy, the copy became invalid."
// After copy.appearance = source and dropping source, the copy should keep source's overlays
// (reading them used to log "BUG: Bad ref" and give no overlays).
/proc/RunTest()
	var/n = 1
	var/mutable_appearance/source = new
	source.icon_state = "body_[n]"
	var/mutable_appearance/hat = new
	hat.icon_state = "hat_[n]"
	source.overlays += hat
	hat = null
	var/mutable_appearance/copy = new
	copy.appearance = source
	source = null
	ASSERT(copy.icon_state == "body_1")
	ASSERT(length(copy.overlays) == 1)
	for(var/mutable_appearance/overlay as anything in copy.overlays)
		ASSERT(overlay.icon_state == "hat_1")
