#pragma once

#include <cstdint>
#include <dlfcn.h>
#include "And64InlineHook.hpp"
#include <android/log.h>

#include <string>
#include <vector>

#define ALIGN_TYPE(val) __attribute__((aligned(val)))

namespace Il2Cpp{
	enum TypeEnum : int{
	    TYPE_END        = 0x00, 
	    TYPE_VOID       = 0x01,
	    TYPE_BOOLEAN    = 0x02,
	    TYPE_CHAR       = 0x03,
	    TYPE_I1         = 0x04,
	    TYPE_U1         = 0x05,
	    TYPE_I2         = 0x06,
	    TYPE_U2         = 0x07,
	    TYPE_I4         = 0x08,
	    TYPE_U4         = 0x09,
	    TYPE_I8         = 0x0a,
	    TYPE_U8         = 0x0b,
	    TYPE_R4         = 0x0c,
	    TYPE_R8         = 0x0d,
	    TYPE_STRING     = 0x0e,
	    TYPE_PTR        = 0x0f, 
	    TYPE_BYREF      = 0x10, 
	    TYPE_VALUETYPE  = 0x11, 
	    TYPE_CLASS      = 0x12, 
	    TYPE_VAR        = 0x13, 
	    TYPE_ARRAY      = 0x14, 
	    TYPE_GENERICINST = 0x15,
	    TYPE_TYPEDBYREF = 0x16,
	    TYPE_I          = 0x18,
	    TYPE_U          = 0x19,
	    TYPE_FNPTR      = 0x1b, 
	    TYPE_OBJECT     = 0x1c,
	    TYPE_SZARRAY    = 0x1d, 
	    TYPE_MVAR       = 0x1e, 
	    TYPE_CMOD_REQD  = 0x1f, 
	    TYPE_CMOD_OPT   = 0x20, 
	    TYPE_INTERNAL   = 0x21, 
	
	    TYPE_MODIFIER   = 0x40, 
	    TYPE_SENTINEL   = 0x41, 
	    TYPE_PINNED     = 0x45, 
	
	    TYPE_ENUM       = 0x55, 
	    TYPE_IL2CPP_TYPE_INDEX       = 0xff
	};
	typedef const struct ___Il2CppMetadataMethodHandle* MetadataMethodDefinitionHandle;
	typedef const struct ___Il2CppMetadataGenericContainerHandle* MetadataGenericContainerHandle;
	typedef const struct ___Il2CppMetadataTypeHandle* MetadataTypeHandle;
	typedef void (*MethodPointer)();
	struct FieldInfo;
	struct PropertyInfo;
	struct EventInfo;
	struct RuntimeInterfaceOffsetPair;
	struct RGCTXData;
	struct GenericMethod;
	struct GenericClass;
	struct MethodInfo;
	struct Image;
	struct InteropData;
	struct Type {
		void* dummy;
		unsigned int attrs    	: 16; 
	    TypeEnum type   		: 7;
	    unsigned int num_mods 	: 4;  
	    unsigned int byref    	: 1;
	    unsigned int pinned   	: 1;  
		unsigned int valuetype 	: 1;
	};
	struct VirtualInvokeData
	{
	    MethodPointer methodPtr;
	    const MethodInfo* method;
	};
	struct Class
	{
	    // The following fields are always valid for a Class structure
	    const Image* image;
	    void* gc_desc;
	    const char* name;
	    const char* namespaze;
	    Type byval_arg;
	    Type this_arg;
	    Class* element_class;
	    Class* castClass;
	    Class* declaringType;
	    Class* parent;
	    GenericClass *generic_class;
	    MetadataTypeHandle typeMetadataHandle; // non-NULL for Class's constructed from type defintions
	    const InteropData* interopData;
	    Class* klass; // hack to pretend we are a MonoVTable. Points to ourself
	    // End always valid fields
	
