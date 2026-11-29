#include <stdio.h>
#include <unistd.h>
#include <string.h>
#include <pthread.h>

#include <string>
#include <string_view>

#include <jni.h>
#include <dlfcn.h>
#include <android/log.h>

#include <quickjs.h>

#include "helper.h"
#include "binding.h"

#define LOG_TAG "uwu nya"
#define LOGI(...) __android_log_print(ANDROID_LOG_INFO, LOG_TAG, __VA_ARGS__)

std::string mod_path;

static JSModuleDef* loadModule(JSContext* ctx, const char* name, void* opaque){
	std::string src = helper::read(name);
	
	JSValue v = JS_Eval(ctx, src.c_str(), src.length(), name, JS_EVAL_TYPE_MODULE | JS_EVAL_FLAG_COMPILE_ONLY);
	
	if(JS_IsException(v)){
		JS_FreeValue(ctx, v);
		return NULL;
	}
	JSModuleDef* m = (JSModuleDef*)JS_VALUE_GET_PTR(v);
	meta(ctx, m);

	JS_FreeValue(ctx, v);
	return m;
}
void jsrt(std::string js, std::string file){
	JSRuntime* rt = JS_NewRuntime();
	JSContext* ctx = JS_NewContext(rt);
		
	JS_SetModuleLoaderFunc(rt, NULL, loadModule, NULL);

	bind(ctx, mod_path);

	JSValue v = JS_Eval(ctx, js.c_str(), js.size(), file.c_str(), JS_EVAL_TYPE_MODULE);

	if(JS_IsException(v)){
		LOGI("aww scheise something fucky wuckied in the jsrt...");
		JSValue exc = JS_GetException(ctx);
		const char* estr_ogen = JS_ToCString(ctx, exc);
		LOGI(": %s", estr_ogen);
		JS_FreeCString(ctx, estr_ogen);

		JSValue stack = JS_GetPropertyStr(ctx, exc, "stack");
		const char* sstr = JS_ToCString(ctx, stack);
		LOGI("> %s", sstr);
		JS_FreeCString(ctx, sstr);

		JS_FreeValue(ctx, exc);
	} else {
		LOGI("jsrt execution sucesful!! >w< mriumriumriumriumriu~");
	}

	JS_FreeValue(ctx, v);
	
	// JS_FreeContext(ctx);
	// JS_FreeRuntime(rt);
}


uintptr_t base = 0;
uintptr_t getBase(const char* moduleName){
	uintptr_t base = 0;
	char line[512];
	
	FILE* fp = fopen("/proc/self/maps", "r");
	if(!fp) return 0;

	while(fgets(line, sizeof(line), fp)){
		if(strstr(line, moduleName)){
			if(sscanf(line, "%lx-", &base) == 1){
				break;
			}
		}
	}
	fclose(fp);
	return base;
}
void* findBase(void* arg){
	while(!base){
		base = getBase("libil2cpp.so");
		usleep(100000);
	}
	LOGI("base addr found: 0x%lx", base);
	return NULL;
}

// virtual functions from game internals

JNIEXPORT jint JNICALL JNI_OnLoad(JavaVM* vm, void* reserved){
	LOGI("hewwo meow mod menu is awaken...");

	pthread_t t_id;
	pthread_create(&t_id, NULL, findBase, NULL);
	pthread_detach(t_id);	

	return JNI_VERSION_1_6;
}

extern "C" {
	JNIEXPORT void JNICALL Java_com_mod_modmenu_testop(JNIEnv* env, jclass jc){
		LOGI("nyaaaa!!!~~~_");
	}
	JNIEXPORT void JNICALL Java_com_mod_modmenu_loadZip(JNIEnv* env, jclass jc, jstring jstr){
		const char* cstr = env->GetStringUTFChars(jstr, nullptr);
		if(cstr == nullptr) return;
	
		LOGI("%s", cstr);
		mod_path = cstr;

		env->ReleaseStringUTFChars(jstr, cstr);
	}
	JNIEXPORT void JNICALL Java_com_mod_modmenu_runMod(JNIEnv* env, jclass jc){
		std::string addr = mod_path + "/Modified/1.mod/main.js";
		// const char* contents = helper::read(addr).c_str();
		std::string contents = helper::read(addr);
		LOGI("READ: %s\n", contents.c_str());
		jsrt(contents, addr);		
	}
}
