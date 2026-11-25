#!/bin/bash

# cmake -B build -DCMAKE_TOOLCHAIN_FILE=/home/plantera/androidsdk/ndk-bundle/build/cmake/android.toolchain.cmake -DANDROID_ABI=arm64-v8a -DANDROID_PLATFORM=android-30 -DANDROID_STL=c++_shared
cmake -B build -DCMAKE_TOOLCHAIN_FILE=/home/plantera/androidsdk/ndk-bundle/build/cmake/android.toolchain.cmake -DANDROID_ABI=arm64-v8a -DANDROID_PLATFORM=android-30 -DANDROID_STL=c++_static
cmake --build build
cp build/libmod.so ../Terraria-v1.4.5.8.6/lib/arm64-v8a/