	    // The following fields need initialized before access. This can be done per field or as an aggregate via a call to Class::Init
	    FieldInfo* fields; // Initialized in SetupFields
	    const EventInfo* events; // Initialized in SetupEvents
	    const PropertyInfo* properties; // Initialized in SetupProperties
	    const MethodInfo** methods; // Initialized in SetupMethods
	    Class** nestedTypes; // Initialized in SetupNestedTypes
	    Class** implementedInterfaces; // Initialized in SetupInterfaces
	    RuntimeInterfaceOffsetPair* interfaceOffsets; // Initialized in Init
	    void* static_fields; // Initialized in Init
	    const RGCTXData* rgctx_data; // Initialized in Init
	    // used for fast parent checks
	    Class** typeHierarchy; // Initialized in SetupTypeHierachy
	    // End initialization required fields
	
	    void *unity_user_data;
	
	    uint32_t initializationExceptionGCHandle;
	
	    uint32_t cctor_started;
	    uint32_t cctor_finished_or_no_cctor;
	    ALIGN_TYPE(8) size_t cctor_thread;
	
	    // Remaining fields are always valid except where noted
	    MetadataGenericContainerHandle genericContainerHandle;
	    uint32_t instance_size; // valid when size_inited is true
	    uint32_t actualSize;
	    uint32_t element_size;
	    int32_t native_size;
	    uint32_t static_fields_size;
	    uint32_t thread_static_fields_size;
	    int32_t thread_static_fields_offset;
	    uint32_t flags;
	    uint32_t token;
	
	    uint16_t method_count; // lazily calculated for arrays, i.e. when rank > 0
	    uint16_t property_count;
	    uint16_t field_count;
	    uint16_t event_count;
	    uint16_t nested_type_count;
	    uint16_t vtable_count; // lazily calculated for arrays, i.e. when rank > 0
	    uint16_t interfaces_count;
	    uint16_t interface_offsets_count; // lazily calculated for arrays, i.e. when rank > 0
	
	    uint8_t typeHierarchyDepth; // Initialized in SetupTypeHierachy
	    uint8_t genericRecursionDepth;
	    uint8_t rank;
	    uint8_t minimumAlignment; // Alignment of this type
	    uint8_t naturalAligment; // Alignment of this type without accounting for packing
	    uint8_t packingSize;
	
	    // this is critical for performance of Class::InitFromCodegen. Equals to initialized && !initializationExceptionGCHandle at all times.
	    // Use Class::UpdateInitializedAndNoError to update
	    uint8_t initialized_and_no_error : 1;
	
	    uint8_t initialized : 1;
	    uint8_t enumtype : 1;
	    uint8_t nullabletype : 1;
	    uint8_t is_generic : 1;
	    uint8_t has_references : 1; // valid when size_inited is true
	    uint8_t init_pending : 1;
	    uint8_t size_init_pending : 1;
	    uint8_t size_inited : 1;
	    uint8_t has_finalize : 1;
	    uint8_t has_cctor : 1;
	    uint8_t is_blittable : 1;
	    uint8_t is_import_or_windows_runtime : 1;
	    uint8_t is_vtable_initialized : 1;
	    uint8_t is_byref_like : 1;
	    VirtualInvokeData vtable[0];
	};
	struct PropertyInfo {
    	Class *parent;
    	const char *name;
    	const MethodInfo *get;
    	const MethodInfo *set;
    	uint32_t attrs;
    	uint32_t token;
	};
	struct FieldInfo{
   		 const char* name;
   		 const Type* type;
   		 Class* parent;
   		 int32_t offset;
   		 uint32_t token;
	};	
	struct Assembly;
	struct Thread;
	struct Domain;
	struct VTable;
	struct MonitorData;
	struct Object {
		union {
			Class* klass;
			VTable* vtable;
		};
		MonitorData* monitor;
	};
	struct Array;
	struct ArrayInfo {
		Array* array;
		Class* klass;
		uint8_t* base;
		int32_t len;

		Class* elem;
		size_t elem_size;
	};
	struct String {
		Object object;
		int32_t length;
		uint16_t chars[0];
	};
	struct Exception;
	
