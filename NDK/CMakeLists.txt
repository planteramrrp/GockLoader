cmake_minimum_required(VERSION 4.3.0)
project("mod")

set(CMAKE_CXX_STANDARD 17)

set(QUICKJS_DIR ${CMAKE_CURRENT_SOURCE_DIR}/quickjs)
file(GLOB QUICKJS_SRCS
	"${QUICKJS_DIR}/quickjs.c"
	"${QUICKJS_DIR}/quickjs-libc.c"
	"${QUICKJS_DIR}/libregexp.c"
	"${QUICKJS_DIR}/libunicode.c"
	"${QUICKJS_DIR}/dtoa.c"
)

set(INLINEHOOK_DIR ${CMAKE_CURRENT_SOURCE_DIR}/and64inlinehook)
file(GLOB INLINEHOOK_SRCS
	"${INLINEHOOK_DIR}/And64InlineHook.cpp"
)

set(LIBZIP_DIR ${CMAKE_CURRENT_SOURCE_DIR}/libzip-1.12/android/build/arm64-v8a/lib)

add_library(LIBZIP_SO SHARED IMPORTED)
set_target_properties(LIBZIP_SO PROPERTIES
	IMPORTED_LOCATION ${LIBZIP_DIR}/libzip.so
)

add_library(LIBZIP_A STATIC IMPORTED)
set_target_properties(LIBZIP_A PROPERTIES
	IMPORTED_LOCATION ${LIBZIP_DIR}/libzip.a
)

add_library(${PROJECT_NAME} SHARED
	mod/src/mod.cpp
	mod/src/hook.cpp
	mod/src/binding.cpp
	${QUICKJS_SRCS}
	${INLINEHOOK_SRCS}
)

target_include_directories(${PROJECT_NAME} PRIVATE
	mod/include
	${CMAKE_CURRENT_SOURCE_DIR}
	${QUICKJS_DIR}
	${INLINEHOOK_DIR}

	${CMAKE_CURRENT_SOURCE_DIR}/libzip-1.12/lib
	${CMAKE_CURRENT_SOURCE_DIR}/libzip-1.12/android/build/arm64-v8a
)

find_library(log-lib log REQUIRED)

target_link_libraries(${PROJECT_NAME} PRIVATE
	m
	z
	${log-lib}
	LIBZIP_A
)
