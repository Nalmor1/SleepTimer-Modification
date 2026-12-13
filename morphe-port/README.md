# Morphe Sleep Timer port

This folder contains the Kotlin patch and Java extension adapted from the original Smali implementation in this repository.

## Included source files

- `patches/src/main/kotlin/app/morphe/patches/youtube/interaction/sleeptimer/SleepTimerButtonPatch.kt`
- `extensions/youtube/src/main/java/app/morphe/extension/youtube/videoplayer/SleepTimerButton.java`
- `patches/src/main/resources/sleeptimerbutton/host/layout/youtube_controls_layout.xml`
- `patches/src/main/resources/sleeptimerbutton/drawable/morphe_sleep_timer_button.xml`
- `patches/src/main/resources/sleeptimerbutton/drawable/morphe_sleep_timer_button_bold.xml`

## Required small integrations into existing Morphe files

The upstream project needs the following additions:

1. In `extensions/youtube/src/main/java/app/morphe/extension/youtube/settings/Settings.java`, add next to the other player button settings:

   ```java
   public static final BooleanSetting SLEEP_TIMER_BUTTON =
           new BooleanSetting("morphe_sleep_timer_button", FALSE, true);
   ```

2. In `extensions/youtube/src/main/java/app/morphe/extension/youtube/patches/PlayerVolumePatch.java`, add an independent sleep-timer volume multiplier. This keeps the timer fade separate from existing audio ducking and mute state:

   ```java
   private static volatile float sleepTimerMultiplier = 1.0f;

   private static float effectiveMultiplier() {
       return muted ? 0f : duckMultiplier * sleepTimerMultiplier;
   }

   public static void setSleepTimerMultiplier(float multiplier) {
       final float clamped = clamp01(multiplier);
       if (clamped == sleepTimerMultiplier) return;
       sleepTimerMultiplier = clamped;
       applyMultiplier();
   }
   ```

   Also change the enforcement interval condition in `scheduleEnforce()` to use the fast interval while either ducking or the sleep timer multiplier is active:

   ```java
   Utils.runOnMainThreadDelayed(PlayerVolumePatch::enforceTick,
           duckMultiplier == 1.0f && sleepTimerMultiplier == 1.0f
                   ? MUTE_ENFORCE_INTERVAL_MS
                   : DUCK_ENFORCE_INTERVAL_MS);
   ```

3. In `extensions/youtube/src/main/java/app/morphe/extension/youtube/settings/preference/PlayerIconStyleListPreference.java`, add `"morphe_sleep_timer_button",` to `SAMPLE_ICONS`.

4. In `patches/src/main/resources/addresources/values/youtube/strings.xml`, add:

   ```xml
   <string name="morphe_sleep_timer_button_title">Show Sleep timer button</string>
   ```

5. The patch bundle should discover `sleepTimerButtonPatch` alongside the other YouTube interaction patches. The Kotlin patch depends on the existing legacy-player-controls, video-information, player-volume and overlay-settings patches.

## Behaviour retained from the Smali version

- Player button in the upper player controls.
- Timer choices: disabled, 10, 15, 20, 30, 45 minutes, 1 hour, and end of current video.
- Playback pause when the timer expires.
- Ten-second gradual fade-out.
- Bottom countdown status bar with slide animation.
- Black bottom sheet, tap-outside / Back dismissal and swipe-down dismissal.

## Important implementation change

The original Smali version adjusted Android's global `STREAM_MUSIC` volume. This port uses a dedicated multiplier in Morphe's existing `PlayerVolumePatch` instead. It therefore changes only YouTube's active audio track and does not overwrite the separate Morphe ducking or mute channels.

## Validation status

This is a source port draft. It has been adapted to the current Morphe APIs and naming conventions, but a full Morphe Gradle build and APK runtime test are still required before it should be submitted as a production-ready upstream pull request.
