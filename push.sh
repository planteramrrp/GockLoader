adb -s $1 shell pm uninstall com.and.games505.TerrariaPaid
adb -s $1 install ./Terraria-v1.4.5.8.6recomaligned.apk
adb -s $1 shell monkey -p com.and.games505.TerrariaPaid -c android.intent.category.LAUNCHER 1 && adb -s $1 logcat | grep "nya"
