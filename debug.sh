#/bin/bash

adb -s $1 logcat | grep "nya"
