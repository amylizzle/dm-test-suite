// BYOND bug 2993658: /world/Tick() doesn't run at world.time 0
// https://www.byond.com/forum/post/2993658
// Affected: BYOND 516 (still happens on 516.1693). Lummox JR set the status to Deferred (not fixed).
// The first tick after the world starts does the tick bookkeeping but does not call /world/Tick(),
// so the first call happens at world.time 1 instead of 0.
var/global/list/world_tick_times = list()

/world/Tick()
	world_tick_times += world.time

/proc/RunTest()
	sleep(world.tick_lag * 3)
	ASSERT(length(world_tick_times) >= 1)
	ASSERT(world_tick_times[1] == 0)