	typedef void* (*InvokerMethod)(MethodPointer, const MethodInfo*, void*, void**);
	struct MethodInfo {
		MethodPointer methodPointer;
	    MethodPointer virtualMethodPointer;
	    InvokerMethod invoker_method;
	    const char* name;
	    Class *klass;
	    const Type *return_type;
	    const Type** parameters;
	
	    union
	    {
	        const RGCTXData* rgctx_data; 
	        MetadataMethodDefinitionHandle methodMetadataHandle;
	    };
	
	    union
	    {
	        const GenericMethod* genericMethod;
	        MetadataGenericContainerHandle genericContainerHandle;
	    };
	
	    uint32_t token;
	    uint16_t flags;
	    uint16_t iflags;
	    uint16_t slot;
	    uint8_t parameters_count;
	    uint8_t is_generic : 1; 
	    uint8_t is_inflated : 1; 
	    uint8_t wrapper_type : 1; 
	    uint8_t has_full_generic_sharing_signature : 1;
	    uint8_t indirect_call_via_invokers : 1;	
	};

	typedef Domain*             (*domain_get_t)                 	();
	typedef Thread*             (*thread_attach_t)              	(Domain* domain);
	typedef void                (*thread_detach_t)              	(Thread* thread);
	typedef const Assembly**    (*domain_get_assemblies_t)      	(const Domain*, size_t* size);
	typedef Class*              (*class_from_name_t)            	(const Image* image, const char* namespaze, const char* name);
	typedef Class*              (*class_from_type_t)            	(const Type* type);
	typedef MethodInfo*         (*class_get_methods_t)          	(Class* klass, void** iter);
	typedef int			        (*class_get_rank_t)          		(const Class* klass);
	typedef MethodInfo*         (*class_get_method_from_name_t) 	(Class* klass, const char* name, int argsCount);
	typedef Object*             (*runtime_invoke_t)             	(const MethodInfo* method, void* obj, void** params, Exception** exc);
	typedef void*               (*resolve_icall_t)              	(const char* name);
	typedef Object*             (*object_new_t)                 	(const Class* klass);
	typedef void                (*field_get_value_t)            	(Object* obj, FieldInfo* field, void* value);
	typedef void                (*field_set_value_t)            	(Object* obj, FieldInfo* field, void* value);
	typedef Array*              (*array_new_t)                  	(Class* elementTypeInfo, size_t length);
	typedef Object*             (*value_box_t)                  	(Class* klass, void* data);
	typedef void                (*gc_disable_t)                 	();
	typedef void                (*gc_enable_t)                  	();
	typedef Image*              (*assembly_get_image_t)         	(const Assembly* assembly);
	typedef char*               (*type_get_name_t)              	(const Type* type);
	typedef void*				(*object_unbox_t)					(Object* obj);
	typedef String*				(*string_new_t)						(const char* str);
	typedef String*				(*string_new_utf16_t)				(const uint16_t* text, int32_t l);
	typedef const Type*			(*class_get_type_t)					(Class* klass);
	typedef FieldInfo*			(*class_get_field_from_name_t)		(Class* klass, const char* name);
	typedef Object*				(*field_get_value_object_t)			(FieldInfo* field, Object* obj);
	typedef const Type*			(*field_get_type_t)					(FieldInfo* field);
	typedef void				(*field_static_set_value_t)			(FieldInfo* field, void* value);
	typedef size_t				(*field_get_offset_t)				(FieldInfo* field);
	typedef void*				(*class_get_static_field_data_t)	(const Class* klass);
	typedef void				(*runtime_class_init_t)				(Class* klass);
	typedef void*				(*class_get_static_field_data_t)	(const Class* klass);
	typedef size_t				(*field_get_offset_t)				(FieldInfo* field);
	typedef	Class*				(*object_get_class_t)				(Object* obj);
	typedef	Class*				(*method_get_class_t)				(const MethodInfo* method);
	typedef const char*			(*class_get_name_t)					(Class* klass);
	typedef const char*			(*class_get_namespace_t)			(Class* klass);
	typedef const MethodInfo*	(*object_get_virtual_method_t)		(Object* obj, const MethodInfo* method);
	typedef const MethodInfo*	(*property_get_get_method_t)		(PropertyInfo* prop);
	typedef const PropertyInfo* (*class_get_property_from_name_t)	(Class* klass, const char* name);
	typedef bool				(*class_is_valuetype_t)				(const Class* klass);
	typedef bool				(*method_is_instance_t)				(const MethodInfo* method);
	typedef bool				(*class_is_enum_t)					(const Class* klass);
	typedef const Type*			(*class_enum_basetype_t)			(const Class* klass);
	typedef void				(*format_exception_t)				(const Exception* ex, char* msg, int msg_size);
	typedef bool 				(*type_is_byref_t)					(const Type* type);
	typedef int32_t 			(*class_value_size_t)				(Class* klass, uint32_t* align);
	typedef Object*				(*type_get_object_t)				(const Type * type);
	typedef uint32_t			(*array_object_header_size_t)		();
	typedef uint32_t			(*array_length_t)					(Array * array);
	typedef Class*				(*class_get_element_class_t)		(Class * klass);
	typedef Array*				(*array_new_specific_t)				(Class * arrayTypeInfo, uintptr_t length);

