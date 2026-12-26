#include "gcrt/frontend.hpp"

#include <cstdlib>

int main(int argc, char** argv) {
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
    game.modules = {
        {"/rels/d_profileNP.rel.LZ", 0x80768500, 0x8076d4a0},
        {"/rels/d_basesNP.rel.LZ", 0x8076d6c0, 0x80990840},
        {"/rels/d_enemiesNP.rel.LZ", 0x809a2ce0, 0x80b11460},
        {"/rels/d_en_bossNP.rel.LZ", 0x80b1c960, 0x80b89ae0},
    };
    return gcrt::run_frontend(game, argc, argv);
}
