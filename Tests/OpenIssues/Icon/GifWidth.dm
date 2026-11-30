// BYOND bug 2993157: Width() returns the wrong value for gif icons
// https://www.byond.com/forum/post/2993157
// Affected: BYOND 516. Open, no response from Lummox JR yet.
// For an icon made from an animated gif, Width() returns the gif's width times its frame count.
// three_frames.gif is 8x4 pixels with 3 frames.
/proc/RunTest()
	var/icon/gif = icon('three_frames.gif')
	ASSERT(gif.Height() == 4)
	ASSERT(gif.Width() == 8)
