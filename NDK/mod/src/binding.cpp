// TODO: organize this code

#include <quickjs.h>
#include <android/log.h>

#include <string>
#include <vector>
#include <any>
#include <utility>
#include <unordered_map>

#include "hook.h"
#include "helper.h"
#include "api.h"

#define LOG_TAG "GockLoader uwu nya"
#define LOGI(...) __android_log_print(ANDROID_LOG_INFO, LOG_TAG, __VA_ARGS__)



struct HookFrame;
struct HookInfo;


JSValue to_js(JSContext* ctx, void* obj, const Il2Cpp::Type* type);
void* localize(JSContext* ctx, JSValueConst v, int typeenum, void* out);

static Il2Cpp::ArrayInfo* GetArrayInfo(JSContext* ctx, JSValueConst target);

static JSValue ConstructNativeObject(JSContext* ctx, int64_t pval, int64_t cpval);
static JSValue ConstructNativeClass(JSContext* ctx, const char* ns, const char* cn, int64_t cpval);
static JSValue ConstructNativeArray(JSContext* ctx, int64_t pval, int64_t cpval);
JSValue unbox(JSContext* ctx, Il2Cpp::Object* r, const Il2Cpp::Type* type);

static JSValue ndkcall(JSContext* ctx, JSValueConst this_val, int argc, JSValueConst* argv, int magic, JSValue* data);

extern "C" __attribute__((naked)) void* NativeFunctionHookBridge();
extern "C" uint64_t NativeFunctionHookHandler(void* p, HookFrame* f);
static JSValue NativeFunctionHook(JSContext* ctx, JSValueConst this_val, int argc, JSValueConst* argv, int magic, JSValue* data);

static JSValue NativeClassCtor(JSContext* ctx, JSValueConst this_val, int argc, JSValueConst* argv);
static JSValue NativeClassMakeGeneric(JSContext* ctx, JSValueConst this_val, int argc, JSValueConst* argv);
static JSValue NativeClassNew(JSContext* ctx, JSValueConst this_val, int argc, JSValueConst* argv);
static JSValue NativeClassRead(JSContext* ctx, JSValueConst this_val, int argc, JSValueConst* argv);
static JSValue NativeClassWrite(JSContext* ctx, JSValueConst this_val, int argc, JSValueConst* argv);

static JSValue NativeObjectCtor(JSContext* ctx, JSValueConst this_val, int argc, JSValueConst* argv);
static JSValue NativeObjectCall(JSContext* ctx, JSValueConst this_val, int argc, JSValueConst* argv, int magic, JSValue* data);
static JSValue NativeObjectRead(JSContext* ctx, JSValueConst this_val, int argc, JSValueConst* argv);
static JSValue NativeObjectWrite(JSContext* ctx, JSValueConst this_val, int argc, JSValueConst* argv);
static JSValue NativeObjectWrap(JSContext* ctx, JSValueConst this_val, int argc, JSValueConst* argv);
static JSValue NativeObjectUnwrap(JSContext* ctx, JSValueConst this_val, int argc, JSValueConst* argv);

static JSValue NativeArrayCloneResized(JSContext* ctx, JSValueConst this_val, int argc, JSValueConst* argv);
static JSValue NativeArrayRead(JSContext* ctx, JSValueConst this_val, int argc, JSValueConst* argv);
static JSValue NativeArrayWrite(JSContext* ctx, JSValueConst this_val, int argc, JSValueConst* argv);

static JSValue log(JSContext* ctx, JSValueConst this_val, int argc, JSValueConst* argv);
void bind(JSContext* ctx);

bool is_ref(const Il2Cpp::Type* t){
	switch(t->type){
		case Il2Cpp::TYPE_CLASS:
		case Il2Cpp::TYPE_OBJECT:
		case Il2Cpp::TYPE_SZARRAY:
		case Il2Cpp::TYPE_ARRAY:
			return true;
		case Il2Cpp::TYPE_GENERICINST:
		case Il2Cpp::TYPE_VALUETYPE:
			return !Il2Cpp::class_is_valuetype(Il2Cpp::class_from_type(t));
		default:
			return false;
	}
}

