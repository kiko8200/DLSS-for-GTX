#include "Runtime.h"
#include <cstdarg>
#define DllMain UpstreamDllMain
#define PatchResult UpstreamPatchResult
#include "../../vendor/OptiPatcher/OptiPatcher/dllmain.cpp"
#undef PatchResult
#undef DllMain
extern "C" FARPROC dfgTargets[];
extern "C" const char* dfgNames[];
extern "C" const unsigned dfgExportCount;
static HMODULE selfModule;
static INIT_ONCE once = INIT_ONCE_STATIC_INIT;
static bool ready = false;
static std::filesystem::path logPath;
void DfgLog(const char* format, ...) {
    FILE* file = nullptr;
    if (_wfopen_s(&file, logPath.c_str(), L"a") || !file) return;
    SYSTEMTIME now; GetLocalTime(&now);
    fprintf(file, "[%04u-%02u-%02u %02u:%02u:%02u.%03u] ", now.wYear, now.wMonth, now.wDay, now.wHour, now.wMinute, now.wSecond, now.wMilliseconds);
    va_list args; va_start(args, format); vfprintf(file, format, args); va_end(args);
    fputc('\n', file); fclose(file);
}
static BOOL CALLBACK Initialize(PINIT_ONCE, PVOID, PVOID*) {
    wchar_t path[32768]{};
    GetModuleFileNameW(selfModule, path, 32768);
    auto dir = std::filesystem::path(path).parent_path();
    logPath = dir / L"dfg.log";
    DfgLog("SESSION_START version=0.3.0 architecture=x64 pid=%lu", GetCurrentProcessId());
    DfgLog("DLL_LOADED module=%ls exe=%ls", path, Util::ExePath().c_str());
    wchar_t systemDir[32768]{};
    if (!GetSystemDirectoryW(systemDir, 32768)) return FALSE;
    auto systemPath = std::filesystem::path(systemDir) / L"dxgi.dll";
    auto system = LoadLibraryExW(systemPath.c_str(), nullptr, LOAD_LIBRARY_SEARCH_SYSTEM32);
    if (!system) { DfgLog("DXGI_LOAD_FAILED error=%lu", GetLastError()); return FALSE; }
    for (unsigned i = 0; i < dfgExportCount; ++i) {
        dfgTargets[i] = GetProcAddress(system, dfgNames[i]);
        if (!dfgTargets[i]) { DfgLog("DXGI_EXPORT_MISSING name=%s", dfgNames[i]); return FALSE; }
    }
    DfgLog("DXGI_FORWARDING_READY exports=%u", dfgExportCount);
    try { CheckForPatch(); }
    catch (const std::exception& error) { DfgLog("PATCH_ABORTED reason=%s", error.what()); ++dfgFailures; }
    ready = _patchResult && dfgWrites > 0 && dfgFailures == 0;
    DfgLog("PATCH_SUMMARY upstream_result=%d writes=%u failures=%u status=%s", _patchResult, dfgWrites, dfgFailures,
        ready ? "UNLOCK_PATCH_APPLIED" : (dfgFailures ? "PATCH_FAILED_OR_PARTIAL" : (dfgWrites ? "PATCH_PARTIAL_OR_UNCONFIRMED" : "NO_PATCH_APPLIED")));
    return TRUE;
}
extern "C" void DfgInitialize() {
    if (!InitOnceExecuteOnce(&once, Initialize, nullptr, nullptr)) RaiseFailFastException(nullptr, nullptr, 0);
}
extern "C" __declspec(dllexport) bool PatchResult() { DfgInitialize(); return ready; }
BOOL WINAPI DllMain(HMODULE module, DWORD reason, LPVOID) {
    if (reason == DLL_PROCESS_ATTACH) { selfModule = module; DisableThreadLibraryCalls(module); }
    return TRUE;
}
