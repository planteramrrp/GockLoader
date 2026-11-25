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


const Il2Cpp::Class* Color;

const Il2Cpp::Class* XNAVector2;
const Il2Cpp::MethodInfo* CtorXNAVector2;

const Il2Cpp::Class* UnityVector2;
const Il2Cpp::MethodInfo* CtorUnityVector2;

const Il2Cpp::MethodInfo* CtorTexture2D;
const Il2Cpp::MethodInfo* CtorGraphicsDevice;
const Il2Cpp::MethodInfo* DrawAtPosition;
const Il2Cpp::MethodInfo* RegisterPickingRegion;
const Il2Cpp::MethodInfo* GetMouseButtonDown;
const Il2Cpp::MethodInfo* IsCursorOverAtPosition;
const Il2Cpp::MethodInfo* GetFrameCount;

const Il2Cpp::Class* ActionButtonLayout;
const Il2Cpp::MethodInfo* CtorActionButtonLayout;

const Il2Cpp::Class* BaseInput;
const Il2Cpp::Class* Screen;
const Il2Cpp::Class* Main;

Il2Cpp::FieldInfo* Location_Field;
Il2Cpp::FieldInfo* XNAVector2X_Field;
Il2Cpp::FieldInfo* XNAVector2Y_Field;
Il2Cpp::FieldInfo* Scale_Field;
Il2Cpp::FieldInfo* PickBorder_Field;
Il2Cpp::FieldInfo* PickOffset_Field;
Il2Cpp::FieldInfo* Button_Color_Field;
Il2Cpp::FieldInfo* UseCircle_Field;

struct Vector2{
	float x;
	float y;
};

Il2Cpp::Object* CtXNAVector2(float x, float y){
	Il2Cpp::Exception* exc;
	Il2Cpp::Object* vec = Il2Cpp::object_new(XNAVector2);

	void* argc[2] = { &x, &y };

	Il2Cpp::runtime_invoke(CtorXNAVector2, vec, argc, &exc);
	return vec;
}
void SetXNAVector2(void* field_addr, float x, float y){
	*(float*)Il2Cpp::instance_field(field_addr, const_cast<Il2Cpp::Class*>(XNAVector2), XNAVector2X_Field) = x;
	*(float*)Il2Cpp::instance_field(field_addr, const_cast<Il2Cpp::Class*>(XNAVector2), XNAVector2Y_Field) = y;
}
template <typename T>
T ClassGetter(Il2Cpp::Class* klass, const char* str){
	const Il2Cpp::PropertyInfo* property = Il2Cpp::class_get_property_from_name(klass, str);
	const Il2Cpp::MethodInfo* get = Il2Cpp::property_get_get_method(const_cast<Il2Cpp::PropertyInfo*>(property));

	Il2Cpp::Exception* ex = nullptr;
	Il2Cpp::Object* robj = Il2Cpp::runtime_invoke(get, nullptr, nullptr, &ex);

	return *(T*)Il2Cpp::object_unbox(robj);
}
Il2Cpp::Object* ClassObjGetter(Il2Cpp::Class* klass, const char* str){
	const Il2Cpp::PropertyInfo* property = Il2Cpp::class_get_property_from_name(klass, str);
	const Il2Cpp::MethodInfo* get = Il2Cpp::property_get_get_method(const_cast<Il2Cpp::PropertyInfo*>(property));

	Il2Cpp::Exception* ex = nullptr;
	Il2Cpp::Object* r = Il2Cpp::runtime_invoke(get, nullptr, nullptr, &ex);
	if(ex != nullptr) LOGI("ffufucckckkc");
	return r;
}
template <typename T>
T ObjField(Il2Cpp::Object* obj, const Il2Cpp::Class* klass, const char* str){
	Il2Cpp::FieldInfo* field = Il2Cpp::class_get_field_from_name(const_cast<Il2Cpp::Class*>(klass), str);	
	void* addr = instance_field(obj, const_cast<Il2Cpp::Class*>(klass), field);

	return *(T*)addr;
}
template <typename T>
T ObjGetter(Il2Cpp::Object* obj, const char* str){
	const Il2Cpp::PropertyInfo* property = Il2Cpp::class_get_property_from_name(Il2Cpp::object_get_class(obj), str);
	const Il2Cpp::MethodInfo* get = Il2Cpp::property_get_get_method(const_cast<Il2Cpp::PropertyInfo*>(property));

	Il2Cpp::Exception* ex = nullptr;
	Il2Cpp::Object* robj = Il2Cpp::runtime_invoke(get, obj, nullptr, &ex);
	
	return *(T*)Il2Cpp::object_unbox(robj);
}

