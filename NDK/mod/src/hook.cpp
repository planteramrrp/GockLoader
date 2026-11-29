#include <cstdint>
#include <dlfcn.h>
#include "And64InlineHook.hpp"
#include <android/log.h>
#include <string>
#include <vector>
#include "hook.h"
#include <sys/mman.h>
#include <unistd.h>
#include "helper.h"

#define LOG_TAG "dlopen() interface uwu nya"
#define LOGI(...) __android_log_print(ANDROID_LOG_INFO, LOG_TAG, __VA_ARGS__)

namespace Il2Cpp{

domain_get_t 					domain_get	 					= nullptr;
thread_attach_t 				thread_attach 					= nullptr;
thread_detach_t 				thread_detach 					= nullptr;
domain_get_assemblies_t 		domain_get_assemblies 			= nullptr;
class_from_name_t 				class_from_name 				= nullptr;
class_from_type_t 				class_from_type 				= nullptr;
class_get_methods_t 			class_get_methods 				= nullptr;
class_get_rank_t 				class_get_rank 					= nullptr;
class_get_method_from_name_t	class_get_method_from_name 		= nullptr;
runtime_invoke_t 				runtime_invoke 					= nullptr;
resolve_icall_t 				resolve_icall 					= nullptr;
object_new_t 					object_new 						= nullptr;
field_get_value_t 				field_get_value 				= nullptr;
field_set_value_t 				field_set_value 				= nullptr;
array_new_t 					array_new 						= nullptr;
value_box_t 					value_box 						= nullptr;
gc_disable_t 					gc_disable 						= nullptr;
gc_enable_t 					gc_enable 						= nullptr;
assembly_get_image_t			assembly_get_image				= nullptr;
type_get_name_t					type_get_name					= nullptr;
type_get_object_t				type_get_object					= nullptr;
class_get_type_t				class_get_type					= nullptr;
string_new_t					string_new						= nullptr;
string_new_utf16_t				string_new_utf16				= nullptr;
object_unbox_t					object_unbox					= nullptr;
class_get_field_from_name_t		class_get_field_from_name		= nullptr;
field_get_value_object_t		field_get_value_object			= nullptr;
field_get_type_t				field_get_type					= nullptr;
field_static_set_value_t		field_static_set_value			= nullptr;
runtime_class_init_t 			runtime_class_init				= nullptr;
class_get_static_field_data_t 	class_get_static_field_data 	= nullptr;
field_get_offset_t 				field_get_offset				= nullptr;
object_get_class_t				object_get_class				= nullptr;
method_get_class_t				method_get_class				= nullptr;
class_get_name_t				class_get_name					= nullptr;
class_get_namespace_t			class_get_namespace				= nullptr;
object_get_virtual_method_t		object_get_virtual_method		= nullptr;
property_get_get_method_t		property_get_get_method			= nullptr;
class_get_property_from_name_t	class_get_property_from_name 	= nullptr;
class_is_valuetype_t			class_is_valuetype				= nullptr;
method_is_instance_t			method_is_instance				= nullptr;
class_is_enum_t					class_is_enum					= nullptr;
class_enum_basetype_t			class_enum_basetype				= nullptr;
format_exception_t				format_exception				= nullptr;
type_is_byref_t					type_is_byref					= nullptr;
class_value_size_t				class_value_size				= nullptr;
array_object_header_size_t		array_object_header_size		= nullptr;
array_length_t					array_length					= nullptr;
class_get_element_class_t		class_get_element_class			= nullptr;
array_new_specific_t			array_new_specific				= nullptr;

bool out = true;

void rStat(const char* name, bool s){
	if(s) 	
		LOGI(" - %s successfully resolved! >w<\n", name);
	else{
		LOGI(" * %s failed to resolve awh :c\n", name);
		out = false;
	}
}
bool resolve(){
	void* handle = dlopen("libil2cpp.so", RTLD_LAZY);
	if(!handle){
		LOGI("i tried to open libil2cpp.so but something kaboomed... :%s\n", dlerror());
		return false;
	}	
	
	domain_get 						= (domain_get_t)					dlsym(handle, "il2cpp_domain_get");						rStat("domain_get", domain_get);
	thread_attach 					= (thread_attach_t)					dlsym(handle, "il2cpp_thread_attach");					rStat("thread_attach", thread_attach);
	thread_detach 					= (thread_detach_t)					dlsym(handle, "il2cpp_thread_detach");					rStat("thread_detach", thread_detach);
	domain_get_assemblies 			= (domain_get_assemblies_t)			dlsym(handle, "il2cpp_domain_get_assemblies");			rStat("domain_get_assemblies", domain_get_assemblies);
	class_from_name 				= (class_from_name_t)				dlsym(handle, "il2cpp_class_from_name");				rStat("class_from_name", class_from_name);
	class_from_type 				= (class_from_type_t)				dlsym(handle, "il2cpp_class_from_type");				rStat("class_from_type", class_from_type);
	class_get_methods 				= (class_get_methods_t)				dlsym(handle, "il2cpp_class_get_methods");				rStat("class_get_methods", class_get_methods);
	class_get_rank 					= (class_get_rank_t)				dlsym(handle, "il2cpp_class_get_rank");					rStat("class_get_rank", class_get_rank);
	class_get_method_from_name 		= (class_get_method_from_name_t)	dlsym(handle, "il2cpp_class_get_method_from_name");		rStat("class_get_method_from_name", class_get_method_from_name);
	runtime_invoke 					= (runtime_invoke_t)				dlsym(handle, "il2cpp_runtime_invoke");					rStat("runtime_invoke", runtime_invoke);
	resolve_icall 					= (resolve_icall_t)					dlsym(handle, "il2cpp_resolve_icall");					rStat("resolve_icall", resolve_icall);
	object_new 						= (object_new_t)					dlsym(handle, "il2cpp_object_new");						rStat("object_new", object_new);
	field_get_value 				= (field_get_value_t)				dlsym(handle, "il2cpp_field_get_value");				rStat("field_get_value", field_get_value);
	field_set_value 				= (field_set_value_t)				dlsym(handle, "il2cpp_field_set_value");				rStat("field_set_value", field_set_value);
	array_new 						= (array_new_t)						dlsym(handle, "il2cpp_array_new");						rStat("array_new", array_new);
	value_box 						= (value_box_t)						dlsym(handle, "il2cpp_value_box");						rStat("value_box", value_box);
	gc_disable 						= (gc_disable_t)					dlsym(handle, "il2cpp_gc_disable");						rStat("gc_disable", gc_disable);
	gc_enable 						= (gc_enable_t)						dlsym(handle, "il2cpp_gc_enable");						rStat("gc_enable", gc_enable);
	assembly_get_image				= (assembly_get_image_t)			dlsym(handle, "il2cpp_assembly_get_image");				rStat("assembly_get_image", assembly_get_image);
	type_get_name					= (type_get_name_t)					dlsym(handle, "il2cpp_type_get_name");					rStat("type_get_name", assembly_get_image);
	type_get_object					= (type_get_object_t)				dlsym(handle, "il2cpp_type_get_object");				rStat("type_get_object", assembly_get_image);
	string_new						= (string_new_t)					dlsym(handle, "il2cpp_string_new");						rStat("string_new", string_new);
	string_new_utf16				= (string_new_utf16_t)				dlsym(handle, "il2cpp_string_new_utf16");				rStat("string_new_utf16", string_new_utf16);
	object_unbox					= (object_unbox_t)					dlsym(handle, "il2cpp_object_unbox");					rStat("object_unbox",	object_unbox);
	class_get_type					= (class_get_type_t)				dlsym(handle, "il2cpp_class_get_type");					rStat("class_get_type",	 class_get_type);
	class_get_field_from_name		= (class_get_field_from_name_t)		dlsym(handle, "il2cpp_class_get_field_from_name");		rStat("class_get_field_from_name", class_get_field_from_name);
	field_get_value_object			= (field_get_value_object_t)		dlsym(handle, "il2cpp_field_get_value_object");			rStat("field_get_value_object", field_get_value_object); 
	field_get_type					= (field_get_type_t)				dlsym(handle, "il2cpp_field_get_type");					rStat("field_get_type", field_get_type);
	field_static_set_value			= (field_static_set_value_t)		dlsym(handle, "il2cpp_field_static_set_value");			rStat("field_static_set_value", field_static_set_value);
	runtime_class_init				= (runtime_class_init_t)			dlsym(handle, "il2cpp_runtime_class_init");				rStat("runtime_class_init", runtime_class_init);
	class_get_static_field_data 	= (class_get_static_field_data_t)	dlsym(handle, "il2cpp_class_get_static_field_data");	rStat("class_get_static_field_data", class_get_static_field_data);
	field_get_offset				= (field_get_offset_t)				dlsym(handle, "il2cpp_field_get_offset");				rStat("field_get_offset", field_get_offset);
	object_get_class				= (object_get_class_t)				dlsym(handle, "il2cpp_object_get_class");				rStat("object_get_class", object_get_class);
	method_get_class				= (method_get_class_t)				dlsym(handle, "il2cpp_method_get_class");				rStat("method_get_class", method_get_class);
	class_get_name					= (class_get_name_t)				dlsym(handle, "il2cpp_class_get_name");					rStat("class_get_name", class_get_name);
	class_get_namespace				= (class_get_namespace_t)			dlsym(handle, "il2cpp_class_get_namespace");			rStat("class_get_namespace", class_get_namespace);
	object_get_virtual_method		= (object_get_virtual_method_t)		dlsym(handle, "il2cpp_object_get_virtual_method");		rStat("object_get_virtual_method", object_get_virtual_method);
	property_get_get_method			= (property_get_get_method_t)		dlsym(handle, "il2cpp_property_get_get_method");		rStat("property_get_get_method", property_get_get_method);
	class_get_property_from_name	= (class_get_property_from_name_t)	dlsym(handle, "il2cpp_class_get_property_from_name");	rStat("class_get_property_from_name", class_get_property_from_name);
	class_is_valuetype				= (class_is_valuetype_t)			dlsym(handle, "il2cpp_class_is_valuetype");				rStat("class_is_valuetype", class_is_valuetype);
	method_is_instance				= (method_is_instance_t)			dlsym(handle, "il2cpp_method_is_instance");				rStat("method_is_instance", method_is_instance);
	class_is_enum					= (class_is_enum_t)					dlsym(handle, "il2cpp_class_is_enum");					rStat("class_is_enum", class_is_enum);
	class_enum_basetype				= (class_enum_basetype_t)			dlsym(handle, "il2cpp_class_enum_basetype");			rStat("class_enum_basetype", class_enum_basetype);
	format_exception				= (format_exception_t)				dlsym(handle, "il2cpp_format_exception");				rStat("format_exception", format_exception);
	type_is_byref					= (type_is_byref_t)					dlsym(handle, "il2cpp_type_is_byref");					rStat("type_is_byref", type_is_byref);
	class_value_size				= (class_value_size_t)				dlsym(handle, "il2cpp_class_value_size");				rStat("class_value_size", class_value_size);
	array_object_header_size		= (array_object_header_size_t)		dlsym(handle, "il2cpp_array_object_header_size");		rStat("array_object_header_size", array_object_header_size);
	array_length					= (array_length_t)					dlsym(handle, "il2cpp_array_length");					rStat("array_length", array_length);
	class_get_element_class			= (class_get_element_class_t)		dlsym(handle, "il2cpp_class_get_element_class");		rStat("class_get_element_class", class_get_element_class);
	array_new_specific				= (array_new_specific_t)			dlsym(handle, "il2cpp_array_new_specific");				rStat("array_new_specific", array_new_specific);

	if(out)
		LOGI("\n-- All functions successfully loaded nyaaaa --\n\n");
	else
		LOGI("\n ** Failed to resolve all functions ^._.^ **\n\n");

	return out;
}
Class* get_class(const char* ns, const char* cn){
	Domain* domain = domain_get();
	Thread* thread = thread_attach(domain);
	
	size_t size = 0;
	const Assembly** assemblies = domain_get_assemblies(domain, &size);
	
	for(size_t i = 0; i < size; ++i){
		const Image* image = assembly_get_image(assemblies[i]);
		Class* klass = class_from_name(image, ns, cn);	
	
		if(klass != nullptr){
			return klass;
		}
	}
	return nullptr;
}
void* class_field(Class* klass, FieldInfo* field){
	void* static_fields_addr = class_get_static_field_data(klass);
	if(static_fields_addr != nullptr){
	    int32_t offset = field_get_offset(field);
	    void* target = reinterpret_cast<void*>(reinterpret_cast<uintptr_t>(static_fields_addr) + offset);
		return target;
	}
	return nullptr;
}
void* instance_field(void* ptr, Class* k, FieldInfo* f){
	uintptr_t base = reinterpret_cast<uintptr_t>(ptr);
	if(Il2Cpp::class_is_valuetype(k)) base -= 16;
	return reinterpret_cast<void*>(base + Il2Cpp::field_get_offset(f));
}
const MethodInfo* function(Class* c, const char* name){
	void* iter = nullptr;
	const MethodInfo* method;
	while((method = class_get_methods(c, &iter)) != nullptr){
		if(strcmp(method->name, name)) continue;
    	LOGI(" - %s successfully resolved! >w<\n", name);
		return method;
	}
	LOGI(" * %s failed to resolve awh :c\n", name);
	return nullptr;	

	// // TODO: scale for multiple arg counts
	// const MethodInfo* fn = class_get_method_from_name(c, name, 0);
    // if(fn != nullptr) LOGI(" - %s successfully resolved! >w<\n", name);
	// else LOGI(" * %s failed to resolve awh :c\n", name);
	// return fn;
}
const MethodInfo* function_signature(Class* c, std::vector<std::string> sig){
	void* iter = nullptr;
	const MethodInfo* method;

	int len = sig[1] == "" ? 0 : sig.size() - 1;
	LOGI("len is %d", len);
	while((method = class_get_methods(c, &iter)) != nullptr){
		if(method->name != sig[0]) continue;
		if(method->parameters_count != len) continue;
		for(size_t i = 0; i < method->parameters_count; ++i){
			const Type* type = method->parameters[i];
			const char* tname = type_get_name(type);
	
			if(tname != sig[i+1]) goto skip;
		}
    	LOGI(" - %s successfully resolved! >w<\n", sig[0].c_str());
		return method;		
	
		skip: ;
	}
	LOGI(" * %s failed to resolve awh :c\n", sig[0].c_str());
	return nullptr;	
}
const MethodInfo* get_function(Class* c, const char* sigstr){
    // Class* c = get_class(ns, cn);
    if(!c) return nullptr;

    LOGI("getting %s ;3", sigstr);

    std::vector<std::string> signature = get_signature(sigstr);
    for(std::string type : signature){
        LOGI("OwO typed %s\n", type.c_str());
    }

    if(signature.size() > 1) return function_signature(c, signature);
    return function(c, sigstr);
}
std::string alias(std::string signature){
    if(signature == "bool")      return "System.Boolean";
    else if(signature == "byte")     return "System.Byte";
    else if(signature == "sbyte")    return "System.SByte";
    else if(signature == "char")     return "System.Char";
    else if(signature == "decimal")  return "System.Decimal";
    else if(signature == "double")   return "System.Double";
    else if(signature == "float")    return "System.Single";
    else if(signature == "int")      return "System.Int32";
    else if(signature == "uint")     return "System.UInt32";
    else if(signature == "nint")     return "System.IntPtr";
    else if(signature == "nuint")    return "System.UIntPtr";
    else if(signature == "long")     return "System.Int64";
    else if(signature == "ulong")    return "System.UInt64";
    else if(signature == "short")    return "System.Int16";
    else if(signature == "ushort")   return "System.UInt16";
    else if(signature == "object")   return "System.Object";
    else if(signature == "string")   return "System.String";
    else if(signature == "delegate") return "System.Delegate";
    else if(signature == "dynamic")  return "System.Object";
    else if(signature == "Type")     return "System.Type";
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
void* la_thunkager(void** target, void* handler){
	long page_size = sysconf(_SC_PAGESIZE);
	
	uint32_t* thunk = (uint32_t*)mmap(
		nullptr,
		page_size,
		PROT_READ | PROT_WRITE,
		MAP_ANONYMOUS | MAP_PRIVATE,
		-1,	// ???
		0
	);	

	if(thunk == MAP_FAILED) return nullptr;

	//	0000000000000000 <proxy>:
	//	   0:   58000090        ldr     x16, 10 <target>
	//	   4:   580000b1        ldr     x17, 18 <handler>
	//	   8:   d61f0220        br     x17
	//	   c:   d503201f        nop
	//	
	//	0000000000000010 <target>:
	//	        ...
	//	
	//	0000000000000018 <handler>:
	//	        ...

	thunk[0] = 0x58000090;
	thunk[1] = 0x580000b1;
	thunk[2] = 0xd61f0220;
	thunk[3] = 0xd503201f;

	memcpy(&thunk[4], &target, sizeof(void*));
	memcpy(&thunk[6], &handler, sizeof(void*));
	
	if(mprotect(thunk, page_size, PROT_READ | PROT_EXEC) != 0){
		munmap(thunk, page_size);
		return nullptr;
	}

	__builtin___clear_cache((char*)thunk, (char*)thunk + 32);
	return (void*)thunk;
}
}
