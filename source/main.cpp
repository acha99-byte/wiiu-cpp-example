#include <whb/log.h>
#include <whb/log_console.h>
#include <whb/proc.h>

int main(int argc, char** argv) {
    (void)argc;
    (void)argv;
    WHBProcInit();
    WHBLogConsoleInit();
    WHBLogPrintf("wiiu cpp example");
    WHBLogPrintf("ress HOME to exit");
    WHBLogConsoleDraw();
    while (WHBProcIsRunning()) {
        WHBLogConsoleDraw();
    }
    WHBLogConsoleFree();
    WHBProcShutdown(); 
    return 0;
}
