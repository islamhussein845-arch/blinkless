#!/usr/bin/env bash
# Records the app tour on a running emulator (used by .github/workflows/screens.yml).
set -x
adb shell settings put global sysui_demo_allowed 1
adb shell am broadcast -a com.android.systemui.demo -e command enter
adb shell am broadcast -a com.android.systemui.demo -e command clock -e hhmm 1200
adb shell am broadcast -a com.android.systemui.demo -e command battery -e level 100 -e plugged false
adb shell am broadcast -a com.android.systemui.demo -e command network -e wifi show -e level 4
adb shell am broadcast -a com.android.systemui.demo -e command notifications -e visible false
( while ! adb shell pidof com.blinkless.blinkless >/dev/null 2>&1; do sleep 0.3; done
  adb shell screenrecord --bit-rate 16000000 --time-limit 170 /sdcard/tour.mp4 ) &
flutter drive --profile --driver=test_driver/integration_test.dart --target=integration_test/tour_test.dart 2>&1 | tee drive.log
sleep 2
adb shell pkill -INT screenrecord
sleep 4
mkdir -p out
adb pull /sdcard/tour.mp4 out/tour.mp4
cp drive.log out/
adb exec-out screencap -p > out/last.png
exit 0
