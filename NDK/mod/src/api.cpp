#include <quickjs.h>
#include <android/log.h>

#include "api.h"
#include "binding.h"
#include "hook.h"
#include "helper.h"
#include "json.h"

#include <cstdio>
#include <filesystem>
#include <unordered_map>
#include <string>


#define LOG_TAG "GockLoader uwu nya"
#define LOGI(...) __android_log_print(ANDROID_LOG_INFO, LOG_TAG, __VA_ARGS__)
#define DILDO(...) __android_log_print(ANDROID_LOG_WARN, "delta", __VA_ARGS__)

std::string base_addr;
static JSValue FileWrite(JSContext* ctx, JSValueConst this_val, int argc, JSValueConst* argv){
	const char* addr = JS_ToCString(ctx, argv[0]);
	const char* data = JS_ToCString(ctx, argv[1]);
	
	helper::write(helper::normalize(base_addr, addr), data);

	JS_FreeCString(ctx, addr);
	JS_FreeCString(ctx, data);
	// TODO: handle expected write, delete, read failure behaviour
	return JS_NewBool(ctx, true);
}
static JSValue FileRead(JSContext* ctx, JSValueConst this_val, int argc, JSValueConst* argv){
	const char* addr = JS_ToCString(ctx, argv[0]);

	return JS_NewString(ctx, helper::read(helper::normalize(base_addr, addr)).c_str());
}
static JSValue FileExists(JSContext* ctx, JSValueConst this_val, int argc, JSValueConst* argv){
	const char* addr = JS_ToCString(ctx, argv[0]);

		// "deprecate" helper::exists
	return JS_NewBool(ctx, std::filesystem::exists(helper::normalize(base_addr, addr)));
}
static JSValue FileDelete(JSContext* ctx, JSValueConst this_val, int argc, JSValueConst* argv){
	const char* addr = JS_ToCString(ctx, argv[0]);
	
	std::filesystem::remove(helper::normalize(base_addr, addr));

	JS_FreeCString(ctx, addr);
	return JS_NewBool(ctx, true);;
}



static JSValue DirCreate(JSContext* ctx, JSValueConst this_val, int argc, JSValueConst* argv){
	const char* addr = JS_ToCString(ctx, argv[0]);

	bool success = std::filesystem::create_directories(helper::normalize(base_addr, addr));

	JS_FreeCString(ctx, addr);
	return JS_NewBool(ctx, success);
}
static JSValue DirDelete(JSContext* ctx, JSValueConst this_val, int argc, JSValueConst* argv){
	const char* addr = JS_ToCString(ctx, argv[0]);

	bool success = std::filesystem::remove(helper::normalize(base_addr, addr));

	JS_FreeCString(ctx, addr);
	return JS_NewBool(ctx, success);
}
static JSValue DirExists(JSContext* ctx, JSValueConst this_val, int argc, JSValueConst* argv){
	const char* addr = JS_ToCString(ctx, argv[0]);

	JS_FreeCString(ctx, addr);
	return JS_NewBool(ctx, std::filesystem::exists(helper::normalize(base_addr, addr)));
}
static JSValue DirDirs(JSContext* ctx, JSValueConst this_val, int argc, JSValueConst* argv){
	const char* addr = JS_ToCString(ctx, argv[0]);
	JSValue arr = JS_NewArray(ctx);
	for(int i = 0; auto const& dir : std::filesystem::directory_iterator(helper::normalize(base_addr, addr))){
		if(std::filesystem::is_directory(dir)){
			std::string name = addr;
			name			+= "/";
			name			+= dir.path().filename().string();
			JS_SetPropertyUint32(ctx, arr, i, JS_NewString(ctx, name.c_str()));
			i++;
		}
	}

	JS_FreeCString(ctx, addr);
	return arr;
}
static JSValue DirFiles(JSContext* ctx, JSValueConst this_val, int argc, JSValueConst* argv){
	const char* addr = JS_ToCString(ctx, argv[0]);
	JSValue arr = JS_NewArray(ctx);
	for(int i = 0; auto const& file : std::filesystem::directory_iterator(helper::normalize(base_addr, addr))){
		// possibly interesting if we allow for anything that isnt a dir
		if(!std::filesystem::is_directory(file)){
			std::string name = addr;
			name			+= "/";
			name			+= file.path().filename().string();
			JS_SetPropertyUint32(ctx, arr, i, JS_NewString(ctx, name.c_str()));
			i++;
		}
	}

	JS_FreeCString(ctx, addr);
	return arr;
}



