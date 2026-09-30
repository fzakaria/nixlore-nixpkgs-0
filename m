From: "thefossguy" <thefossguy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] uboot*: fix build with dtc 1.8
Date: Wed, 30 Sep 2026 17:56:49 +0000
Message-ID: <568745.c5916775741@nixpkgs.nixlore.dev>
In-Reply-To: <568745@nixpkgs.nixlore.dev>
References: <568745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568745#issuecomment-5916775741
X-GitHub-Login: thefossguy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 568745 --extra-nixpkgs-config '{ allowBroken = true; allowUnfree = true; }' --tests`
Commit: `0427d857615a69bb9a85582c9cf4f0408add5148`

---
### `aarch64-linux`

  ⏩ 1 package marked as broken and skipped:

- ubootLibreTechCC

  ❌ 2 packages failed to build:

- ubootPythonTools.binman
- diffoscope

  ✅ 1 test built:

- dumpyara.tests.requiredTools

  ✅ 44 packages built:

- ubootCM3588NAS
- ubootNanoPiR5S
- ubootNanoPCT6
- ubootOrangePi5
- ubootOrangePi3B
- ubootRaspberryPi3_64bit
- ubootBananaPim64
- ubootPinebook
- ubootOrangePiZero3
- ubootOlimexA64Teres1
- ubootRock5ModelB
- ubootOrangePiZeroPlus2H5
- ubootROCPCRK3399
- ubootNanoPCT4
- ubootOrangePi5Plus
- ubootOrangePi5Max
- ubootRockPro64
- ubootPine64
- ubootPine64LTS
- ubootOlimexA64Olinuxino
- ubootTuringRK1
- ubootRock64
- ubootRaspberryPi4_64bit
- ubootRaspberryPiAarch64
- ubootRockPi4
- ubootRockPiE
- ubootRock5ModelC
- ubootRock4CPlus
- ubootSopine
- ubootRadxaZero3W
- ubootQuartz64B
- ubootOrangePiZero2
- ubootPinebookPro
- ubootRock3C
- ubootQemuAarch64
- ubootOrangePi3
- ubootRock64v2
- ubootTools
- android-image-kitchen
- ubootOdroidC2
- python314Packages.sebaubuntu-libs
- depthcharge-tools
- python313Packages.sebaubuntu-libs
- dumpyara
