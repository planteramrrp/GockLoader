#include <quickjs.h>
#include <android/log.h>

#include <string>
#include <vector>
#include <any>
#include <utility>
#include <unordered_map>

#include "hook.h"

#define LOG_TAG "GockLoader uwu nya"
#define LOGI(...) __android_log_print(ANDROID_LOG_INFO, LOG_TAG, __VA_ARGS__)

static JSValue NativeObjectRead(JSContext* ctx, JSValueConst this_val, int argc, JSValueConst* argv);

std::string alias(std::string signature){
	if(signature == "bool")		 return "System.Boolean";
	else if(signature == "byte")	 return "System.Byte";
	else if(signature == "sbyte")	 return "System.SByte";
	else if(signature == "char") 	 return "System.Char";
	else if(signature == "decimal")  return "System.Decimal";
	else if(signature == "double") 	 return "System.Double";
	else if(signature == "float") 	 return "System.Single";
	else if(signature == "int") 	 return "System.Int32";
	else if(signature == "uint") 	 return "System.UInt32";
	else if(signature == "nint") 	 return "System.IntPtr";
	else if(signature == "nuint") 	 return "System.UIntPtr";
	else if(signature == "long") 	 return "System.Int64";
	else if(signature == "ulong") 	 return "System.UInt64";
	else if(signature == "short") 	 return "System.Int16";
	else if(signature == "ushort") 	 return "System.UInt16";
	else if(signature == "object") 	 return "System.Object";
	else if(signature == "string") 	 return "System.String";
	else if(signature == "delegate") return "System.Delegate";
	else if(signature == "dynamic")  return "System.Object";
	else if(signature == "Type")	 return "System.Type";
	else return signature;
}
std::vector<std::string> get_signature(const char* signature){
	size_t i = 0;
	std::string str = signature;
	std::vector<std::string> sig = {};
	i = str.find_first_of(" \t\n", i);	
	if(i == std::string::npos){
		sig.push_back(signature);
		return sig;
	}
	i = str.find_first_not_of(" \t\n", i);	
	size_t next = str.find_first_of(" \t\n(", i);
	sig.emplace_back(str.substr(i, next - i));

	i = str.find_first_of("(", i);	
	if(i == std::string::npos) return sig;
	while(i != std::string::npos){
		i++;
		i = str.find_first_not_of(" \t\n,", i);
		size_t next = str.find_first_of(" \t\n,)", i);
		sig.emplace_back(alias(str.substr(i, next - i)));
		size_t aend = str.find_first_of(",", next);
		i = aend;
	};
	return sig;
}