Il2Cpp::Object* CtActionButtonLayout(float x, float y, const char* color_str){
	Il2Cpp::Exception* exc;
	
	Il2Cpp::Object* layout = Il2Cpp::object_new(ActionButtonLayout);
	Il2Cpp::runtime_invoke(CtorActionButtonLayout, layout, nullptr, &exc);	

 	void* location = Il2Cpp::instance_field(layout, const_cast<Il2Cpp::Class*>(ActionButtonLayout), Location_Field);
 	void* scale = Il2Cpp::instance_field(layout, const_cast<Il2Cpp::Class*>(ActionButtonLayout), Scale_Field);
 	void* pick_border = Il2Cpp::instance_field(layout, const_cast<Il2Cpp::Class*>(ActionButtonLayout), PickBorder_Field);
 	void* pick_offset = Il2Cpp::instance_field(layout, const_cast<Il2Cpp::Class*>(ActionButtonLayout), PickOffset_Field);
 	void* color = Il2Cpp::instance_field(layout, const_cast<Il2Cpp::Class*>(ActionButtonLayout), Button_Color_Field);
 	void* use_circle_picking_region = Il2Cpp::instance_field(layout, const_cast<Il2Cpp::Class*>(ActionButtonLayout), UseCircle_Field);

	Il2Cpp::FieldInfo* color_field = Il2Cpp::class_get_field_from_name(const_cast<Il2Cpp::Class*>(Color), color_str);

	SetXNAVector2(location, x, y);
	*(float*)scale = 1.0;
	SetXNAVector2(pick_border, 50, 50);
	SetXNAVector2(pick_offset, 0, 0);
	*(bool*)use_circle_picking_region = true;

	uint32_t al = 0;
	memcpy(color, class_field(const_cast<Il2Cpp::Class*>(Color), color_field), Il2Cpp::class_value_size(const_cast<Il2Cpp::Class*>(Color), &al));	

	Il2Cpp::runtime_invoke(RegisterPickingRegion, nullptr, (void**)&layout, &exc);

	return layout;
}	

enum ControlType {
	BUTTON,
	TOGGLE,
	SLIDER
};
struct Button {
	std::string icon_path;
	Il2Cpp::Object* layout;
};
struct Toggle {
	bool value;
	Il2Cpp::Object* layout;
};
struct Slider {
	double minimum;
	double maximum;
	double value;	
	std::string description;
	Il2Cpp::Object* layout;
};
struct Control {
	int ControlType;

	std::string title = "";
	bool visible = true;
	JSValue handler = JS_NULL;
		Button button;
		Toggle toggle;
		Slider slider;

	int x;
	int y;
};

// use ints for keys until this breaks some shitty mod
// handle as string in js just in case
//
std::unordered_map<int, Control> controls;
int count = 0;

static JSValue ControlsAdd(JSContext* ctx, JSValueConst this_val, int argc, JSValueConst* argv){
	const char* type = JS_ToCString(ctx, argv[0]);
	LOGI("now spawning in a %s...", type);

	if(strcmp(type, "button") == 0){
		Control control;
			control.ControlType = BUTTON;
			control.button.icon_path = "";
			control.button.layout = CtActionButtonLayout(50, 50, "OrangeRed"); // temp coords
			control.x = 50;
			control.y = 50;
		controls[count] = control;
	
		LOGI("new button >w<!~");
	} else if(strcmp(type, "toggle") == 0){
		Control control;
			control.ControlType = TOGGLE;
			control.toggle.value = false;
			control.button.layout = CtActionButtonLayout(50, 50, "OrangeRed"); // temp coords
			control.x = 50;
			control.y = 50;
		controls[count] = control;

		LOGI("new toggle >w<!~");
	} else if(strcmp(type, "slider") == 0){
		Control control;
			control.ControlType = SLIDER;
			control.slider.minimum = 0;
			control.slider.maximum = 1;
			control.slider.value = 0;
			control.slider.description = "";
		controls[count] = control;

		LOGI("new slider >w<!~");
	} else {
		LOGI("error: invalid control type");
		return JS_UNDEFINED;
	}

	count++;
	
	JS_FreeCString(ctx, type);	
	return JS_NewString(ctx, std::to_string(count - 1).c_str());
}
static JSValue ControlsRemoveAll(JSContext* ctx, JSValueConst this_val, int argc, JSValueConst* argv){
	controls.clear();
		
	LOGI("all controls gone aahaha l bozo");
	return JS_UNDEFINED;
}



