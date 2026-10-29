#!/bin/bash

javac -cp "/home/plantera/androidsdk/platforms/android-34/android.jar" -d . modmenu.java
d8 com/mod/*.class --lib "/home/plantera/androidsdk/platforms/android-34/android.jar" --output .
baksmali d classes.dex -o modsmali
cd modsmali/
rm -rf com/android/
cp -r com ../../Terraria-v1.4.5.8.6/smali_classes3/