static JSValue PathName(JSContext* ctx, JSValueConst this_val, int argc, JSValueConst* argv){
	const char* addr = JS_ToCString(ctx, argv[0]);
	// const char* file = std::filesystem::path(helper::normalize(base_addr, addr)).filename().string().c_str();	
	const char* file = helper::name(addr).c_str();

	JS_FreeCString(ctx, addr);
	return JS_NewString(ctx, file);
}
static JSValue PathParent(JSContext* ctx, JSValueConst this_val, int argc, JSValueConst* argv){
	const char* addr = JS_ToCString(ctx, argv[0]);
	// const char* parent = std::filesystem::path(helper::normalize(base_addr, addr)).parent_path().c_str();	
	const char* parent = helper::parent(addr).c_str();

	JS_FreeCString(ctx, addr);
	return JS_NewString(ctx, parent);
}
static JSValue PathJoin(JSContext* ctx, JSValueConst this_val, int argc, JSValueConst* argv){
	std::string joined = "";
	for(int i = 0; i < argc; i++){
		if(i) joined += "/";	
		const char* segment = JS_ToCString(ctx, argv[i]);
		joined += segment;
		JS_FreeCString(ctx, segment);
	}
	return JS_NewString(ctx, joined.c_str());
}



static JSValue ControlsAdd(JSContext* ctx, JSValueConst this_val, int argc, JSValueConst* argv){
	LOGI("TODO: ControlsAdd unimplemented");
	return JS_UNDEFINED;
}
static JSValue ControlsRemoveAll(JSContext* ctx, JSValueConst this_val, int argc, JSValueConst* argv){
	LOGI("TODO: ControlsRemoveAll unimplemented");
	return JS_UNDEFINED;
}



static JSValue SetTitle(JSContext* ctx, JSValueConst this_val, int argc, JSValueConst* argv){
	LOGI("TODO: SetTitle unimplemented");
	return JS_UNDEFINED;
}
static JSValue SetVisible(JSContext* ctx, JSValueConst this_val, int argc, JSValueConst* argv){
	LOGI("TODO: SetVisible nimplemented");
	return JS_UNDEFINED;
}
static JSValue SetHandler(JSContext* ctx, JSValueConst this_val, int argc, JSValueConst* argv){
	LOGI("TODO: SetHandler unimplemented");
	return JS_UNDEFINED;
}



static JSValue ButtonIcon(JSContext* ctx, JSValueConst this_val, int argc, JSValueConst* argv){
	LOGI("TODO: ButtonIcon unimplemented");
	return JS_UNDEFINED;
}



static JSValue ToggleValue(JSContext* ctx, JSValueConst this_val, int argc, JSValueConst* argv){
	LOGI("TODO: ToggleValue unimplemented");
	return JS_UNDEFINED;
}



static JSValue SliderMinimum(JSContext* ctx, JSValueConst this_val, int argc, JSValueConst* argv){
	LOGI("TODO: SliderMinimum unimplemented");
	return JS_UNDEFINED;
}
static JSValue SliderMaximum(JSContext* ctx, JSValueConst this_val, int argc, JSValueConst* argv){
	LOGI("TODO: SliderMaximum unimplemented");
	return JS_UNDEFINED;
}
static JSValue SliderValue(JSContext* ctx, JSValueConst this_val, int argc, JSValueConst* argv){
	LOGI("TODO: SliderValue unimplemented");
	return JS_UNDEFINED;
}
static JSValue SliderDescription(JSContext* ctx, JSValueConst this_val, int argc, JSValueConst* argv){
	LOGI("TODO: SliderDescription unimplemented");
	return JS_UNDEFINED;
}