static JSValue SetTitle(JSContext* ctx, JSValueConst this_val, int argc, JSValueConst* argv){
	const char* id = JS_ToCString(ctx, argv[0]);
	const char* title = JS_ToCString(ctx, argv[1]);

	controls[atoi(id)].title = title;
		
	LOGI("%s title <- %s", id, title);

	JS_FreeCString(ctx, id);
	JS_FreeCString(ctx, title);	
	return JS_UNDEFINED;
}
static JSValue SetVisible(JSContext* ctx, JSValueConst this_val, int argc, JSValueConst* argv){
	const char* id = JS_ToCString(ctx, argv[0]);
	bool b = JS_ToBool(ctx, argv[1]);

	controls[atoi(id)].visible = b;

	LOGI("%s visible <- %b", id, b);

	JS_FreeCString(ctx, id);
	return JS_UNDEFINED;
}
static JSValue SetHandler(JSContext* ctx, JSValueConst this_val, int argc, JSValueConst* argv){
	const char* id = JS_ToCString(ctx, argv[0]);

	controls[atoi(id)].handler = JS_DupValue(ctx, argv[1]);

	LOGI("%s handler set!", id);

	JS_FreeCString(ctx, id);
	return JS_UNDEFINED;
}



static JSValue ButtonIcon(JSContext* ctx, JSValueConst this_val, int argc, JSValueConst* argv){
	const char* id = JS_ToCString(ctx, argv[0]);
	const char* path = JS_ToCString(ctx, argv[1]);

	controls[atoi(id)].button.icon_path = path;

	LOGI("%s icon <- %s", id, path);

	JS_FreeCString(ctx, path);
	JS_FreeCString(ctx, id);
	return JS_UNDEFINED;
}



static JSValue ToggleValue(JSContext* ctx, JSValueConst this_val, int argc, JSValueConst* argv){
	const char* id = JS_ToCString(ctx, argv[0]);
	bool b = JS_ToBool(ctx, argv[1]);

	controls[atoi(id)].toggle.value = b;

	LOGI("%s toggle value <- %b", id, b);

	JS_FreeCString(ctx, id);
	return JS_UNDEFINED;
}



static JSValue SliderMinimum(JSContext* ctx, JSValueConst this_val, int argc, JSValueConst* argv){
	const char* id = JS_ToCString(ctx, argv[0]);
	double m;
	JS_ToFloat64(ctx, &m, argv[1]);

	controls[atoi(id)].slider.minimum = m;

	LOGI("%s minimum <- %f", id, m);

	JS_FreeCString(ctx, id);
	return JS_UNDEFINED;
}
static JSValue SliderMaximum(JSContext* ctx, JSValueConst this_val, int argc, JSValueConst* argv){
	const char* id = JS_ToCString(ctx, argv[0]);
	double m;
	JS_ToFloat64(ctx, &m, argv[1]);

	controls[atoi(id)].slider.maximum = m;

	LOGI("%s maximum <- %f", id, m);

	JS_FreeCString(ctx, id);
	return JS_UNDEFINED;
}
static JSValue SliderValue(JSContext* ctx, JSValueConst this_val, int argc, JSValueConst* argv){
	const char* id = JS_ToCString(ctx, argv[0]);
	double m;
	JS_ToFloat64(ctx, &m, argv[1]);

	controls[atoi(id)].slider.value = m;

	LOGI("%s value <- %f", id, m);

	JS_FreeCString(ctx, id);
	return JS_UNDEFINED;
}
static JSValue SliderDescription(JSContext* ctx, JSValueConst this_val, int argc, JSValueConst* argv){
	const char* id = JS_ToCString(ctx, argv[0]);
	const char* desc = JS_ToCString(ctx, argv[1]);

	controls[atoi(id)].slider.description = desc;
		
	LOGI("%s description <- %s", id, desc);

	JS_FreeCString(ctx, id);
	JS_FreeCString(ctx, desc);	
	return JS_UNDEFINED;
}


