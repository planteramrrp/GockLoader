#pragma once

#include <quickjs.h>
#include <string>

namespace api {
	void ConstructAPI(JSContext* ctx, std::string mod_path, JSValue& tl);
}
