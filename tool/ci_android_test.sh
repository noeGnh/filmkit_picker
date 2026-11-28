#!/bin/sh
# flutter test installs the app itself (and may uninstall a previous copy, which drops its
# permissions), so the photo access is granted in the background once the package is there
# and kept granted while the tests run.
pkg=dev.noegnh.filmkit_picker_example
(
  for _ in $(seq 1 600); do
    for p in READ_MEDIA_IMAGES READ_MEDIA_VIDEO CAMERA RECORD_AUDIO; do
      adb shell pm grant "$pkg" "android.permission.$p" >/dev/null 2>&1
    done
    sleep 2
  done
) &
grant=$!
flutter test integration_test/picker_test.dart
status=$?
kill "$grant" 2>/dev/null
exit "$status"
