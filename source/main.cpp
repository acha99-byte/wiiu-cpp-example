#include <cstdint>
#include <whb/log.h>
#include <whb/log_console.h>
#include <whb/proc.h>

namespace {
constexpr const char kGreeting[] = "wiiu cpp example";
constexpr const char kReturnPrompt[] = "press HOME to exit";
}
int main(int argc, char** argv) {
    (void)argc;
    (void)argv;
    WHBProcInit();
    WHBLogConsoleInit();
    WHBLogPrintf("%s", kGreeting);
    WHBLogPrintf("%s", kReturnPrompt);
    WHBLogConsoleDraw();
    while (WHBProcIsRunning()) {
        WHBLogConsoleDraw();
    } 
    WHBLogConsoleFree();
    WHBProcShutdown();
    return 0;
}
