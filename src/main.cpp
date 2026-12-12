// New Super Mario Bros. Wii (USA). The game's code is translated from the player's disc at
// first launch; the functions are found in the executable and its modules (no symbol list).
#include "gcrt/frontend.hpp"

#include <cstdlib>

int main(int argc, char** argv) {
    // The game is played with the Wii Remote held sideways; GCRT_REMOTE=upright overrides it.
    setenv("GCRT_REMOTE", "sideways", 0);
    gcrt::GameInfo game{"New Super Mario Bros. Wii", 480, {}};
    return gcrt::run_frontend(game, argc, argv);
}
