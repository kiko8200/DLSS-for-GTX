#include <windows.h>
#include <dxgi.h>
#include <cstdio>
#include <string>
#include <initializer_list>
#pragma section(".dfgtest", read, execute)
__declspec(allocate(".dfgtest")) const unsigned char sample[] = {0x84,0xC0,0x75,0x05,0x49,0x8B,0xF4,0xEB,0x04,0x33,0xC0,0x8B,0xF0,0x42,0x8B,0x34,0x36,0x89,0x75,0x90,0xE8,0,0,0,0,0x84,0xC0,0x75};
int wmain(int argc, wchar_t** argv) {
    if(argc != 3) return 10;
    auto mod = LoadLibraryW(argv[1]); if(!mod) return 11;
    for (int id : {101, 102}) {
        auto resource = FindResourceW(mod, MAKEINTRESOURCEW(id), MAKEINTRESOURCEW(10));
        if (!resource || SizeofResource(mod, resource) < 500) return 16;
        auto data = reinterpret_cast<const char*>(LockResource(LoadResource(mod, resource)));
        if (!data || std::string(data, SizeofResource(mod, resource)).find("Permission is hereby granted") == std::string::npos) return 17;
    }
    auto factory = reinterpret_cast<HRESULT(WINAPI*)(REFIID,void**)>(GetProcAddress(mod,"CreateDXGIFactory"));
    auto factory1 = reinterpret_cast<HRESULT(WINAPI*)(REFIID,void**)>(GetProcAddress(mod,"CreateDXGIFactory1"));
    auto factory2 = reinterpret_cast<HRESULT(WINAPI*)(UINT,REFIID,void**)>(GetProcAddress(mod,"CreateDXGIFactory2"));
    auto result = reinterpret_cast<bool(*)()>(GetProcAddress(mod,"PatchResult"));
    if(!factory || !factory1 || !factory2 || !result) return 12;
    for(int i=0;i<3;++i) {
        IDXGIFactory* p = nullptr;
        auto hr = i==0 ? factory(__uuidof(IDXGIFactory),(void**)&p) : i==1 ? factory1(__uuidof(IDXGIFactory),(void**)&p) : factory2(0,__uuidof(IDXGIFactory),(void**)&p);
        printf("factory%d hr=%08lx object=%p\n",i,hr,p); if(FAILED(hr)||!p) return 13; p->Release();
    }
    bool expected = wcstol(argv[2],nullptr,10)!=0;
    printf("patch_result=%d expected=%d\n",result(),expected);
    if(result()!=expected) return 14;
    if(expected && (reinterpret_cast<const volatile unsigned char*>(sample)[25]!=0x0C || reinterpret_cast<const volatile unsigned char*>(sample)[26]!=0x01)) return 15;
    return 0;
}