static JSValue log(JSContext* ctx, JSValueConst this_val, int argc, JSValueConst* argv){
    const char* arg = JS_ToCString(ctx, argv[0]);
	__android_log_print(ANDROID_LOG_INFO, "tl", "tl.log: %s\n", arg);

    JS_FreeCString(ctx, arg);
    return JS_UNDEFINED;
}
JSValue to_js(JSContext* ctx, void* obj, const Il2Cpp::Type* type){
	switch(type->type){
				break;
		case Il2Cpp::TYPE_BOOLEAN:	
			LOGI("bool return\n"); 
			return JS_NewBool(ctx, *(bool*)obj);
		case Il2Cpp::TYPE_CHAR:
			LOGI("char return\n");
			return JS_NewStringUTF16(ctx, (uint16_t*)obj, 1);
		case Il2Cpp::TYPE_I1: 
			LOGI("byte return\n");
			return JS_NewInt32(ctx, *(int8_t*)obj);
		case Il2Cpp::TYPE_U1: 
			LOGI("sbyte return\n");
			return JS_NewInt32(ctx, *(uint8_t*)obj);
		case Il2Cpp::TYPE_I2: 
			LOGI("short return\n");
			return JS_NewInt32(ctx, *(int16_t*)obj);
		case Il2Cpp::TYPE_U2: 	  
			LOGI("ushort return\n");
			return JS_NewInt32(ctx, *(uint16_t*)obj);
		case Il2Cpp::TYPE_I4: 
			LOGI("int return\n");
			return JS_NewInt32(ctx, *(int32_t*)obj);
		case Il2Cpp::TYPE_U4: 
			LOGI("uint return\n");
			return JS_NewInt32(ctx, *(uint32_t*)obj);
		case Il2Cpp::TYPE_I8: 
			LOGI("long return\n");
			return JS_NewInt64(ctx, *(int64_t*)obj);
		case Il2Cpp::TYPE_U8:
			LOGI("ulong return\n");
			return JS_NewInt64(ctx, *(uint64_t*)obj);
		case Il2Cpp::TYPE_R4:
			LOGI("float return\n");
			return JS_NewFloat64(ctx, *(float*)obj);
		case Il2Cpp::TYPE_R8: 
			LOGI("double return\n");
			return JS_NewFloat64(ctx, *(double*)obj);
		case Il2Cpp::TYPE_STRING: {
			LOGI("string return\n");
			Il2Cpp::String* s = *(Il2Cpp::String**)obj;
			LOGI("chars=%s len=%d", s->chars, s->length);
			return JS_NewStringUTF16(ctx, s->chars, s->length);
		} 

		case Il2Cpp::TYPE_GENERICINST:
		case Il2Cpp::TYPE_VALUETYPE: {
			LOGI("valuetype/genericinst return\n");

			Il2Cpp::Class* k = Il2Cpp::class_from_type(type);
			if(Il2Cpp::class_is_valuetype(k)){
				if(Il2Cpp::class_is_enum(k))
					return to_js(ctx, obj, Il2Cpp::class_enum_basetype(k));
				// handle enums
				return ConstructNativeObject(ctx, (int64_t)obj, (int64_t)k);
			}
		} default:
			LOGI("obj return\n");

			return ConstructNativeObject(ctx, (int64_t)obj, (int64_t)Il2Cpp::object_get_class((Il2Cpp::Object*)obj));
			// return JS_UNDEFINED;
	}
}
void* localize(JSContext* ctx, JSValueConst v, int typeenum, void* out){
	if (JS_IsNull(v)){
		LOGI("null conv");
		return nullptr;
	} else if (JS_IsUndefined(v)){
		LOGI("undefined conv");
		return nullptr;
	} else if (JS_IsException(v)){
		LOGI("oh shit\n");
		return nullptr;
	}
	switch(typeenum){
		case Il2Cpp::TYPE_BOOLEAN:	{
			LOGI("bool conv\n"); 
			
			*(bool*)out = JS_ToBool(ctx, v);
			return out;
		} case Il2Cpp::TYPE_CHAR:	{
			const char* cstr = JS_ToCString(ctx, v);
			LOGI("char conv: %s", cstr);

			void* p = (void*)Il2Cpp::string_new(cstr);
			JS_FreeCString(ctx, cstr);
			return p;
		} case Il2Cpp::TYPE_I1: 	{
			int32_t n = 0;
			JS_ToInt32(ctx, &n, v);

			LOGI("byte conv: %d", n);
			*(int8_t*)out = n;
			return out;
		} case Il2Cpp::TYPE_U1: 	{
			uint32_t n = 0;
			JS_ToUint32(ctx, &n, v);

			LOGI("ubyte conv: %d", n);
			*(uint8_t*)out = n;
			return out;
		} case Il2Cpp::TYPE_I2: 	{
			int32_t n = 0;
			JS_ToInt32(ctx, &n, v);

			LOGI("short conv: %d", n);
			*(int16_t*)out = n;
			return out;
		} case Il2Cpp::TYPE_U2: 	  	{
			uint32_t n = 0;
			JS_ToUint32(ctx, &n, v);

			LOGI("ushort conv: %d", n);
			*(uint16_t*)out = n;
			return out;
		} case Il2Cpp::TYPE_I4: 	{
			int32_t n = 0;
			JS_ToInt32(ctx, &n, v);

			LOGI("int32 conv: %d", n);
			*(int32_t*)out = n;
			return out;
		} case Il2Cpp::TYPE_U4: 	{
			uint32_t n = 0;
			JS_ToUint32(ctx, &n, v);

			LOGI("uint32 conv: %d", n);
			*(uint32_t*)out = n;
			return out;
		} case Il2Cpp::TYPE_I8: 	{
			int64_t n = 0;
			JS_ToInt64(ctx, &n, v);

			LOGI("int64 conv: %ld", n);
			*(int64_t*)out = n;
			return out;
		} case Il2Cpp::TYPE_U8:	{
			uint64_t n = 0;
			JS_ToBigUint64(ctx, &n, v);

			LOGI("uint64 conv: %lu", n);
			*(uint64_t*)out = n;
			return out;
		} case Il2Cpp::TYPE_R4:	{
			double n = 0;
			JS_ToFloat64(ctx, &n, v);

			LOGI("float conv: %f", n);
			*(float*)out = n;
			return out;
		} case Il2Cpp::TYPE_R8: 	{
			double n = 0;
			JS_ToFloat64(ctx, &n, v);

			LOGI("float conv: %f", n);
			*(double*)out = n;
			return out;
		} case Il2Cpp::TYPE_STRING: {
			const char* cstr = JS_ToCString(ctx, v);
			LOGI("str conv: %s", cstr);

			void* p = (void*)Il2Cpp::string_new(cstr);
			JS_FreeCString(ctx, cstr);
			return p;
		} default: {
			int64_t t;
			JSValue ptr = JS_GetPropertyStr(ctx, v, "ptr");
			JS_ToBigInt64(ctx, &t, ptr);
			JS_FreeValue(ctx, ptr);
			LOGI("ptr conv: %ld", t);
			return (void*)t;
		}
	}
}
static bool GetArrayInfo(JSContext* ctx, JSValueConst target, Il2Cpp::ArrayInfo& arr){
	JSValue pobj = JS_GetPropertyStr(ctx, target, "ptr");	
	JSValue cpobj = JS_GetPropertyStr(ctx, target, "cptr");	
	int64_t ptr = 0, cptr = 0;
	JS_ToBigInt64(ctx, &ptr, pobj); JS_ToBigInt64(ctx, &cptr, cpobj); 
	JS_FreeValue(ctx, pobj); JS_FreeValue(ctx, cpobj); 
	
	if(!(ptr && cptr)) return false;
	
	arr.array = (Il2Cpp::Array*)ptr;
	arr.klass = (Il2Cpp::Class*)cptr;
	arr.base = (uint8_t*)arr.array + Il2Cpp::array_object_header_size();
	arr.len = (int32_t)Il2Cpp::array_length(arr.array);

	arr.elem = Il2Cpp::class_get_element_class(arr.klass);
	uint32_t al = 0;
	arr.elem_size = Il2Cpp::class_is_valuetype(arr.elem) ? Il2Cpp::class_value_size(arr.elem, &al) : sizeof(void*);	
	
	LOGI(R"(
		constructed array of:\n
			array pointer: %p\n
			array base: %p\n
			array class: %s\n
			array length: %d\n
			
			elements class: %s\n
			elements size: %d\n

		)", arr.array,
			arr.base,
			arr.klass->name,
			arr.len,
			arr.elem->name,
			arr.elem_size
	);				
	return true;
}
// im pretty sure we cant pass Il2Cpp::Object* directly for some bullshittery bc how this fn is used
static JSValue ConstructNativeObject(JSContext* ctx, int64_t pval, int64_t cpval){
	if(cpval && Il2Cpp::class_get_rank((Il2Cpp::Class*)cpval) > 0)
		return ConstructNativeArray(ctx, pval, cpval);

	JSValue target = JS_NewObject(ctx);
	JS_SetPropertyStr(ctx, target, "ptr", JS_NewBigInt64(ctx, pval));
	JS_SetPropertyStr(ctx, target, "cptr", JS_NewBigInt64(ctx, cpval));

	JSValue handler = JS_NewObject(ctx);
	JS_SetPropertyStr(ctx, handler, "get", JS_NewCFunction(ctx, NativeObjectRead, "NativeObjectRead", 3));
	JS_SetPropertyStr(ctx, handler, "set", JS_NewCFunction(ctx, NativeObjectWrite, "NativeObjectWrite", 3));
	
	JSValue proxy = JS_NewProxy(ctx, target, handler);
	// JS_SetPropertyStr(ctx, proxy, "ptr", JS_NewBigInt64(ctx, pval));

	if(JS_IsException(proxy)) LOGI("coudnt set the pwoxy :c");

	JS_FreeValue(ctx, target);
	JS_FreeValue(ctx, handler);

	LOGI("object to %ld of class %ld constructed!\n", pval, cpval);

	return proxy;
}
static JSValue ConstructNativeClass(JSContext* ctx, Il2Cpp::Class* klass){
	JSValue target = JS_NewObject(ctx);
	JS_SetPropertyStr(ctx, target, "ns", JS_NewString(ctx, klass->namespaze));
	JS_SetPropertyStr(ctx, target, "cn", JS_NewString(ctx, klass->name));

	JS_SetPropertyStr(ctx, target, "ptr", JS_NewBigInt64(ctx, reinterpret_cast<int64_t>(klass)));
	JSValue handler = JS_NewObject(ctx);
	JS_SetPropertyStr(ctx, handler, "get", JS_NewCFunction(ctx, NativeClassRead, "NativeClassRead", 3));
	JS_SetPropertyStr(ctx, handler, "set", JS_NewCFunction(ctx, NativeClassWrite, "NativeClassWrite", 3));
	
	JSValue proxy = JS_NewProxy(ctx, target, handler);

	JS_FreeValue(ctx, target);
	JS_FreeValue(ctx, handler);

	LOGI("class constructed!\n");

	return proxy;
}
static JSValue ConstructNativeArray(JSContext* ctx, int64_t pval, int64_t cpval){
	JSValue target = JS_NewObject(ctx);
	JS_SetPropertyStr(ctx, target, "ptr", JS_NewBigInt64(ctx, pval));
	JS_SetPropertyStr(ctx, target, "cptr", JS_NewBigInt64(ctx, cpval));

	JSValue handler = JS_NewObject(ctx);
	JS_SetPropertyStr(ctx, handler, "get", JS_NewCFunction(ctx, NativeArrayRead, "NativeArrayRead", 3));
	JS_SetPropertyStr(ctx, handler, "set", JS_NewCFunction(ctx, NativeArrayWrite, "NativeArrayWrite", 3));
	
	JSValue proxy = JS_NewProxy(ctx, target, handler);
	// JS_SetPropertyStr(ctx, proxy, "ptr", JS_NewBigInt64(ctx, pval));

	if(JS_IsException(proxy)) LOGI("coudnt set the pwoxy :c");

	JS_FreeValue(ctx, target);
	JS_FreeValue(ctx, handler);

	LOGI("array to %ld of class %ld constructed!\n", pval, cpval);

	return proxy;
}
static JSValue NativeClassMakeGeneric(JSContext* ctx, JSValueConst this_val, int argc, JSValueConst* argv){
	LOGI("making generik owo");

	JSValue cobj = JS_GetPropertyStr(ctx, this_val, "ptr");
	int64_t cptr; JS_ToBigInt64(ctx, &cptr, cobj);
	Il2Cpp::Class* klass = reinterpret_cast<Il2Cpp::Class*>(cptr);
	Il2Cpp::Object* tobj = Il2Cpp::type_get_object(Il2Cpp::class_get_type(klass));

	Il2Cpp::Class* typeclass = Il2Cpp::get_class("System", "Type");
	Il2Cpp::Array* arr = Il2Cpp::array_new(typeclass, argc);
		
	void** elems = (void**)((uint8_t*)arr + Il2Cpp::array_object_header_size());
	for(int i = 0; i < argc; i++){
		int64_t cptr; JS_ToBigInt64(ctx, &cptr, JS_GetPropertyStr(ctx, argv[i], "ptr"));
		Il2Cpp::Class* klass = reinterpret_cast<Il2Cpp::Class*>(cptr);
		Il2Cpp::Object* t = Il2Cpp::type_get_object(Il2Cpp::class_get_type(klass));
		elems[i] = t;
	}

	const Il2Cpp::MethodInfo* makeGeneric = Il2Cpp::get_function(Il2Cpp::get_class("System", "RuntimeType"), "MakeGenericType");

	void* params[1] = { arr };
	Il2Cpp::Exception* exc = nullptr;	
	Il2Cpp::Object* generic = Il2Cpp::runtime_invoke(makeGeneric, tobj, params, &exc);
	
	// ???
	const void* type = *(const void**)((uint8_t*)generic + 0x10);
	Il2Cpp::Class* wrapped = Il2Cpp::class_from_type(reinterpret_cast<const Il2Cpp::Type*>(type));
	
	return ConstructNativeClass(ctx, wrapped);
};
static JSValue NativeClassNew(JSContext* ctx, JSValueConst this_val, int argc, JSValueConst* argv){
	LOGI("new!!!1!1");

	JSValue cobj = JS_GetPropertyStr(ctx, this_val, "ptr");
	int64_t cptr; JS_ToBigInt64(ctx, &cptr, cobj);
	Il2Cpp::Class* klass = reinterpret_cast<Il2Cpp::Class*>(cptr);

	LOGI("new %s::%s!", klass->namespaze, klass->name);

	Il2Cpp::Object* obj = Il2Cpp::object_new(klass);	
	
	if(obj == nullptr) LOGI("failed to ake new object of class %s (%ld) aaa TwT", klass->name, (int64_t)klass);

	JS_FreeValue(ctx, cobj);

	return ConstructNativeObject(ctx, reinterpret_cast<int64_t>((void*)obj), reinterpret_cast<int64_t>(klass));
}
JSValue unbox(JSContext* ctx, Il2Cpp::Object* r, const Il2Cpp::Type* type){
	if(!r) return JS_NULL;
	if(type->type == Il2Cpp::TYPE_STRING) return to_js(ctx, r, type);
	if(is_ref(type)) return ConstructNativeObject(ctx, (int64_t)r, (int64_t)Il2Cpp::object_get_class(r));
	return to_js(ctx, Il2Cpp::object_unbox(r), type);
}
static JSValue ndkcall(JSContext* ctx, JSValueConst this_val, int argc, JSValueConst* argv, int magic, JSValue* data){
	LOGI("-------------- ndkalled! --------------\n");

	int64_t fptr;
	JS_ToBigInt64(ctx, &fptr, data[0]);
	
	LOGI("fptr %ld", fptr);

	const Il2Cpp::MethodInfo* fn = (Il2Cpp::MethodInfo*)fptr;
	if(!fn) return JS_UNDEFINED; // handle!!

	LOGI("name: %s", fn->name);
	
	bool instanceFn = false;
	instanceFn = argc == fn->parameters_count + 1;

	if(instanceFn) LOGI("meow now setting arguments on instance function! >_<\n");
	else LOGI("meow now setting arguments on static function! >_<\n");

	std::vector<void*> parr(argc - instanceFn);
	std::vector<void*> argvals(argc - instanceFn);
	
	LOGI("argc: %d", argc);
	int tId = 0;
	// for(int i = instanceFn; i < argc; i++, tId++) parr[tId] = localize(ctx, argv[i], fn->parameters[tId]->type, &argvals[tId]);
	for(int i = instanceFn; i < argc; i++, tId++){
		const Il2Cpp::Type* type = fn->parameters[tId];
		int type_enum = type->type;
	
		if(type_enum == Il2Cpp::TYPE_VALUETYPE || type_enum == Il2Cpp::TYPE_GENERICINST){
			Il2Cpp::Class* type_class = Il2Cpp::class_from_type(type);
			if(Il2Cpp::class_is_enum(type_class)) type_enum = Il2Cpp::class_enum_basetype(type_class)->type;
		}
		parr[tId] = localize(ctx, argv[i], type_enum, &argvals[tId]);
	}

	void** fparr = parr.empty() ? nullptr : parr.data();

	Il2Cpp::Exception* exception = nullptr;

	void* self = nullptr;
	Il2Cpp::Object* r = nullptr;
	LOGI("calling native function %ld...\n", reinterpret_cast<int64_t>(fn->methodPointer));
	if(instanceFn){
		JSValue v = JS_GetPropertyStr(ctx, argv[0], "ptr");

		int64_t n = 0;
		JS_ToBigInt64(ctx, &n, v);

		LOGI("running instance function on %ld", n);	
		JS_FreeValue(ctx, v);
	
		self = reinterpret_cast<void*>(n);
		// if(Il2Cpp::class_is_valuetype(Il2Cpp::method_get_class(fn))) self = Il2Cpp::object_unbox((Il2Cpp::Object*)self);

		r = Il2Cpp::runtime_invoke(fn, self, fparr, &exception); // handle
	} else{
		if(strcmp(fn->name, ".ctor") == 0){
			LOGI("running ctor~~~~ OwO");
			self = Il2Cpp::object_new(Il2Cpp::method_get_class(fn));
			r = Il2Cpp::runtime_invoke(fn, self, fparr, &exception);
		} else
			r = Il2Cpp::runtime_invoke(fn, nullptr, fparr, &exception);
	}
	if(exception != nullptr){
		LOGI("ther been a fucki wucki in C# awh...\n");	

		char msg[256];
		Il2Cpp::format_exception(exception, msg, 256); 		
		LOGI("%s", msg);
		// handle
	}

	const Il2Cpp::Type* type = fn->return_type;
	LOGI("preparing return object...\n");
	if(r == nullptr){
		if(type->type == Il2Cpp::TYPE_VOID){
			if(self != nullptr) return ConstructNativeObject(ctx, (int64_t)self, (int64_t)Il2Cpp::method_get_class(fn));

			LOGI("void return\n");
			return JS_UNDEFINED;
		} else {
			LOGI("null return\n");
			return JS_NULL;
		}
		// handle
	} else {
		JSValue unboxed = unbox(ctx, r, type);
		return unboxed;
	}
}
struct HookFrame {
	uint64_t x[8];
	uint64_t d[8];
	uint64_t x8;	
	uint64_t* stack;
};
struct HookInfo {
	JSContext* ctx;
	Il2Cpp::MethodInfo* method;
	JSValue hfn;
};
std::unordered_map<Il2Cpp::MethodInfo*,JSValue> hooks;
extern "C" __attribute__((naked)) void* NativeFunctionHookBridge(){
	asm volatile(
		"sub sp, sp, #160		\n"
		"stp x29, x30, [sp]		\n"
		"mov x29, sp			\n"

		"stp x0, x1, [sp, #16]	\n"
		"stp x2, x3, [sp, #32]	\n"
		"stp x4, x5, [sp, #48]	\n"
		"stp x6, x7, [sp, #64]	\n"
		"stp d0, d1, [sp, #80]	\n"
		"stp d2, d3, [sp, #96]	\n"
		"stp d4, d5, [sp, #112]	\n"
		"stp d6, d7, [sp, #128]	\n"
		"str x8,	 [sp, #144]	\n"
		
		"add x9, sp, #160		\n"
		"str x9, [sp, #152]		\n"
		
		"mov x0, x16			\n"
		"add x1, sp, #16		\n"
		"bl NativeFunctionHookHandler		\n"
		"mov x16, x0			\n"
		
		"ldp x0, x1, [sp, #16]	\n"
		"ldp x2, x3, [sp, #32]	\n"
		"ldp x4, x5, [sp, #48]	\n"
		"ldp x6, x7, [sp, #64]	\n"
		"ldp d0, d1, [sp, #80]	\n"
		"ldp d2, d3, [sp, #96]	\n"
		"ldp d4, d5, [sp, #112]	\n"
		"ldp d6, d7, [sp, #128]	\n"
		"ldr x8,	 [sp, #144]	\n"

		"ldp x29, x30, [sp]		\n"
		"add sp, sp, #160		\n"
		
		"cbz x16, 1f			\n"
		"br x16					\n"
		"1: ret					\n"
		
	);
}
extern "C" uint64_t NativeFunctionHookHandler(void* p, HookFrame* f){
	LOGI("dispatcher");
	
	LOGI("regs x0=%lx x1=%lx x2=%lx x3=%lx x4=%lx x5=%lx", f->x[0], f->x[1], f->x[2], f->x[3], f->x[4], f->x[5]);	

	HookInfo* h = (HookInfo*)p;
	const Il2Cpp::MethodInfo* m = h->method;
	bool instance = Il2Cpp::method_is_instance(m);
	int argc = m->parameters_count;

	JSContext* ctx = h->ctx;

	JSRuntime* rt = JS_GetRuntime(ctx);
	JS_UpdateStackTop(rt);
	LOGI("js runtime updated >w<");


	LOGI("hook running %d %s(%d)", m->return_type->type, m->name, argc);

	int ngrn  = 0, nsrn = 0, nstack = 0;
	auto place = [&](bool isFloat) -> void* {
		if(isFloat && nsrn < 8) return &f->d[nsrn++];
		if(!isFloat && ngrn < 8) return &f->x[ngrn++];
		return &f->stack[nstack++];
	};

	JSValue jsargs[argc+1+instance];
	
	JSValue fnptr = JS_NewBigInt64(ctx, (int64_t)m);
	jsargs[0] = JS_NewCFunctionData(ctx, ndkcall, 0, 0, 1, &fnptr);	
	JS_FreeValue(ctx, fnptr);

	if(instance){
		jsargs[1] = ConstructNativeObject(ctx, *(int64_t*)place(false), (int64_t)Il2Cpp::method_get_class(m));
		LOGI("instance");
	}
	LOGI("%d params", argc);
	for(int i = 0; i < argc; i++){
		const Il2Cpp::Type* type = m->parameters[i];
		bool byref = Il2Cpp::type_is_byref(type);

		LOGI("p%d type=%d byref=%d ngrn=%d slot=%lx", i, type->type, (int)byref, ngrn, f->x[ngrn < 8 ? ngrn : 7]);

		void* val = place(!byref && (type->type == Il2Cpp::TYPE_R4 || type->type == Il2Cpp::TYPE_R8));	
		if(byref) val = *(void**)val;

		JSValue jsv;
		if(is_ref(type)){
			void* o = *(void**)val;
			jsv = o ? to_js(ctx, o, type) : JS_NULL;
		} else
			jsv = to_js(ctx, val, type);
		
		jsargs[i+1+instance] = jsv;	
	}

	bool retFloat = m->return_type->type == Il2Cpp::TYPE_R4 || m->return_type->type == Il2Cpp::TYPE_R8;
	void* retSlot = retFloat ? (void*)&f->d[0] : (void*)&f->x[0];

	LOGI("calling hook js function...");
	JSValue ret = JS_Call(ctx, h->hfn, JS_UNDEFINED, argc+1+instance, jsargs);

	if(JS_IsException(ret)){

	JSValue exception = JS_GetException(ctx);
	const char* errstr = JS_ToCString(ctx, exception);
	if(errstr){
		LOGI("hook js exception: %s", errstr);
		JS_FreeCString(ctx, errstr);
	}
	JS_FreeValue(ctx, exception);

	}
	

	const Il2Cpp::Type* return_type = m->return_type;
	int type_enum = return_type->type;
	if(type_enum != Il2Cpp::TYPE_VOID && !JS_IsUndefined(ret) && !JS_IsException(ret)){
		if(type_enum == Il2Cpp::TYPE_VALUETYPE || type_enum == Il2Cpp::TYPE_GENERICINST){
			Il2Cpp::Class* k = Il2Cpp::class_from_type(return_type);
			if(Il2Cpp::class_is_enum(k)) type_enum = Il2Cpp::class_enum_basetype(k)->type;
		}
		*(uint64_t*)retSlot = 0;
		void* r = localize(ctx, ret, type_enum, retSlot);
		if(r != retSlot) *(void**)retSlot = r;
	}
	
	for(int i = 0; i < argc + 1 + instance; i++) JS_FreeValue(ctx, jsargs[i]);
	JS_FreeValue(ctx, ret);
	
	return 0;

	// fallback?

	// if(handled) return 0;
	// return (uint64_t)m->methodPointer;
};
void hook(JSContext* ctx, const Il2Cpp::MethodInfo* fn, JSValue handler){
    Il2Cpp::MethodInfo* tgt = new Il2Cpp::MethodInfo;
	*tgt = *fn;
	HookInfo* h = new HookInfo{ ctx, tgt, handler };
    A64HookFunction((void*)(fn->methodPointer), Il2Cpp::la_thunkager((void**)h, (void*)&NativeFunctionHookBridge), (void**)&tgt->methodPointer);

	LOGI("tgt: %p", tgt);

}
static JSValue NativeFunctionHook(JSContext* ctx, JSValueConst this_val, int argc, JSValueConst* argv, int magic, JSValue* data){
	LOGI("hook!");
	
	int64_t fptr;
	JS_ToBigInt64(ctx, &fptr, data[0]);
	const Il2Cpp::MethodInfo* fn = (Il2Cpp::MethodInfo*)fptr;

	if(!fn) return JS_UNDEFINED; // handle!!
	
    // maybe pass MethodInfo* directly if needed
    // Il2Cpp::MethodInfo* tgt = new Il2Cpp::MethodInfo;
	// *tgt = *fn;
	// HookInfo* h = new HookInfo{ ctx, tgt, JS_DupValue(ctx, argv[0]) };
    // A64HookFunction((void*)(fn->methodPointer), Il2Cpp::la_thunkager((void**)h, (void*)&NativeFunctionHookBridge), (void**)&tgt->methodPointer);
    hook(ctx, fn, JS_DupValue(ctx, argv[0]));

	const char* strfn = JS_ToCString(ctx, argv[0]);
	LOGI("hook fn is %s", strfn);
	JS_FreeCString(ctx, strfn);

	return JS_UNDEFINED;
}
static JSValue NativeArrayCloneResized(JSContext* ctx, JSValueConst this_val, int argc, JSValueConst* argv){
	Il2Cpp::ArrayInfo a;
	if(argc < 1 || !GetArrayInfo(ctx, this_val, a)) return JS_UNDEFINED;
	if(!JS_IsNumber(argv[1])) return JS_UNDEFINED;

	int32_t n; JS_ToInt32(ctx, &n, argv[0]);
	Il2Cpp::Array* out = Il2Cpp::array_new_specific(a.klass, n);
	if(!out) return JS_UNDEFINED;
	
	size_t count = (size_t)(a.len < n ? a.len : n);
	memcpy((uint8_t*)out + Il2Cpp::array_object_header_size(), a.base, count * a.elem_size);
	
	return ConstructNativeArray(ctx, (int64_t)out, (int64_t)a.klass);
}
static JSValue NativeArrayRead(JSContext* ctx, JSValueConst this_val, int argc, JSValueConst* argv){
	const char* prop = JS_ToCString(ctx, argv[1]);
	if(!prop) return JS_UNDEFINED;
	
	Il2Cpp::ArrayInfo a;
	
	if(!(strcmp(prop, "ptr") && strcmp(prop, "cptr"))){
		JSValue p = JS_GetPropertyStr(ctx, argv[0], prop);
		JS_FreeCString(ctx, prop);
		return p;
	}
	if(!strcmp(prop, "cloneResized")){
		JS_FreeCString(ctx, prop);
		return JS_NewCFunction(ctx, NativeArrayCloneResized, "cloneResized", 1);
	}
	if(!GetArrayInfo(ctx, argv[0], a)){
		JS_FreeCString(ctx, prop);
		return JS_UNDEFINED;	
	}
	if(!strcmp(prop, "length")){
		JS_FreeCString(ctx, prop);
		return JS_NewInt32(ctx, a.len);
	}

	int32_t i;
	try {
		i = std::stoi(prop);
	} catch(...){
		JS_FreeCString(ctx, prop);
		return JS_UNDEFINED;
	}

		if(i >= a.len)
			return JS_UNDEFINED;
	
		void* addr = a.base + i * a.elem_size;
		const Il2Cpp::Type* t = Il2Cpp::class_get_type(a.elem);
		
		if(is_ref(t)){
			void* o = *(void**)addr;
			return o ? to_js(ctx, o, t) : JS_NULL;
		} else
			return to_js(ctx, addr, t);		
}
static JSValue NativeArrayWrite(JSContext* ctx, JSValueConst this_val, int argc, JSValueConst* argv){
	const char* prop = JS_ToCString(ctx, argv[1]);
	if(!prop) return JS_UNDEFINED;

	int32_t i;
	try {
		i = std::stoi(prop);
		JS_FreeCString(ctx, prop);
	} catch(...){
		JS_FreeCString(ctx, prop);
		return JS_UNDEFINED;
	}
		//argv[2] is value
		Il2Cpp::ArrayInfo a;
		GetArrayInfo(ctx, argv[0], a);
	
		if(i >= a.len) return JS_UNDEFINED;
	
		void* addr = a.base + i * a.elem_size;
		const Il2Cpp::Type* t = Il2Cpp::class_get_type(a.elem);
		
		if(Il2Cpp::class_is_valuetype(a.elem) && !Il2Cpp::class_is_enum(a.elem) && (t->type == Il2Cpp::TYPE_VALUETYPE || t->type == Il2Cpp::TYPE_GENERICINST)){
			JSValue sp = JS_GetPropertyStr(ctx, argv[2], "ptr");
			int64_t src = 0; JS_ToBigInt64(ctx, &src, sp); JS_FreeValue(ctx, sp);
	
			if(src) memcpy(addr, (void*)src, a.elem_size);
		} else {
			int te = t->type;
			if(Il2Cpp::class_is_enum(a.elem)) te = Il2Cpp::class_enum_basetype(a.elem)->type;
		
			void* r = localize(ctx, argv[2], te, addr);
			if(r != addr) *(void**)addr = r;	
		}

		LOGI("Writing to array[%d]!!!\n", i);
		return JS_TRUE;
}
static JSValue NativeClassRead(JSContext* ctx, JSValueConst this_val, int argc, JSValueConst* argv){
	const char* prop = JS_ToCString(ctx, argv[1]);

	if(strcmp(prop, "new") == 0) return JS_NewCFunction(ctx, NativeClassNew, "new", 0);
	if(strcmp(prop, "makeGeneric") == 0) return JS_NewCFunction(ctx, NativeClassMakeGeneric, "makeGeneric", 0);
	if(strcmp(prop, "ptr") == 0) return JS_GetPropertyStr(ctx, argv[0], "ptr");
	
	JSValue cobj = JS_GetPropertyStr(ctx, argv[0], "ptr");
	int64_t cptr; JS_ToBigInt64(ctx, &cptr, cobj);
	Il2Cpp::Class* klass = reinterpret_cast<Il2Cpp::Class*>(cptr);

	LOGI("%s::%s::%s\n", klass->namespaze, klass->name, prop);

	if(Il2Cpp::FieldInfo* field = Il2Cpp::class_get_field_from_name(klass, prop); field != nullptr){
		LOGI("field!");

		const Il2Cpp::Type* type = Il2Cpp::field_get_type(field);
		// 0x0040 ???
		if(field->type->attrs & 0x0040){
			void* field_ptr = Il2Cpp::class_field(klass, field);
			if(field_ptr != nullptr){
				return to_js(ctx, field_ptr, type);	
			}
		}
			
		Il2Cpp::Object* obj = Il2Cpp::field_get_value_object(field, nullptr);

		JS_FreeCString(ctx, prop);

		return unbox(ctx, obj, type);
	} 	LOGI("not field");
	if(const Il2Cpp::PropertyInfo* property = Il2Cpp::class_get_property_from_name(klass, prop); property != nullptr){
		LOGI("property");

		const Il2Cpp::MethodInfo* get = Il2Cpp::property_get_get_method(const_cast<Il2Cpp::PropertyInfo*>(property));
		Il2Cpp::Exception* ex = nullptr;
		Il2Cpp::Object* robj = Il2Cpp::runtime_invoke(get, nullptr, nullptr, &ex);

		JS_FreeCString(ctx, prop);

		return unbox(ctx, robj, get->return_type);
	}	LOGI("not property");


	JSValue data[1];
	int64_t ptr = reinterpret_cast<int64_t>(Il2Cpp::get_function(klass, prop));
	LOGI("ptr is %ld", ptr);
	data[0] = JS_DupValue(ctx, JS_NewBigInt64(ctx, ptr));

	JSValue func = JS_NewCFunctionData(ctx, ndkcall, 0, 0, 1, data);	
	JS_SetPropertyStr(ctx, func, "hook", JS_NewCFunctionData(ctx, NativeFunctionHook, 1, 0, 1, data));

	JS_FreeCString(ctx, prop);

	return func;
}
static JSValue NativeClassWrite(JSContext* ctx, JSValueConst this_val, int argc, JSValueConst* argv){
	const char* prop = JS_ToCString(ctx, argv[1]);
	const char* valuestr = JS_ToCString(ctx, argv[2]);
	
	LOGI("Writing %s to [%s]!!!\n", valuestr, prop);

	void* value;

	JSValue cobj = JS_GetPropertyStr(ctx, argv[0], "ptr");
	int64_t cptr; JS_ToBigInt64(ctx, &cptr, cobj);
	Il2Cpp::Class* klass = reinterpret_cast<Il2Cpp::Class*>(cptr);
	Il2Cpp::FieldInfo* field = klass ? Il2Cpp::class_get_field_from_name(klass, prop) : nullptr;
	if(field == nullptr){
		LOGI("field is nptr");
	}
	if(klass != nullptr){
		Il2Cpp::runtime_class_init(klass);
	}
	
	const Il2Cpp::Type* type = Il2Cpp::field_get_type(field);
	if(field->type->attrs & 0x0040){
		LOGI("literal constant");
	}

	if(JS_IsNumber(argv[2])){
		int32_t n = 0;
		JS_ToInt32(ctx, &n, argv[2]);
	
		*static_cast<int32_t*>(Il2Cpp::class_field(klass, field)) = n;
	} else if (JS_IsBigInt(argv[2])){
		int64_t n = 0;
		JS_ToBigInt64(ctx, &n, argv[2]);
		
		*static_cast<int64_t*>(Il2Cpp::class_field(klass, field)) = n;
	} else if (JS_IsString(argv[2])){
		const char* cstr = JS_ToCString(ctx, argv[2]);
		Il2Cpp::String* str = Il2Cpp::string_new(cstr);
		*static_cast<Il2Cpp::String**>(Il2Cpp::class_field(klass, field)) = str;

		JS_FreeCString(ctx, cstr);
	} else if (JS_IsBool(argv[2])){
		bool b = JS_ToBool(ctx, argv[2]);
		
		*static_cast<bool*>(Il2Cpp::class_field(klass, field)) = b;
	} else if (JS_IsNull(argv[2])){
		*static_cast<void**>(Il2Cpp::class_field(klass, field)) = nullptr;
	} else if (JS_IsUndefined(argv[2])){
		*static_cast<void**>(Il2Cpp::class_field(klass, field)) = nullptr;
	} else if (JS_IsObject(argv[2])){
		int64_t t;
		JSValue ptr = JS_GetPropertyStr(ctx, argv[2], "ptr");
		JS_ToBigInt64(ctx, &t, ptr);
		*static_cast<void**>(Il2Cpp::class_field(klass, field)) = reinterpret_cast<void*>(t);

		JS_FreeValue(ctx, ptr);

	} else if (JS_IsException(argv[2])){
		LOGI("NativeClassWrite had a fcuki wucki :o\n");
	}

	if(field != nullptr){
		LOGI("read: %d", *static_cast<int32_t*>(Il2Cpp::class_field(klass, field)));
	}

cleanup:	
	JS_FreeCString(ctx, valuestr);
	JS_FreeCString(ctx, prop);
	return JS_DupValue(ctx, argv[2]);
}
static JSValue NativeObjectCall(JSContext* ctx, JSValueConst this_val, int argc, JSValueConst* argv, int magic, JSValue* data){
	JSValueConst* args = new JSValueConst[argc+1];

	JSValue ts = JS_GetPropertyStr(ctx, this_val, "ptr");	
	const char* tsstr = JS_ToCString(ctx, ts);
	LOGI("-w- %s", tsstr);

	JS_FreeValue(ctx, ts);
	JS_FreeCString(ctx, tsstr);

	args[0] = this_val;
	for(int i = 0; i < argc; i++){
		args[i+1] = argv[i];
	}
	return ndkcall(ctx, this_val, argc + 1, args, magic, data);
}
static JSValue NativeObjectRead(JSContext* ctx, JSValueConst this_val, int argc, JSValueConst* argv){
	LOGI("NativeObjectReadd uwu");

	const char* prop = JS_ToCString(ctx, argv[1]);

	if(prop && strcmp(prop, "ptr") == 0){
		LOGI("passing ptr as is...");
		JS_FreeCString(ctx, prop);
		return JS_GetPropertyStr(ctx, argv[0], "ptr");
	}
	if(!prop){
		LOGI("passing obj directly...");
		return JS_DupValue(ctx, argv[0]);
	}

	JSValue pval = JS_GetPropertyStr(ctx, argv[0], "ptr");	
	JSValue cpval = JS_GetPropertyStr(ctx, argv[0], "cptr");

	int64_t pint = 0;
	JS_ToBigInt64(ctx, &pint, pval);

	int64_t cpint = 0;
	JS_ToBigInt64(ctx, &cpint, cpval);

	LOGI("read %s of %ld owo", prop, pint);
	
	Il2Cpp::Object* obj = reinterpret_cast<Il2Cpp::Object*>(pint);

	LOGI("object %p found!", obj);

	// Il2Cpp::Class* klass = Il2Cpp::object_get_class(obj);
	Il2Cpp::Class* klass = reinterpret_cast<Il2Cpp::Class*>(cpint);

	LOGI("class %s found!", Il2Cpp::class_get_name(klass));

	if(prop){

	if(Il2Cpp::FieldInfo* field = Il2Cpp::class_get_field_from_name(klass, prop); field != nullptr){
		LOGI("field");

		const Il2Cpp::Type* type = Il2Cpp::field_get_type(field);

		JS_FreeValue(ctx, pval);
		JS_FreeCString(ctx, prop);

		void* addr = instance_field(obj, klass, field);
		if(is_ref(type)){
			void* o = *(void**)addr;
			return o ? to_js(ctx, o, type) : JS_NULL;
		}

		return to_js(ctx, addr, type);
	} 	LOGI("not field");
	if(const Il2Cpp::PropertyInfo* property = Il2Cpp::class_get_property_from_name(klass, prop); property != nullptr){
		LOGI("property");
		const Il2Cpp::MethodInfo* get = Il2Cpp::property_get_get_method(const_cast<Il2Cpp::PropertyInfo*>(property));
		Il2Cpp::Exception* ex = nullptr;
		// void* self = Il2Cpp::class_is_valuetype(klass) ? Il2Cpp::object_unbox(obj) : (void*)obj;
		void* self = (void*)obj;

		Il2Cpp::Object* robj = Il2Cpp::runtime_invoke(get, self, nullptr, &ex);

		JS_FreeValue(ctx, pval);
		JS_FreeCString(ctx, prop);

		return unbox(ctx, robj, get->return_type);
	}	LOGI("not property");

	if(const Il2Cpp::MethodInfo* fn = Il2Cpp::get_function(klass, prop); fn != nullptr){
		JSValue data[1];
		data[0] = JS_NewBigInt64(ctx, (int64_t)fn);

		// TODO: pass object ptr in data
		JSValue func = JS_NewCFunctionData(ctx, NativeObjectCall, 0, 0, 1, data);	
		JS_SetPropertyStr(ctx, func, "hook", JS_NewCFunctionData(ctx, NativeFunctionHook, 1, 0, 1, data));

		JS_FreeValue(ctx, pval);
		JS_FreeCString(ctx, prop);

		return func;
	}

	}
	
	LOGI("passing wrapped obj!");

	JS_FreeCString(ctx, prop);
	JS_FreeValue(ctx, pval);

	LOGI("native obj read done!");

	return JS_DupValue(ctx, argv[0]);
}
static JSValue NativeObjectWrite(JSContext* ctx, JSValueConst this_val, int argc, JSValueConst* argv){
	LOGI("writing to object!!!!!");
	
	Il2Cpp::Object* self;
	Il2Cpp::Class* c;
	
	JSValue ptr = JS_GetPropertyStr(ctx, argv[0], "ptr");
	JSValue cptr = JS_GetPropertyStr(ctx, argv[0], "cptr");

	int64_t n;
	JS_ToBigInt64(ctx, &n, ptr); self = (Il2Cpp::Object*)n;

	int64_t nc;
	JS_ToBigInt64(ctx, &nc, cptr); c = (Il2Cpp::Class*)nc;

	const char* prop = JS_ToCString(ctx, argv[1]);
	JSValue value = argv[2];
	const char* valuestr = JS_ToCString(ctx, value);

	LOGI("writing %s to %s", valuestr, prop);

	Il2Cpp::FieldInfo* field = Il2Cpp::class_get_field_from_name(c, prop);
	if(field){

	void* addr = instance_field((void*)self, c, field);
	const Il2Cpp::Type* field_type = Il2Cpp::field_get_type(field);
	Il2Cpp::Class* field_class = (field_type->type == Il2Cpp::TYPE_VALUETYPE || field_type->type == Il2Cpp::TYPE_GENERICINST) ? Il2Cpp::class_from_type(field_type) : nullptr;

	if(field_class && Il2Cpp::class_is_valuetype(field_class) && !Il2Cpp::class_is_enum(field_class)){
		JSValue sp = JS_GetPropertyStr(ctx, value, "ptr");

		int64_t src = 0;
		JS_ToBigInt64(ctx, &src, sp); JS_FreeValue(ctx, sp);
		
		uint32_t al = 0;
		if(src) memcpy(addr, (void*)src, Il2Cpp::class_value_size(field_class, &al));
	} else {
		int type_enum = field_type->type;
		if(field_class && Il2Cpp::class_is_enum(field_class)) type_enum = Il2Cpp::class_enum_basetype(field_class)->type;
		void* localized = localize(ctx, value, type_enum, addr);
		if(localized != addr) *(void**)addr = localized; // deref?
	}
	
	}

	// JS_FreeValue(ctx, ptr);
	JS_FreeCString(ctx, valuestr);
	JS_FreeCString(ctx, prop);
	return JS_TRUE;
}
static JSValue NativeClassCtor(JSContext* ctx, JSValueConst this_val, int argc, JSValueConst* argv){
	JSValue proto = JS_GetPropertyStr(ctx, this_val, "prototype");
	JSValue target = JS_NewObjectProto(ctx, proto);
	JS_FreeValue(ctx, proto);
	if(JS_IsException(target)) return target;
	
	JS_SetPropertyStr(ctx, target, "ns", JS_DupValue(ctx, argv[0]));
	JS_SetPropertyStr(ctx, target, "cn", JS_DupValue(ctx, argv[1]));

	const char* nsstr = JS_ToCString(ctx, argv[0]);
	const char* cnstr = JS_ToCString(ctx, argv[1]);

	LOGI("new %s::%s!", nsstr, cnstr);

	Il2Cpp::Class* klass = Il2Cpp::get_class(nsstr, cnstr);
	JS_SetPropertyStr(ctx, target, "ptr", JS_NewBigInt64(ctx, reinterpret_cast<int64_t>(klass)));
	JSValue handler = JS_NewObject(ctx);
	JS_SetPropertyStr(ctx, handler, "get", JS_NewCFunction(ctx, NativeClassRead, "NativeClassRead", 3));
	JS_SetPropertyStr(ctx, handler, "set", JS_NewCFunction(ctx, NativeClassWrite, "NativeClassWrite", 3));
	
	JSValue proxy = JS_NewProxy(ctx, target, handler);

	JS_FreeValue(ctx, target);
	JS_FreeValue(ctx, handler);

	LOGI("class constructed!\n");

	return proxy;
}
static JSValue NativeObjectCtor(JSContext* ctx, JSValueConst this_val, int argc, JSValueConst* argv){
	JSValue proto = JS_GetPropertyStr(ctx, this_val, "prototype");
	JSValue target = JS_NewObjectProto(ctx, proto);
	JS_FreeValue(ctx, proto);
	if(JS_IsException(target)) return target;
	
	JSValue handler = JS_NewObject(ctx);
	JS_SetPropertyStr(ctx, handler, "get", JS_NewCFunction(ctx, NativeObjectRead, "NativeObjectRead", 3));

	JS_SetPropertyStr(ctx, handler, "set", JS_NewCFunction(ctx, NativeObjectWrite, "NativeObjectWrite", 3));
	
	JSValue proxy = JS_NewProxy(ctx, target, handler);

	JS_FreeValue(ctx, target);
	JS_FreeValue(ctx, handler);

	LOGI("object constructed!\n");

	return proxy;
}
static JSValue NativeObjectWrap(JSContext* ctx, JSValueConst this_val, int argc, JSValueConst* argv){
	Il2Cpp::Object* o = nullptr;	
	Il2Cpp::String* s = nullptr;	
	const char* tstr = JS_ToCString(ctx, argv[1]);
	std::string type = tstr ? tstr : "";
	if(tstr) JS_FreeCString(ctx, tstr);
	if(type == "bool"){
		bool b = JS_ToBool(ctx, argv[0]);
		Il2Cpp::Class* c = Il2Cpp::get_class("System", "Boolean");
		o = Il2Cpp::value_box(c, &b);
	} else if (type == "byte"){
		uint32_t u;
		JS_ToUint32(ctx, &u, argv[0]);
		uint8_t b = u;
		Il2Cpp::Class* c = Il2Cpp::get_class("System", "Byte");
		o = Il2Cpp::value_box(c, &b);	
	} else if (type == "sbyte"){
		int32_t u;
		JS_ToInt32(ctx, &u, argv[0]);
		int8_t b = u;
		Il2Cpp::Class* c = Il2Cpp::get_class("System", "SByte");
		o = Il2Cpp::value_box(c, &b);	
	} else if (type == "char"){
		const uint16_t* b = JS_ToCStringUTF16(ctx, argv[0]);
		Il2Cpp::Class* c = Il2Cpp::get_class("System", "Char");
		o = Il2Cpp::value_box(c, const_cast<uint16_t*>(b));	
		JS_FreeCStringUTF16(ctx, b);
	} else if (type == "double"){
		double b;
		JS_ToFloat64(ctx, &b, argv[0]);
		Il2Cpp::Class* c = Il2Cpp::get_class("System", "Double");
		o = Il2Cpp::value_box(c, &b);	
	} else if (type == "float"){
		double u;
		JS_ToFloat64(ctx, &u, argv[0]);
		float b = u;
		Il2Cpp::Class* c = Il2Cpp::get_class("System", "Single");
		o = Il2Cpp::value_box(c, &b);	
	} else if (type == "int"){
		int32_t b;
		JS_ToInt32(ctx, &b, argv[0]);
		Il2Cpp::Class* c = Il2Cpp::get_class("System", "Int32");
		o = Il2Cpp::value_box(c, &b);	
		LOGI("input: %d", b);
	} else if (type == "uint"){
		uint32_t b;
		JS_ToUint32(ctx, &b, argv[0]);
		Il2Cpp::Class* c = Il2Cpp::get_class("System", "UInt32");
		o = Il2Cpp::value_box(c, &b);	
	} else if (type == "long"){
		int64_t b;
		JS_ToInt64(ctx, &b, argv[0]);
		Il2Cpp::Class* c = Il2Cpp::get_class("System", "Int64");
		o = Il2Cpp::value_box(c, &b);	
	} else if (type == "ulong"){
		uint64_t b;
		JS_ToBigUint64(ctx, &b, argv[0]);
		Il2Cpp::Class* c = Il2Cpp::get_class("System", "UInt64");
		o = Il2Cpp::value_box(c, &b);	
	} else if (type == "short"){
		int32_t u;
		JS_ToInt32(ctx, &u, argv[0]);	
		int16_t b = u;
		Il2Cpp::Class* c = Il2Cpp::get_class("System", "Int16");
		o = Il2Cpp::value_box(c, &b);	
	} else if (type == "ushort"){
		uint32_t u;
		JS_ToUint32(ctx, &u, argv[0]);	
		uint16_t b = u;
		Il2Cpp::Class* c = Il2Cpp::get_class("System", "UInt16");
		o = Il2Cpp::value_box(c, &b);	
	} else if (type == "string"){
		const uint16_t* b = JS_ToCStringUTF16(ctx, argv[0]);
		const char* u8s = JS_ToCString(ctx, argv[0]);
		int32_t l = std::strlen(u8s);
		// will break for non ascii

		s = Il2Cpp::string_new_utf16(b, l);
		JS_FreeCString(ctx, u8s);
		JS_FreeCStringUTF16(ctx, b);
	} else {
		return JS_UNDEFINED;
	}
	// TODO implement remaining types !!!

	if(o)	LOGI("wrapped %s %ld !! ^^\n", type.c_str(), reinterpret_cast<int64_t>((void*)o));
	if(s)	LOGI("wrapped %s %ld !! ^^\n", type.c_str(), reinterpret_cast<int64_t>((void*)s));

	if(o)	return ConstructNativeObject(ctx, reinterpret_cast<int64_t>((void*)o), (int64_t)Il2Cpp::object_get_class(o));
	if(s)	return ConstructNativeObject(ctx, reinterpret_cast<int64_t>((void*)s), (int64_t)Il2Cpp::object_get_class((Il2Cpp::Object*)s));
}
static JSValue NativeObjectUnwrap(JSContext* ctx, JSValueConst this_val, int argc, JSValueConst* argv){
	LOGI("unwrap!");
	JSValue v = JS_GetPropertyStr(ctx, argv[0], "ptr");

	int64_t n;	
	JS_ToBigInt64(ctx, &n, v);
	Il2Cpp::Object* o = reinterpret_cast<Il2Cpp::Object*>(n);
	Il2Cpp::Class* c = Il2Cpp::object_get_class(o);

	const Il2Cpp::Type* t = Il2Cpp::class_get_type(c);
	JSValue unboxed = unbox(ctx, o, t);

	const char* cstr = JS_ToCString(ctx, unboxed);
	LOGI("unwrapped %s", cstr);

	JS_FreeCString(ctx, cstr);

	return unboxed;
}
void meta(JSContext* ctx, JSModuleDef* m){
	JSAtom fatom = JS_GetModuleName(ctx, m);
	const char* fstr = JS_AtomToCString(ctx, fatom);
	std::string dir = helper::parent(fstr);

	JSValue meta = JS_GetImportMeta(ctx, m);
	JS_SetPropertyStr(ctx, meta, "currentDirectory", JS_NewString(ctx, dir.c_str()));

	JS_FreeValue(ctx, meta);	
	JS_FreeCString(ctx, fstr);
	JS_FreeAtom(ctx, fatom);
}
void bind(JSContext* ctx, std::string mod_path){
	Il2Cpp::resolve();

	JSValue global = JS_GetGlobalObject(ctx);

	JSValue proto = JS_NewObject(ctx);
	JSValue ctor = JS_NewCFunction2(ctx, NativeClassCtor, "NativeClass", 2, JS_CFUNC_constructor, 0);
	JS_SetConstructor(ctx, ctor, proto);
	JS_SetPropertyStr(ctx, global, "NativeClass", ctor);
	JS_FreeValue(ctx, proto);

	proto = JS_NewObject(ctx);
	ctor = JS_NewCFunction2(ctx, NativeObjectCtor, "NativeObject", 0, JS_CFUNC_constructor, 0);
	JS_SetConstructor(ctx, ctor, proto);
	JS_SetPropertyStr(ctx, global, "NativeObject", ctor);
	JS_SetPropertyStr(ctx, ctor, "wrap", JS_NewCFunction(ctx, NativeObjectWrap, "wrap", 2));
	JS_SetPropertyStr(ctx, ctor, "unwrap", JS_NewCFunction(ctx, NativeObjectUnwrap, "unwrap", 1));

	JSValue tl = JS_NewObject(ctx);
	JS_SetPropertyStr(ctx, global, "tl", tl);
	JS_SetPropertyStr(ctx, tl, "log", JS_NewCFunction(ctx, log, "log", 1));

	api::ConstructAPI(ctx, mod_path, tl);
	
	JS_FreeValue(ctx, proto);
	JS_FreeValue(ctx, global);
}
