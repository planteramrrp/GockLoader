#include <cstdint>
#include <dlfcn.h>
#include "And64InlineHook.hpp"
#include <android/log.h>
#include <string>
#include <vector>
#include "hook.h"
#include <sys/mman.h>
#include <unistd.h>

#define LOG_TAG "dlopen() interface uwu nya"
#define LOGI(...) __android_log_print(ANDROID_LOG_INFO, LOG_TAG, __VA_ARGS__)

namespace Il2Cpp{

domain_get_t 					domain_get	 					= nullptr;
thread_attach_t 				thread_attach 					= nullptr;
thread_detach_t 				thread_detach 					= nullptr;
domain_get_assemblies_t 		domain_get_assemblies 			= nullptr;
class_from_name_t 				class_from_name 				= nullptr;
class_get_methods_t 			class_get_methods 				= nullptr;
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
class_get_name_t				class_get_name					= nullptr;
class_get_namespace_t			class_get_namespace				= nullptr;
object_get_virtual_method_t		object_get_virtual_method		= nullptr;
property_get_get_method_t		property_get_get_method			= nullptr;
class_get_property_from_name_t	class_get_property_from_name 	= nullptr;
class_is_valuetype_t			class_is_valuetype				= nullptr;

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
	class_get_methods 				= (class_get_methods_t)				dlsym(handle, "il2cpp_class_get_methods");				rStat("class_get_methods", class_get_methods);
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
	class_get_name					= (class_get_name_t)				dlsym(handle, "il2cpp_class_get_name");					rStat("class_get_name", class_get_name);
	class_get_namespace				= (class_get_namespace_t)			dlsym(handle, "il2cpp_class_get_namespace");			rStat("class_get_namespace", class_get_namespace);
	object_get_virtual_method		= (object_get_virtual_method_t)		dlsym(handle, "il2cpp_object_get_virtual_method");		rStat("object_get_virtual_method", object_get_virtual_method);
	property_get_get_method			= (property_get_get_method_t)		dlsym(handle, "il2cpp_property_get_get_method");		rStat("property_get_get_method", property_get_get_method);
	class_get_property_from_name	= (class_get_property_from_name_t)	dlsym(handle, "il2cpp_class_get_property_from_name");	rStat("class_get_property_from_name", class_get_property_from_name);
	class_is_valuetype				= (class_is_valuetype_t)			dlsym(handle, "il2cpp_class_is_valuetype");				rStat("class_is_valuetype", class_is_valuetype);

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
const MethodInfo* function(Class* c, const char* name){
	// TODO: scale for multiple arg counts
	const MethodInfo* fn = class_get_method_from_name(c, name, 0);
    if(fn != nullptr) LOGI(" - %s successfully resolved! >w<\n", name);
	else LOGI(" * %s failed to resolve awh :c\n", name);
	return fn;
}
const MethodInfo* function_signature(Class* c, std::vector<std::string> sig){
	void* iter = nullptr;
	const MethodInfo* method;
	while((method = class_get_methods(c, &iter)) != nullptr){
		if(method->name != sig[0]) continue;
		if(method->parameters_count != sig.size() - 1) continue;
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

	thunk[0] = 0x58000149;
	thunk[1] = 0x58000170;
	thunk[2] = 0xa9bf7bfd;
	thunk[3] = 0x910003fd;
	thunk[4] = 0xaa0903e0;
	thunk[5] = 0xd63f0200;
	thunk[6] = 0xa8c17bfd;
	thunk[7] = 0x58000070;
	thunk[8] = 0xf9400210;
	thunk[9] = 0xd61f0200;

	memcpy(&thunk[10], &target, sizeof(void*));
	memcpy(&thunk[12], &handler, sizeof(void*));
	
	if(mprotect(thunk, page_size, PROT_READ | PROT_EXEC) != 0){
		munmap(thunk, page_size);
		return nullptr;
	}

	__builtin___clear_cache((char*)thunk, (char*)thunk + 32);
	return (void*)thunk;
}
}
