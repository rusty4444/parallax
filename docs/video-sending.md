# Sending videos

Pick **Photo or video** (gallery), **Record video** (system camera, up to
20 minutes) or **File** in the composer's attachment menu.

- Videos of 100 MB or less, at most 1080p on the short side, are sent
  unchanged.
- Larger ones are re-encoded on the phone to H.264/AAC MP4 with the short
  side at 720 px (`VideoTools.kt`, androidx Media3 Transformer). The video
  bitrate is chosen from the length so the result fits in 100 MB: up to
  2.5 Mb/s, and no lower than 0.5 Mb/s, which allows about 20 minutes.
  Longer videos are refused with a message. Under 0.9 Mb/s the short side is
  480 px.
- Hardware encoders can overshoot the requested bitrate. A result that is
  still too big is encoded again, up to four times, at a bitrate corrected by
  the measured overshoot.
- A bridged chat can take less than 100 MB. Bridges publish their network's
  limit in the `com.beeper.room_features` room state (Messenger 25 MB, for
  example), and the composer, sharing and video notes compress to that limit
  instead. Other files over it are refused with the chat's limit.
- iPhone, iPad and Mac convert HDR videos to SDR when they re-encode them
  (iOS 15 keeps the HDR colours).
- At upload the video's width, height, duration and a JPEG poster frame
  (800 px, `MediaMetadataRetriever`) are read natively. The poster is
  uploaded first (encrypted in encrypted rooms) and referenced from
  `info.thumbnail_file` / `thumbnail_url`, as for images.

The 100 MB limit is about memory: an attachment is held in memory while it is
encrypted and uploaded. Unsent attachments over 1 MiB are kept as encrypted
files in the app's private storage, with each file's key in the secure store,
and are deleted once delivered or discarded. At most 200 MB can wait at once.

## Checking the native tools on a device

`integration_test/video_tools_test.dart` probes and compresses real files.

```sh
ffmpeg -f lavfi -i testsrc2=size=1920x1080:rate=30 -f lavfi -i sine=frequency=440 \
  -t 20 -c:v libx264 -b:v 12M -c:a aac -pix_fmt yuv420p -shortest video_test.mp4
ffmpeg -f lavfi -i testsrc2=size=1280x720:rate=30 -f lavfi -i sine=frequency=440 \
  -t 5 -c:v libx264 -b:v 2M -c:a aac -pix_fmt yuv420p -shortest video_small.mp4
# Install once so the app's files directory exists, then push and run:
flutter test integration_test/video_tools_test.dart -d <device>   # fails: no fixtures
adb push video_test.mp4 video_small.mp4 /sdcard/Android/data/net.samrussell.parallax/files/
flutter test integration_test/video_tools_test.dart -d <device>
```

On the Android emulator (12 Nov 2026) the 30.9 MB 1080p clip became a
6.8 MB 1280x720 MP4 in 14 s, with its 20 s duration and a 22 KB poster.
