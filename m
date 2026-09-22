From: "magnetophon" <magnetophon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] convertwithmoss: init at 20.3.0
Date: Tue, 22 Sep 2026 07:35:27 +0000
Message-ID: <470158.r5275257750@nixpkgs.nixlore.dev>
In-Reply-To: <470158@nixpkgs.nixlore.dev>
References: <470158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470158#pullrequestreview-5275257750
X-GitHub-Login: magnetophon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Builds and runs.

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 470158`
Commit: `38ffd1d4af55529df5555308e5b09e8b54e6cca6`

---
### `x86_64-linux`

  ✅ 1 package built:

- convertwithmoss

$ /run/current-system/sw/bin/fish
───────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────
 /nix/store/hdr8r68m1kjkmmfa33pynbj1ph9kcg6h-convertwithmoss-20.3.0/bin/convertwithmoss
sep 22, 2026 9:33:41 A.M. com.sun.javafx.application.PlatformImpl startup
WARNING: Unsupported JavaFX configuration: classes were loaded from 'unnamed module @210a8ea6'
WARNING: A restricted method in java.lang.System has been called
WARNING: java.lang.System::load has been called by com.sun.glass.utils.NativeLibLoader in an unnamed module (file:/nix/store/hdr8r68m1kjkmmfa33pynbj1ph9kcg6h-convertwithmoss-20.3.0/share/convertwithmoss/javafx-graphics-27-linux.jar)
WARNING: Use --enable-native-access=ALL-UNNAMED to avoid a warning for callers in this module
WARNING: Restricted methods will be blocked in a future release unless native access is enabled

sep 22, 2026 9:33:43 A.M. java.util.prefs.FileSystemPreferences setupUserRoot
INFO: Created user preferences directory.

Reviewed-by: magnetophon <magnetophon@users.noreply.github.com>
