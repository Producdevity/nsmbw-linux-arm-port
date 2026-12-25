// New Super Mario Bros. Wii (USA). Its functions are found in the executable and its modules; there
// is no symbol list.
#include "gcrt/frontend.hpp"

#include <cstdlib>

int main(int argc, char** argv) {
    // The Wii Remote is held sideways.
    setenv("GCRT_REMOTE", "sideways", 0);
    gcrt::GameInfo game{"New Super Mario Bros. Wii", 456, {}};
    // Levels tick at 60 Hz but draw at about 30 on handhelds; a steady 30 is smoother than an
    // uneven 40-60.
    game.draw_rate = 30;
    // World 1-1 runs at 38.6 ticks/s with 32 on an H700, 46.9 with 64.
    game.queued_tasks = 64;
    // World 2-4 on an RK3326: 39.9 ticks/s with the swap on the GL thread, 44.9 on its own thread.
    game.present_thread = true;
    // Where EGG's frame loop sleeps for the retrace (after bl 0x801b5c90 at 0x802bb6a0), so a late
    // frame costs its overrun, not a whole field.
    game.retrace_wait = 0x802bb6a4;
    return gcrt::run_frontend(game, argc, argv);
}
