// New Super Mario Bros. Wii (USA). The game's code is translated from the player's disc at
// first launch; the functions are found in the executable and its modules (no symbol list).
#include "gcrt/frontend.hpp"

#include <cstdlib>

int main(int argc, char** argv) {
    // The game is played with the Wii Remote held sideways; GCRT_REMOTE=upright overrides it.
    setenv("GCRT_REMOTE", "sideways", 0);
    gcrt::GameInfo game{"New Super Mario Bros. Wii", 456, {}};
    // Levels tick at 60 Hz but draw at about 30 on handhelds; a steady 30 beats an uneven 40-60.
    game.draw_rate = 30;
    // World 1-1 runs at 38.6 ticks/s with 32 on an H700, 46.9 with 64.
    game.queued_tasks = 64;
    // World 2-4 on an RK3326: 39.9 ticks/s with the swap on the GL thread, 44.9 with its own.
    game.present_thread = true;
    // EGG's frame loop sleeps for the retrace on its own queue (bl 0x801b5c90 at 0x802bb6a0); a late
    // frame then costs its overrun, not a whole field. GCRT_VI=lock turns it off.
    game.retrace_wait = 0x802bb6a4;
    return gcrt::run_frontend(game, argc, argv);
}