namespace api {

	void ConstructAPI(JSContext* ctx, std::string mod_path, JSValue& tl){
		base_addr = mod_path;



		// tl.mod.*
		JSValue tl_mod = JS_NewObject(ctx);
		Json settings;
		// TODO: deal with mod_dir.json files and uuid

		std::string settings_str = helper::read(mod_path + "/Settings.json");
		// std::string one_str = helper::read(mod_path + "/Modified/1.json");
		if(settings_str.length() && settings.parse(settings_str.c_str())){
			LOGI(" - successfully parsed Settings.json! >w<");
			JS_SetPropertyStr(ctx, tl_mod, "name", JS_NewString(ctx, settings.parsed["name"].c_str()));
			JS_SetPropertyStr(ctx, tl_mod, "packUuid", JS_NewString(ctx, settings.parsed["guid"].c_str()));
			JS_SetPropertyStr(ctx, tl_mod, "packStructureVersion", JS_NewString(ctx, settings.parsed["packStructureVersion"].c_str()));
		} else {
			LOGI(" * failed to parse Settings.json :c");
			JS_SetPropertyStr(ctx, tl_mod, "name", JS_UNDEFINED);
			JS_SetPropertyStr(ctx, tl_mod, "packUuid", JS_UNDEFINED);
			JS_SetPropertyStr(ctx, tl_mod, "packStructureVersion", JS_UNDEFINED);
		}
		JS_SetPropertyStr(ctx, tl_mod, "dataDirectory", JS_NewString(ctx, mod_path.c_str()));
		JS_SetPropertyStr(ctx, tl_mod, "path", JS_NewString(ctx, (mod_path + "/Modified/1.mod").c_str()));
		JS_SetPropertyStr(ctx, tl, "mod", tl_mod);



		// tl.file.*
		JSValue tl_file = JS_NewObject(ctx);

	  	JS_SetPropertyStr(ctx, tl_file, "delete", JS_NewCFunction(ctx, FileDelete, "delete", 1));
      	JS_SetPropertyStr(ctx, tl_file, "exists", JS_NewCFunction(ctx, FileExists, "exists", 1));
      	JS_SetPropertyStr(ctx, tl_file, "read", JS_NewCFunction(ctx, FileRead, "read", 1));
      	JS_SetPropertyStr(ctx, tl_file, "write", JS_NewCFunction(ctx, FileWrite, "write", 2));
		JS_SetPropertyStr(ctx, tl, "file", tl_file);



		// tl.directory.*
		JSValue tl_directory = JS_NewObject(ctx);

		JS_SetPropertyStr(ctx, tl_directory, "create", JS_NewCFunction(ctx, DirCreate, "create", 1));
		JS_SetPropertyStr(ctx, tl_directory, "delete", JS_NewCFunction(ctx, DirDelete, "delete", 1));
		JS_SetPropertyStr(ctx, tl_directory, "exists", JS_NewCFunction(ctx, DirExists, "exists", 1));
		JS_SetPropertyStr(ctx, tl_directory, "listDirectories", JS_NewCFunction(ctx, DirDirs, "listDirectories", 1));
		JS_SetPropertyStr(ctx, tl_directory, "listFiles", JS_NewCFunction(ctx, DirFiles, "listFiles", 1));
		JS_SetPropertyStr(ctx, tl, "directory", tl_directory);



		// tl.path.*
		JSValue tl_path = JS_NewObject(ctx);
		
		JS_SetPropertyStr(ctx, tl_path, "getName", JS_NewCFunction(ctx, PathName, "getName", 1));
		JS_SetPropertyStr(ctx, tl_path, "getParentPath", JS_NewCFunction(ctx, PathParent, "getParentPath", 1));
		JS_SetPropertyStr(ctx, tl_path, "join", JS_NewCFunction(ctx, PathJoin, "join", 0));
		JS_SetPropertyStr(ctx, tl, "path", tl_path);



		// tl.info.*
		JSValue tl_info = JS_NewObject(ctx);
		
		JS_SetPropertyStr(ctx, tl_info, "terrariaVersionName", JS_NewString(ctx, "1.4.5.8.1"));
		JS_SetPropertyStr(ctx, tl_info, "terrariaVersionCode", JS_NewInt32(ctx, 301720));	
		JS_SetPropertyStr(ctx, tl, "info", tl_info);



		// tl.cheatMenu.*
		JSValue tl_cheatmenu = JS_NewObject(ctx);

		// tl.cheatMenu.modControls.*
		JSValue tl_controls = JS_NewObject(ctx);

		JS_SetPropertyStr(ctx, tl_controls, "add", JS_NewCFunction(ctx, ControlsAdd, "add", 1));
		JS_SetPropertyStr(ctx, tl_controls, "removeAll", JS_NewCFunction(ctx, ControlsRemoveAll, "removeAll", 0));


		// tl.cheatMenu.modControls.button.*
		JSValue tl_button = JS_NewObject(ctx);

		JS_SetPropertyStr(ctx, tl_button, "setTitle", JS_NewCFunction(ctx, SetTitle, "setTitle", 2));
		JS_SetPropertyStr(ctx, tl_button, "setVisible", JS_NewCFunction(ctx, SetVisible, "setVisible", 2));
		JS_SetPropertyStr(ctx, tl_button, "setIcon", JS_NewCFunction(ctx, ButtonIcon, "setIcon", 2));
		JS_SetPropertyStr(ctx, tl_button, "setOnClickListener", JS_NewCFunction(ctx, SetHandler, "setOnClickListener", 2));
		JS_SetPropertyStr(ctx, tl_controls, "button", tl_button);


		// tl.cheatMenu.modControls.toggle.*
		JSValue tl_toggle = JS_NewObject(ctx);

		JS_SetPropertyStr(ctx, tl_toggle, "setTitle", JS_NewCFunction(ctx, SetTitle, "setTitle", 2));
		JS_SetPropertyStr(ctx, tl_toggle, "setVisible", JS_NewCFunction(ctx, SetVisible, "setVisible", 2));
		JS_SetPropertyStr(ctx, tl_toggle, "setValue", JS_NewCFunction(ctx, ToggleValue, "setValue", 2));
		JS_SetPropertyStr(ctx, tl_toggle, "setOnValueChangeListener", JS_NewCFunction(ctx, SetHandler, "setOnValueChangeListener", 2));
		JS_SetPropertyStr(ctx, tl_controls, "toggle", tl_toggle);


		// tl.cheatMenu.modControls.slider.*
		JSValue tl_slider = JS_NewObject(ctx);

		JS_SetPropertyStr(ctx, tl_slider, "setTitle", JS_NewCFunction(ctx, SetTitle, "setTitle", 2));
		JS_SetPropertyStr(ctx, tl_slider, "setVisible", JS_NewCFunction(ctx, SetVisible, "setVisible", 2));
		JS_SetPropertyStr(ctx, tl_slider, "setMinimumValue", JS_NewCFunction(ctx, SliderMinimum, "setMinimumValue", 2));
		JS_SetPropertyStr(ctx, tl_slider, "setMaximumValue", JS_NewCFunction(ctx, SliderMaximum, "setMaximumValue", 2));
		JS_SetPropertyStr(ctx, tl_slider, "setValue", JS_NewCFunction(ctx, SliderValue, "setValue", 2));
		JS_SetPropertyStr(ctx, tl_slider, "setValueDescription", JS_NewCFunction(ctx, SliderDescription, "setValueDescription", 2));
		JS_SetPropertyStr(ctx, tl_slider, "setOnValueChangeListener", JS_NewCFunction(ctx, SetHandler, "setOnValueChangeListener", 2));
		JS_SetPropertyStr(ctx, tl_controls, "slider", tl_slider);


		JS_SetPropertyStr(ctx, tl_cheatmenu, "modControls", tl_controls);

		JS_SetPropertyStr(ctx, tl, "cheatMenu", tl_cheatmenu);

		LOGI("construct deez nuts bwo :p");
	}
}
