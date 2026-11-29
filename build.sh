#!/bin/bash

cd java
./build.sh
cd ../NDK
./build.sh
cd ..

random=$(tr -dc 'a-z' < /dev/urandom | head -c 16; echo "")
rm key.jks
keytool -genkey -v -keystore key.jks -keyalg RSA -keysize 2046 -validity 10000 -alias key -storepass $random -keypass $random -dname "CN=meow, OU=meow, O=meow, C=meow"

mkdir tmp
apktool b ./Terraria-v1.4.5.8.6 -o tmp/Terraria-v1.4.5.8.6recom.apk
rm tmp/Terraria-v1.4.5.8.6recomaligned.apk
zipalign -v 4 tmp/Terraria-v1.4.5.8.6recom.apk tmp/Terraria-v1.4.5.8.6recomaligned.apk
echo $random | apksigner sign --ks key.jks tmp/Terraria-v1.4.5.8.6recomaligned.apk
cp tmp/Terraria-v1.4.5.8.6recomaligned.apk build/GockLoader0.99-34-1.4.5.8.6.apk
