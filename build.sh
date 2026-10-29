#!/bin/bash

cd java
./build.sh
cd ../NDK
./build.sh
cd ..

random=$(tr -dc 'a-z' < /dev/urandom | head -c 16; echo "")
rm key.jks
keytool -genkey -v -keystore key.jks -keyalg RSA -keysize 2046 -validity 10000 -alias key -storepass $random -keypass $random -dname "CN=meow, OU=meow, O=meow, C=meow"

apktool b ./Terraria-v1.4.5.8.6 -o Terraria-v1.4.5.8.6recom.apk
rm Terraria-v1.4.5.8.6recomaligned.apk
zipalign -v 4 Terraria-v1.4.5.8.6recom.apk Terraria-v1.4.5.8.6recomaligned.apk
echo $random | apksigner sign --ks key.jks Terraria-v1.4.5.8.6recomaligned.apk
adb -s $1 shell pm uninstall com.and.games505.TerrariaPaid
adb -s $1 install ./Terraria-v1.4.5.8.6recomaligned.apk
adb -s $1 shell monkey -p com.and.games505.TerrariaPaid -c android.intent.category.LAUNCHER 1 && adb -s $1 logcat | grep "nya"