Il2Cpp::Object* mouse_position(){
	return ClassObjGetter(const_cast<Il2Cpp::Class*>(BaseInput), "mousePosition");
}
bool mouse_down(){
	int count = ClassGetter<int>(const_cast<Il2Cpp::Class*>(BaseInput), "touchCount");
	if(count > 0) return true;
	else return false;
}

int last_frame = -1;

bool prev_click = false;
bool click = false;
int since = 0;

static JSValue InputHandler(JSContext* ctx, JSValueConst this_val, int argc, JSValueConst* argv){
	
	Il2Cpp::Exception* exc;
	int curr_frame = *(int*)Il2Cpp::object_unbox(Il2Cpp::runtime_invoke(GetFrameCount, nullptr, nullptr, &exc));

	LOGI("inoputa la handlera");
	bool is_down = mouse_down();

	// if(curr_frame != last_frame){
	//  	last_frame = curr_frame;
		// click = ClassGetter<bool>(const_cast<Il2Cpp::Class*>(Main), "mouseLeftRelease") && ClassGetter<bool>(const_cast<Il2Cpp::Class*>(Main), "mouseLeft");
		// click = (is_down && !prev_click);
		if(is_down){
			// click = curr_frame - since < 30;
			since++;
			LOGI("%d click counterrrr", since);
			click = since == 1;
		} else {
			// since = curr_frame;
			since = 0;
			click = false;
		}
	
		// int btn = 0;
		// void* a[1] = { &btn };

		// click = *(bool*)Il2Cpp::object_unbox(Il2Cpp::runtime_invoke(GetMouseButtonDown, nullptr, a, &exc));
		prev_click = is_down;
	// }

	int height = ClassGetter<int>(const_cast<Il2Cpp::Class*>(Screen), "height");
	Il2Cpp::Object* cursor_boxed = mouse_position();
	Vector2* cursor = (Vector2*)Il2Cpp::object_unbox(cursor_boxed);
	Il2Cpp::Object* scaled = CtXNAVector2(cursor->x / 4.0f, (height - cursor->y) / 4.0f);
	LOGI("%d height", height);
	LOGI("got %s...", cursor_boxed->klass->name);

	LOGI("tl cursor x: %f y: %f", cursor->x, cursor->y);
	LOGI("tl scaled x: %f y: %f", ObjField<float>(scaled, XNAVector2, "X"), ObjField<float>(scaled, XNAVector2, "Y"));

	// static bool state = false;

	DILDO("tl frame: %d  down: %d  prev: %d  down: %d", curr_frame, is_down, prev_click, click);

	for(auto& [id, control] : controls){
		if(control.ControlType == BUTTON){
			LOGI("rendering button owo");
			int cstate = 2;
			float scale = 1.0f;

			void* draw_args[5];
				draw_args[0] = (void*)control.button.layout;
				draw_args[1] = CtXNAVector2(control.x, control.y);
				draw_args[2] = nullptr; // temp
				draw_args[3] = &cstate;
				draw_args[4] = &scale;
			Il2Cpp::runtime_invoke(DrawAtPosition, nullptr, draw_args, &exc);
	

			if(click){

			void* cq_args[3];
				cq_args[0] = scaled;
				cq_args[1] = control.button.layout;
				cq_args[2] = CtXNAVector2(control.x, control.y);

			last_frame = curr_frame;
			if(*(bool*)Il2Cpp::object_unbox(Il2Cpp::runtime_invoke(IsCursorOverAtPosition, nullptr, cq_args, &exc))){
				LOGI("tl click!");
				// TODO: make on-down clicking work
			}
			
			}
		}
		if(control.ControlType == TOGGLE){
			int cstate = 2;
			float scale = 1.0f;

			void* draw_args[5];
				draw_args[0] = (void*)control.toggle.layout;
				draw_args[1] = (void*)CtXNAVector2(control.x, control.y);
				draw_args[2] = nullptr; // temp
				draw_args[3] = &cstate;
				draw_args[4] = &scale;
			Il2Cpp::Exception* exc;
			Il2Cpp::runtime_invoke(DrawAtPosition, nullptr, draw_args, &exc);
		}
		if(control.ControlType == SLIDER){
			// [megamind peephole.png]
		}
	}

	// return jsv;
	LOGI("tl calling drawer!");
    JSValueConst relay[argc-1];
    for(int i = 1; i < argc; i++) relay[i-1] = argv[i];
    return JS_Call(ctx, argv[0], JS_UNDEFINED, argc-1, relay);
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

	

		Color = Il2Cpp::get_class("Microsoft.Xna.Framework.Graphics", "Color");

		XNAVector2 = Il2Cpp::get_class("Microsoft.Xna.Framework", "Vector2");
		CtorXNAVector2 = Il2Cpp::get_function("Microsoft.Xna.Framework", "Vector2", "void .ctor(float x, float y)");

		UnityVector2 = Il2Cpp::get_class("UnityEngine", "Vector2");
		CtorUnityVector2 = Il2Cpp::get_function("UnityEngine", "Vector2", "void .ctor(float x, float y)");

		CtorTexture2D = Il2Cpp::get_function("Microsoft.Xna.Framework.Graphics", "Texture2D", "void .ctor(Microsoft.Xna.Framework.Graphics.GraphicsDevice device, int width, int height)");
		CtorGraphicsDevice = Il2Cpp::get_function("Microsoft.Xna.Framework.Graphics", "GraphicsDevice", ".ctor");
		DrawAtPosition = Il2Cpp::get_function("", "GUIQuickActionButton", "DrawAtPosition");
		RegisterPickingRegion = Il2Cpp::get_function("", "GUIQuickActionButton", "RegisterPickingRegion");
		IsCursorOverAtPosition = Il2Cpp::get_function("", "GUIQuickActionButton", "IsCursorOverAtPosition");
		GetMouseButtonDown = Il2Cpp::get_function("UnityEngine", "Input", "GetMouseButtonDown");
		GetFrameCount = Il2Cpp::get_function("UnityEngine", "Time", "get_frameCount");

		ActionButtonLayout = Il2Cpp::get_class("", "QuickActionButton_Layout");
		CtorActionButtonLayout = Il2Cpp::get_function("", "QuickActionButton_Layout", ".ctor");

		Main = Il2Cpp::get_class("Terraria", "Main");
		BaseInput = Il2Cpp::get_class("UnityEngine.EventSystems", "BaseInput");
		Screen = Il2Cpp::get_class("UnityEngine", "Screen");

		Location_Field = Il2Cpp::class_get_field_from_name(const_cast<Il2Cpp::Class*>(ActionButtonLayout), "Location");
		XNAVector2X_Field = Il2Cpp::class_get_field_from_name(const_cast<Il2Cpp::Class*>(XNAVector2), "X");
		XNAVector2Y_Field = Il2Cpp::class_get_field_from_name(const_cast<Il2Cpp::Class*>(XNAVector2), "Y");
		Button_Color_Field = Il2Cpp::class_get_field_from_name(const_cast<Il2Cpp::Class*>(ActionButtonLayout), "Color");
		Scale_Field = Il2Cpp::class_get_field_from_name(const_cast<Il2Cpp::Class*>(ActionButtonLayout), "Scale");
		PickBorder_Field = Il2Cpp::class_get_field_from_name(const_cast<Il2Cpp::Class*>(ActionButtonLayout), "PickBorder");
		PickOffset_Field = Il2Cpp::class_get_field_from_name(const_cast<Il2Cpp::Class*>(ActionButtonLayout), "PickOffset");
		UseCircle_Field = Il2Cpp::class_get_field_from_name(const_cast<Il2Cpp::Class*>(ActionButtonLayout), "UseCirclePickingRegion");

		// hook(ctx, Il2Cpp::get_function("Terraria", "Main", "DrawInterface"), JS_NewCFunction(ctx, InputHandler, "", 0));

		LOGI("construct deez nuts bwo :p");
	}
}