static JSValue log(JSContext* ctx, JSValueConst this_val, int argc, JSValueConst* argv){
    const char* arg = JS_ToCString(ctx, argv[0]);
    LOGI("tl.log: %s\n", arg);

    JS_FreeCString(ctx, arg);
    return JS_UNDEFINED;
}
JSValue to_js(JSContext* ctx, void* obj, int typeenum){
	switch(typeenum){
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
			Il2Cpp::String* s = (Il2Cpp::String*)obj;
			return JS_NewStringUTF16(ctx, s->chars, s->length);
		} default:
			LOGI("obj return\n");
			return JS_UNDEFINED;
	}
}
static JSValue ConstructNativeObject(JSContext* ctx, int64_t pval){
	JSValue target = JS_NewObject(ctx);
	JS_SetPropertyStr(ctx, target, "ptr", JS_NewInt64(ctx, pval));

	JSValue handler = JS_NewObject(ctx);
	JS_SetPropertyStr(ctx, handler, "get", JS_NewCFunction(ctx, NativeObjectRead, "NativeObjectRead", 3));
	// JS_SetPropertyStr(ctx, handler, "set", JS_NewCFunction(ctx, NativeObjectWrite, "NativeObjectWrite", 3));
	
	JSValue proxy = JS_NewProxy(ctx, target, handler);
	// JS_SetPropertyStr(ctx, proxy, "ptr", JS_NewInt64(ctx, pval));

	if(JS_IsException(proxy)) LOGI("coudnt set the pwoxy :c");

	JS_FreeValue(ctx, target);
	JS_FreeValue(ctx, handler);

	LOGI("object to %ld constructed!\n", pval);

	return proxy;
}
static JSValue NativeClassNew(JSContext* ctx, JSValueConst this_val, int argc, JSValueConst* argv){
	LOGI("new!!!1!1");

	JSValue ns = JS_GetPropertyStr(ctx, this_val, "ns");
	JSValue cn = JS_GetPropertyStr(ctx, this_val, "cn");

	const char* nsstr = JS_ToCString(ctx, ns);
	const char* cnstr = JS_ToCString(ctx, cn);

	LOGI("new %s::%s!", nsstr, cnstr);

	Il2Cpp::Class* klass = Il2Cpp::get_class(nsstr, cnstr);
	Il2Cpp::Object* obj = Il2Cpp::object_new(klass);	
	
	if(obj == nullptr) LOGI("failed to ake new class aaa TwT");

	JS_FreeValue(ctx, ns);
	JS_FreeValue(ctx, cn);
	JS_FreeCString(ctx, nsstr);
	JS_FreeCString(ctx, cnstr);

	return ConstructNativeObject(ctx, reinterpret_cast<int64_t>((void*)obj));
}
JSValue unbox(JSContext* ctx, Il2Cpp::Object* r, int typeenum){
	JSValue ret;
	if(typeenum == Il2Cpp::TYPE_STRING) ret = to_js(ctx, r, typeenum);
	else ret = to_js(ctx, Il2Cpp::object_unbox(r), typeenum);
	
	if(JS_IsUndefined(ret)) return ConstructNativeObject(ctx, (int64_t)(void*)r);
	return ret;
}
static JSValue ndkcall(JSContext* ctx, JSValueConst this_val, int argc, JSValueConst* argv, int magic, JSValue* data){
	LOGI("-------------- ndkalled! --------------\n");

	// Il2Cpp::Thread* ndkcallthread = Il2Cpp::thread_attach(Il2Cpp::domain_get()); // !!

	const char* ns = JS_ToCString(ctx, data[0]);
	const char* cn = JS_ToCString(ctx, data[1]);
	const char* sigstr = JS_ToCString(ctx, data[2]);


	Il2Cpp::Class* c = Il2Cpp::get_class(ns, cn);
	if(!c) return JS_UNDEFINED;

	std::vector<std::string> signature = get_signature(sigstr);
	for(std::string type : signature){
		LOGI("OwO typed %s\n", type.c_str());
	}

	const Il2Cpp::MethodInfo* fn = Il2Cpp::function_signature(c, signature);
	if(!fn) return JS_UNDEFINED; // handle!!

	
	bool instanceFn = false;
	instanceFn = argc == signature.size();

	if(instanceFn) LOGI("meow now setting arguments on instance function! >_<\n");
	else LOGI("meow now setting arguments on static function! >_<\n");
	
	union MType {
		bool b;
		int8_t i8;
		uint8_t u8;
		int16_t i16;
		uint16_t u16;
		int32_t i32;
		uint32_t u32;
		int64_t i64;
		uint64_t u64;
		float f;
		double d;
		void* ptr;
	};

	std::vector<MType> argvals(argc - instanceFn);
	std::vector<void*> parr(argc - instanceFn);
	
	LOGI("argc: %d", argc);
	int tId = 0;
	// TODO: marshal by native type from signature
	for(int i = instanceFn; i < argc; i++, tId++){
		if(JS_IsNumber(argv[i])){
			int32_t n = 0;
			JS_ToInt32(ctx, &n, argv[i]);
			LOGI("int32 arg: %d", n);
			argvals[tId].i32 = n;
			parr[tId] = &argvals[tId].i32;

		} else if (JS_IsBigInt(argv[i])){
			int64_t n = 0;
			JS_ToBigInt64(ctx, &n, argv[i]);
			LOGI("int64 arg: %ld", n);
			argvals[tId].i64 = n;
			parr[tId] = &argvals[tId].i64;	

		} else if (JS_IsString(argv[i])){
			const char* cstr = JS_ToCString(ctx, argv[i]);
			LOGI("str arg: %s", cstr);

			Il2Cpp::String* str = Il2Cpp::string_new(cstr);
			parr[tId] = str;

			JS_FreeCString(ctx, cstr);

		} else if (JS_IsBool(argv[i])){
			argvals[tId].b = JS_ToBool(ctx, argv[i]);
			LOGI("bool arg: %d", argvals[tId].b);
			parr[tId] = &argvals[tId].b;

		} else if (JS_IsNull(argv[i])){
			parr[tId] = nullptr;
			LOGI("null arg");

		} else if (JS_IsUndefined(argv[i])){
			parr[tId] = nullptr;
			LOGI("undefined arg");

		} else if (JS_IsObject(argv[i])){
			int64_t t;
			JSValue ptr = JS_GetPropertyStr(ctx, argv[i], "ptr");
			JS_ToInt64(ctx, &t, ptr);
			LOGI("ptr arg: %ld", t);
			parr[tId] = reinterpret_cast<void*>(t);
			JS_FreeValue(ctx, ptr);

		} else if (JS_IsException(argv[i])){
			LOGI("oh shit\n");
		}
	}

	void** fparr = parr.empty() ? nullptr : parr.data();

	Il2Cpp::Exception* exception = nullptr;
	Il2Cpp::Object* r;
	LOGI("calling native function %ld...\n", reinterpret_cast<int64_t>(fn->methodPointer));
	if(instanceFn){
		JSValue v = JS_GetPropertyStr(ctx, argv[0], "ptr");

		int64_t n = 0;
		JS_ToInt64(ctx, &n, v);

		LOGI("running instance function on %ld", n);	
		JS_FreeValue(ctx, v);
	
		void* zhe = reinterpret_cast<void*>(n);
		if(Il2Cpp::class_is_valuetype(fn->klass)) zhe = Il2Cpp::object_unbox((Il2Cpp::Object*)zhe);

		r = Il2Cpp::runtime_invoke(fn, zhe, fparr, &exception); // handle
	} else	
		r = Il2Cpp::runtime_invoke(fn, nullptr, fparr, &exception);
	if(exception != nullptr){
		LOGI("ther been a fucki wucki in C# awh...\n");	
		// handle
	}

	int typeenum = fn->return_type->type;
	LOGI("preparing return object...\n");
	if(r == nullptr){
		if(typeenum == Il2Cpp::TYPE_VOID){
			LOGI("void return\n");
			return JS_UNDEFINED;
		} else {
			LOGI("null return\n");
			return JS_NULL;
		}
		// handle
	} else {
		JSValue unboxed = unbox(ctx, r, typeenum);

		// if(!JS_IsUndefined(unboxed)) return unboxed;
		// else {
		// 	LOGI("other return\n");

		// 	int64_t p = reinterpret_cast<int64_t>((void*)r);
		// 	LOGI("ptr: %ld", p);

		// 	return ConstructNativeObject(ctx, p);
		// }
		return unboxed;
	}
	// unreachale
	LOGI("-------------- ndkall fininished! --------------\n");
}
std::unordered_map<void*,JSValue> hooks;
extern "C" void NativeFunctionHookHandler(void* hooked){
	void* ptr = *reinterpret_cast<void**>(hooked);
	// TODO: make
	LOGI("successfully executed hook to %p", ptr);
	
	// JSValue fn = hooks[ptr];
	// JSValue args[2];
	// args[0] = JS_NewCFunction();;
	// args[1] = ;
	// JS_Call(hookctx, fn, JS_UNDEFINED, 
}
static JSValue NativeFunctionHook(JSContext* ctx, JSValueConst this_val, int argc, JSValueConst* argv, int magic, JSValue* data){
	LOGI("hook!");

	const char* ns = JS_ToCString(ctx, data[0]);
	const char* cn = JS_ToCString(ctx, data[1]);
	const char* sigstr = JS_ToCString(ctx, data[2]);
		
	LOGI("%s::%s::%s", ns, cn, sigstr);

	Il2Cpp::Class* c = Il2Cpp::get_class(ns, cn);
	if(c == nullptr) return JS_UNDEFINED;

	LOGI("found class");

	std::vector<std::string> signature = get_signature(sigstr);
	for(std::string type : signature){
		LOGI("=w= typed %s\n", type.c_str());
	}

	const Il2Cpp::MethodInfo* fn;

	if(signature.size() > 1){
		fn = Il2Cpp::function_signature(c, signature);
	} else {
		LOGI("no signature, falling back to Il2Cpp::function()");
		fn = Il2Cpp::function(c, sigstr);
	}
	if(!fn) return JS_UNDEFINED; // handle!!
	
    // maybe pass MethodInfo* directly if needed
    void** tgt = new void*;
    A64HookFunction(reinterpret_cast<void*>(fn->methodPointer), Il2Cpp::la_thunkager(tgt, (void*)&NativeFunctionHookHandler), tgt);

	hooks[*tgt] = argv[0];
	// hookctx = ctx; ???

	LOGI("tgt: %p", *tgt);

	return JS_UNDEFINED;
}
static JSValue NativeClassRead(JSContext* ctx, JSValueConst this_val, int argc, JSValueConst* argv){
	const char* prop = JS_ToCString(ctx, argv[1]);
	if(strcmp(prop, "new") == 0) return JS_NewCFunction(ctx, NativeClassNew, "new", 0);

	JSValue ns = JS_GetPropertyStr(ctx, argv[0], "ns");
	JSValue cn = JS_GetPropertyStr(ctx, argv[0], "cn");


	// IMPORTANT TODO: cleanup cruft and make everything work!!
	if(strcmp(prop, "ns") == 0) return ns;
	if(strcmp(prop, "cn") == 0) return cn;

	const char* nsstr = JS_ToCString(ctx, ns);
	const char* cnstr = JS_ToCString(ctx, cn);
	
	
	LOGI("Accessed [%s]!!!\n", prop);

	LOGI("%s::%s\n", nsstr, cnstr);
	
	Il2Cpp::Class* klass = Il2Cpp::get_class(nsstr, cnstr);
	if(Il2Cpp::FieldInfo* field = Il2Cpp::class_get_field_from_name(klass, prop); field != nullptr){
		LOGI("field!");

		const Il2Cpp::Type* type = Il2Cpp::field_get_type(field);
		if(field->type->attrs & 0x0040){
			void* field_ptr = Il2Cpp::class_field(klass, field);
			if(field_ptr != nullptr){
				return to_js(ctx, field_ptr, type->type);	
			}
		}
			
		Il2Cpp::Object* obj = Il2Cpp::field_get_value_object(field, nullptr);
		return unbox(ctx, obj, type->type);

		JS_FreeCString(ctx, prop);
		JS_FreeValue(ctx, ns);
		JS_FreeValue(ctx, cn);
		JS_FreeCString(ctx, nsstr);
		JS_FreeCString(ctx, cnstr);
	}

	JSValue data[3];
	data[0] = JS_DupValue(ctx, ns);
	data[1] = JS_DupValue(ctx, cn);
	data[2] = JS_DupValue(ctx, argv[1]);

	JSValue func = JS_NewCFunctionData(ctx, ndkcall, 0, 0, 3, data);	
	JS_SetPropertyStr(ctx, func, "hook", JS_NewCFunctionData(ctx, NativeFunctionHook, 1, 0, 3, data));

	JS_FreeCString(ctx, prop);
	JS_FreeValue(ctx, ns);
	JS_FreeValue(ctx, cn);
	JS_FreeCString(ctx, nsstr);
	JS_FreeCString(ctx, cnstr);

	return func;
}
static JSValue NativeClassWrite(JSContext* ctx, JSValueConst this_val, int argc, JSValueConst* argv){
	const char* prop = JS_ToCString(ctx, argv[1]);
	const char* valuestr = JS_ToCString(ctx, argv[2]);
	
	LOGI("Writing %s to [%s]!!!\n", valuestr, prop);

	JSValue ns = JS_GetPropertyStr(ctx, argv[0], "ns");
	JSValue cn = JS_GetPropertyStr(ctx, argv[0], "cn");

	const char* nsstr = JS_ToCString(ctx, ns);
	const char* cnstr = JS_ToCString(ctx, cn);

	void* value;

	Il2Cpp::Class* klass = Il2Cpp::get_class(nsstr, cnstr);
	Il2Cpp::FieldInfo* field = Il2Cpp::class_get_field_from_name(klass, prop);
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
		JS_ToInt64(ctx, &t, ptr);
		*static_cast<void**>(Il2Cpp::class_field(klass, field)) = reinterpret_cast<void*>(t);

		JS_FreeValue(ctx, ptr);

	} else if (JS_IsException(argv[2])){
		LOGI("oh shit\n");
	}

	if(field != nullptr){
		LOGI("read: %d", *static_cast<int32_t*>(Il2Cpp::class_field(klass, field)));
	}

