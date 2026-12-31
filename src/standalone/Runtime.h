#pragma once
#include <windows.h>
#include <filesystem>
#include <string>
#include <vector>
#include <algorithm>
#include <cstring>
#include <cstdio>
#include <cctype>
void DfgLog(const char* format, ...);
extern unsigned dfgWrites, dfgFailures;
