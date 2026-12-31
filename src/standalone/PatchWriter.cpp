#include "Runtime.h"
#include "Patcher.h"
#include <stdexcept>
unsigned dfgWrites = 0, dfgFailures = 0;
void patcher::PatchAddress(void* address, const std::vector<BYTE>* patch) {
    DWORD oldProtect = 0, ignored = 0;
    if (!address || !patch || patch->empty() || !VirtualProtect(address, patch->size(), PAGE_EXECUTE_READWRITE, &oldProtect)) {
        ++dfgFailures; DfgLog("PATCH_WRITE_FAILED address=%p error=%lu", address, GetLastError()); throw std::runtime_error("patch write failed");
    }
    std::memcpy(address, patch->data(), patch->size());
    bool verified = std::memcmp(address, patch->data(), patch->size()) == 0;
    bool restored = VirtualProtect(address, patch->size(), oldProtect, &ignored) != FALSE;
    bool flushed = FlushInstructionCache(GetCurrentProcess(), address, patch->size()) != FALSE;
    if (verified && restored && flushed) { ++dfgWrites; DfgLog("PATCH_WRITE_VERIFIED address=%p bytes=%zu", address, patch->size()); }
    else { ++dfgFailures; DfgLog("PATCH_VERIFY_FAILED address=%p verified=%d protection_restored=%d cache_flushed=%d", address, verified, restored, flushed); throw std::runtime_error("patch verification failed"); }
}
