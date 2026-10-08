#!/bin/bash

export random=$(tr -dc 'a-z' < /dev/urandom | head -c 16; echo "")
rm key.jks
keytool -genkey -v -keystore key.jks -keyalg RSA -keysize 2046 -validity 10000 -alias key -storepass $random -keypass $random -dname "CN=meow, OU=meow, O=meow, C=meow"

