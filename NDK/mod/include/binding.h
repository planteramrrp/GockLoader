#pragma once

#include <quickjs.h>
#include <string>
#include "hook.h"

void meta(JSContext* ctx, JSModuleDef* m);
void bind(JSContext* ctx, std::string mod_path);
void hook(JSContext* ctx, const Il2Cpp::MethodInfo* fn, JSValue handler);
