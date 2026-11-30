adb -s $1 shell pm uninstall com.and.games505.TerrariaPaid
adb -s $1 install ./build/*.apk
adb -s $1 shell monkey -p com.and.games505.TerrariaPaid -c android.intent.category.LAUNCHER 1 && adb -s $1 logcat | grep "nya"