cleanup:	
	JS_FreeCString(ctx, valuestr);
	JS_FreeCString(ctx, prop);
	JS_FreeValue(ctx, ns);
	JS_FreeValue(ctx, cn);
	JS_FreeCString(ctx, nsstr);
	JS_FreeCString(ctx, cnstr);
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

	JSValue pval = JS_GetPropertyStr(ctx, argv[0], "ptr");	
	const char* prop = JS_ToCString(ctx, argv[1]);

	if(prop && strcmp(prop, "ptr") == 0){
		JS_FreeCString(ctx, prop);
		return JS_GetPropertyStr(ctx, argv[0], "ptr");
	}

	int64_t pint = 0;
	JS_ToInt64(ctx, &pint, pval);

	LOGI("read %s of %ld owo", prop, pint);
	
	Il2Cpp::Object* obj = reinterpret_cast<Il2Cpp::Object*>(pint);

	LOGI("object %p found!", obj);

	Il2Cpp::Class* klass = Il2Cpp::object_get_class(obj);

	LOGI("class %s found!", Il2Cpp::class_get_name(klass));

	if(Il2Cpp::FieldInfo* field = Il2Cpp::class_get_field_from_name(klass, prop); field != nullptr){
		LOGI("field");
		void* value;

		const Il2Cpp::Type* type = Il2Cpp::field_get_type(field);
		Il2Cpp::field_get_value(obj, field, value);
		return to_js(ctx, value, type->type);
	} 	LOGI("not field");
	if(const Il2Cpp::PropertyInfo* property = Il2Cpp::class_get_property_from_name(klass, prop); property != nullptr){
		// TODO: apply to ClassRead too
		LOGI("property");
		const Il2Cpp::MethodInfo* get = Il2Cpp::property_get_get_method(const_cast<Il2Cpp::PropertyInfo*>(property));
		Il2Cpp::Exception* ex = nullptr;
		void* self = Il2Cpp::class_is_valuetype(klass) ? Il2Cpp::object_unbox(obj) : (void*)obj;
		Il2Cpp::Object* robj = Il2Cpp::runtime_invoke(get, self, nullptr, &ex);
		return unbox(ctx, robj, get->return_type->type);
	}	LOGI("not property");

	JSValue ns = JS_NewString(ctx, Il2Cpp::class_get_namespace(klass));
	JSValue cn = JS_NewString(ctx, Il2Cpp::class_get_name(klass));
	
	JSValue data[3];
	data[0] = JS_DupValue(ctx, ns);
	data[1] = JS_DupValue(ctx, cn);
	data[2] = JS_DupValue(ctx, argv[1]);

	// TODO: pass object ptr in data
	JSValue func = JS_NewCFunctionData(ctx, NativeObjectCall, 0, 0, 3, data);	

	JS_FreeCString(ctx, prop);
	JS_FreeValue(ctx, pval);
	JS_FreeValue(ctx, ns);
	JS_FreeValue(ctx, cn);

	LOGI("native obj read done!");

	return func;
}
static JSValue NativeObjectWrite(JSContext* ctx, JSValueConst this_val, int argc, JSValueConst* argv){
	LOGI("writing to object!!!!!");
	
	JSValue zhe = argv[0];
	JSValue prop = argv[1];
	JSValue value = argv[2];
	return JS_UNDEFINED;
}
static JSValue NativeClassCtor(JSContext* ctx, JSValueConst this_val, int argc, JSValueConst* argv){
	JSValue proto = JS_GetPropertyStr(ctx, this_val, "prototype");
	JSValue target = JS_NewObjectProto(ctx, proto);
	JS_FreeValue(ctx, proto);
	if(JS_IsException(target)) return target;
	
	JS_SetPropertyStr(ctx, target, "ns", JS_DupValue(ctx, argv[0]));
	JS_SetPropertyStr(ctx, target, "cn", JS_DupValue(ctx, argv[1]));

	JSValue handler = JS_NewObject(ctx);
	JS_SetPropertyStr(ctx, handler, "get", JS_NewCFunction(ctx, NativeClassRead, "NativeClassRead", 3));
		// TODO			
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
	JSValue global = JS_GetGlobalObject(ctx);
	JSValue noctor = JS_GetPropertyStr(ctx, global, "NativeObject");	
	JSValue instance = JS_CallConstructor(ctx, noctor, 0, nullptr);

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
	} 
	// TODO implement remaining types !!!

	if(o)	JS_SetPropertyStr(ctx, instance, "ptr", JS_NewInt64(ctx, reinterpret_cast<int64_t>((void*)o)));
	if(s)	JS_SetPropertyStr(ctx, instance, "ptr", JS_NewInt64(ctx, reinterpret_cast<int64_t>((void*)s)));

	LOGI("wrapped a %s !! ^^\n", type.c_str());
	
	JS_FreeValue(ctx, noctor);
	JS_FreeValue(ctx, global);
	return instance;
}
static JSValue NativeObjectUnwrap(JSContext* ctx, JSValueConst this_val, int argc, JSValueConst* argv){
	LOGI("unwrap!");
	JSValue v = JS_GetPropertyStr(ctx, argv[0], "ptr");

	int64_t n;	
	JS_ToInt64(ctx, &n, v);
	Il2Cpp::Object* o = reinterpret_cast<Il2Cpp::Object*>(n);
	Il2Cpp::Class* c = o->klass;

	const Il2Cpp::Type* t = Il2Cpp::class_get_type(c);
	JSValue unboxed = unbox(ctx, o, t->type);

	const char* cstr = JS_ToCString(ctx, unboxed);
	LOGI("unwrapped %s", cstr);

	JS_FreeCString(ctx, cstr);

	return unboxed;
}
void bind(JSContext* ctx){
	Il2Cpp::resolve();

	JSValue global = JS_GetGlobalObject(ctx);

	
	// NativeClass {
	// 		ns
	// 		cn
	// }
	JSValue proto = JS_NewObject(ctx);
	JSValue ctor = JS_NewCFunction2(ctx, NativeClassCtor, "NativeClass", 2, JS_CFUNC_constructor, 0);
	JS_SetConstructor(ctx, ctor, proto);
	JS_SetPropertyStr(ctx, global, "NativeClass", ctor);
	JS_FreeValue(ctx, proto);

	// NativeObject {
	// 		ptr	
	// }
	proto = JS_NewObject(ctx);
	ctor = JS_NewCFunction2(ctx, NativeObjectCtor, "NativeObject", 0, JS_CFUNC_constructor, 0);
	JS_SetConstructor(ctx, ctor, proto);
	JS_SetPropertyStr(ctx, global, "NativeObject", ctor);
	JS_SetPropertyStr(ctx, ctor, "wrap", JS_NewCFunction(ctx, NativeObjectWrap, "wrap", 2));
	JS_SetPropertyStr(ctx, ctor, "unwrap", JS_NewCFunction(ctx, NativeObjectUnwrap, "unwrap", 1));

	JSValue tl = JS_NewObject(ctx);
	JS_SetPropertyStr(ctx, global, "tl", tl);
	JS_SetPropertyStr(ctx, tl, "log", JS_NewCFunction(ctx, log, "log", 1));

	JS_FreeValue(ctx, proto);
	JS_FreeValue(ctx, global);
}
