# Sleep Timer for Morphe YouTube — implementation guide

This document describes the current Sleep Timer implementation and the steps needed to adapt it to a YouTube/Morphe APK.

## Features

1. A moon button (`yt_fill_moon_z_black_24`, white tint) in the player's upper control row, inside `player_additional_view_container`, next to CC and settings.
2. A black bottom sheet with the options: Disabled, 10, 15, 20, 30, 45 minutes, 1 hour, and “At the end of the video”. The selected option is marked. The sheet can be dismissed by swiping down, tapping the dimmed area, or pressing Back. It uses 16sp sans-serif-medium text.
3. A custom timer based on `Handler`, updated every second (every 0.5 seconds during the final 10 seconds). Playback is paused using the system media PAUSE key (`AudioManager.dispatchMediaKeyEvent`, key code 127).
4. During the final 10 seconds, `STREAM_MUSIC` volume gradually decreases. The previous volume is restored after playback is paused.
5. A black bottom status bar displays the remaining time (“Another N min.”, or seconds during the final minute). It animates in and out over 400 ms and adjusts the bottom padding of `android.R.id.content` so the app content moves smoothly.
6. A Morphe setting named “Sleep Timer button in player”, placed in the player settings section after `morphe_restore_old_player_buttons`. Preference key: `morphe_sleep_timer_button`; enabled by default. Restart required after changing the setting.
7. The test package name is `app.morphe.android.youtube.test`, signed with uber-apk-signer (debug), allowing it to be installed alongside the original app. Do not modify `SPOOFED_PACKAGE_NAME`, `SPOOFED_SIGNATURE`, or the GmsCore address.

## Project files

- `smali_classes/` — Smali implementation of the Sleep Timer.
- `scripts/prefpatch.py` — adds the preference to the binary preference XML files.
- `scripts/axml.py` — helpers for binary Android XML.
- `scripts/pkgpatch.py` — updates the package name in the relevant APK structures.
- `scripts/build.py` — assembles the modified APK.

## Build tools

The scripts expect the following tools:

- apktool 2.11.1
- uber-apk-signer 1.3.0
- Java 21

The implementation uses Smali; it does not require `javac` or `d8`.

## Adapting the modification to an APK

YouTube/Morphe class names are obfuscated and may change between releases. Always inspect the target APK and locate the relevant classes and resources again rather than assuming old class names or resource paths are still valid.

### 1. Locate the player hook

Search the DEX files for `initializeLegacyButton`:

```bash
grep -a -l initializeLegacyButton classes*.dex
```

In the decoded Smali, locate the call to:

```smali
ExternalDownloadButton;->initializeLegacyButton(Landroid/view/View;)V
```

Immediately after it, add a call to:

```smali
invoke-static {vN}, Lapp/morphe/extension/youtube/videoplayer/SleepTimerButton;->initializeLegacyButton(Landroid/view/View;)V
```

Use the same register as the neighboring call. Do not modify the lower player control row.

### 2. Add the Sleep Timer classes

Place the files from `smali_classes/` under:

```text
app/morphe/extension/youtube/videoplayer/
```

Compile them into a DEX file with available method capacity. Check the target APK's DEX layout and update the build script if the destination DEX differs.

### 3. Add the setting

In `app/morphe/extension/youtube/settings/Settings`, add the field:

```smali
public static final SLEEP_TIMER_BUTTON:Lapp/morphe/extension/shared/settings/BooleanSetting;
```

Initialize it in `<clinit>` using:

- key: `morphe_sleep_timer_button`
- default value: `Boolean.TRUE`
- constructor: `<init>(Ljava/lang/String;Ljava/lang/Boolean;)V`

Place the initialization before the final return from `<clinit>` (or before `YandexVoTSettings;->initialize()V` if that initialization is present).

### 4. Update the preference XML

The relevant files are binary XML resources:

- `res/xml/morphe_prefs.xml`
- `res/xml/morphe_prefs_icons.xml`
- `res/xml/morphe_prefs_icons_bold.xml`

`scripts/prefpatch.py` clones the `morphe_restore_old_player_buttons` preference and updates its title, key, and summary. If that anchor no longer exists, locate a suitable `BooleanSettingPreference` in the player settings section.

Resource-map attribute IDs used by the script:

- title: `0x010101e1`
- key: `0x010101e8`
- summary: `0x010101e9`

### 5. Update the package name

Use `scripts/pkgpatch.py` and `scripts/build.py` to update the test package name. Inspect the target APK and verify all relevant occurrences, including:

- manifest strings beginning with `app.morphe.android.youtube` (append `.test` where required);
- the package name in `resources.arsc` (256-byte UTF-16 field);
- binary XML resources containing the package name;
- DEX string constants, including provider authorities and allowed-package lists.

Do not change GmsCore spoofing identifiers or its address.

### 6. Check required resources and APIs

Before building, verify that the target APK still contains the resources and methods used by the implementation:

- `player_additional_view_container`
- `yt_fill_moon_z_black_24`
- `VideoInformation.getVideoLength()J`
- `VideoInformation.getVideoTime()J`
- `Utils.getContext()`
- `Utils.getActivity()`
- `BooleanSetting.get()Ljava/lang/Boolean;`

If any of these have changed, adapt the implementation accordingly.

### 7. Build and sign

Remove old signatures from `META-INF` (`*.SF`, `*.RSA`, `*.DSA`, `*.EC`, and `MANIFEST.MF`). Keep `resources.arsc` uncompressed, then sign the rebuilt APK:

```bash
java -jar uber-apk-signer.jar -a work_unsigned.apk --allowResign -o signed
```

### 8. Verify the resulting APK

Use apktool to inspect the rebuilt APK and confirm that:

- the manifest is readable;
- the package name ends in `.test`;
- the preference XML contains the Sleep Timer setting;
- the DEX file contains `SleepTimerButton` and its nested classes.

## Implementation notes

- The button is attached to the player's upper control row. If YouTube clears or replaces that container, the button may no longer appear.
- The bottom status bar adjusts the bottom padding of `android.R.id.content` and is attached to the current Activity. It is recreated when the Activity changes.
- The pause command and volume fade use system media controls and `STREAM_MUSIC`; they may affect other applications.
- The original media volume is saved in `SharedPreferences` (`morphe_sleep_timer`, key `vol`) while fading. It is restored after the pause and can be recovered on the next initialization if the app process exits unexpectedly.
- A pause command is not sent when the YouTube player state is `PAUSED` or `ENDED`, to avoid sending a pause command to another app.
- The original app and the test build may display the same application name.
- The bottom sheet uses 8dp side margins, 48dp rows, an 8dp top handle margin, a 36dp checkmark column, and 8dp bottom padding.
- The bottom status bar animation duration is 400 ms; the volume fade duration is 10 seconds.