	extern array_object_header_size_t array_object_header_size;
	extern format_exception_t format_exception;
	extern object_get_virtual_method_t object_get_virtual_method;
	extern object_new_t object_new;
	extern class_get_type_t class_get_type;
	extern class_get_rank_t class_get_rank;
	extern value_box_t value_box;
	extern domain_get_t domain_get;
	extern thread_attach_t thread_attach;
	extern thread_detach_t thread_detach;
	extern runtime_invoke_t runtime_invoke;
	extern string_new_t string_new;
	extern string_new_t string_new;
	extern array_new_t array_new;
	extern string_new_utf16_t string_new_utf16;
	extern object_unbox_t object_unbox;	
	extern class_get_field_from_name_t class_get_field_from_name;
	extern field_get_value_object_t field_get_value_object;
	extern field_get_value_t field_get_value;
	extern field_set_value_t field_set_value;
	extern field_get_type_t field_get_type;
	extern field_static_set_value_t field_static_set_value;
	extern runtime_class_init_t runtime_class_init;
	extern class_get_static_field_data_t class_get_static_field_data;
	extern field_get_offset_t field_get_offset;
	extern object_get_class_t object_get_class;
	extern method_get_class_t method_get_class;
	extern class_get_name_t class_get_name;
	extern class_get_namespace_t class_get_namespace;
	extern property_get_get_method_t property_get_get_method;
	extern class_get_property_from_name_t class_get_property_from_name;
	extern class_is_valuetype_t class_is_valuetype;
	extern method_is_instance_t	method_is_instance;
	extern class_from_type_t class_from_type;
	extern class_is_enum_t class_is_enum;
	extern class_enum_basetype_t class_enum_basetype;
	extern type_is_byref_t type_is_byref;
	extern class_value_size_t class_value_size;
	extern type_get_object_t type_get_object;
	extern array_length_t array_length;
	extern class_get_element_class_t class_get_element_class;
	extern array_new_specific_t	array_new_specific;
	

	void rStat(const char* name, bool s);
	bool resolve();
	
	Class* get_class(const char* ns, const char* cn);
	const MethodInfo* get_function(Class* c, const char* sigstr     );
	std::vector<std::string> get_signature(const char* signature);
	std::string alias(std::string signature);
	void* class_field(Class* klass, FieldInfo* field);
	void* instance_field(void* ptr, Class* k, FieldInfo* f);
	const MethodInfo* function(Class* c, const char* name);
	const MethodInfo* function_signature(Class* c, std::vector<std::string> sig);
	void* la_thunkager(void** target, void* handler);
}
