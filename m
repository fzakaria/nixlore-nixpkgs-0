From: "limwa" <limwa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flutter335: 3.35.5 -> 3.35.7
Date: Sun, 12 Oct 2025 00:41:56 +0000
Message-ID: <450619.c3393777674@nixpkgs.nixlore.dev>
In-Reply-To: <450619@nixpkgs.nixlore.dev>
References: <450619@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450619#issuecomment-3393777674
X-GitHub-Login: limwa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 450619`
Commit: [`d0f77fb679c4b261a3e6c7e9a4abbcc83c5ece27`](https://github.com/NixOS/nixpkgs/commit/d0f77fb679c4b261a3e6c7e9a4abbcc83c5ece27) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/d0f77fb679c4b261a3e6c7e9a4abbcc83c5ece27..pull/450619/head))
Merge: [`54972b132603f739676d8fa0580564d8808a14d6`](https://github.com/NixOS/nixpkgs/commit/54972b132603f739676d8fa0580564d8808a14d6)

Logs: https://github.com/limwa/nixpkgs-review-gha/actions/runs/18436027406

---
### `x86_64-linux`

  :x: 2 packages failed to build:

- flutterPackages-source.v3_35 (flutterPackages-source.stable)
- wox

  :white_check_mark: 29 packages built:

- butterfly
- butterfly.debug
- butterfly.pubcache
- firmware-updater
- firmware-updater.debug
- firmware-updater.pubcache
- flutter (flutter335, flutterPackages-bin.stable, flutterPackages-bin.v3_35, flutterPackages.stable, flutterPackages.v3_35)
- hover
- kazumi
- kazumi.debug
- kazumi.pubcache
- onyx
- onyx.debug
- onyx.pubcache
- piliplus
- piliplus.debug
- piliplus.pubcache
- saber
- saber.debug
- saber.pubcache
- server-box
- server-box.debug
- server-box.pubcache
- venera
- venera.debug
- venera.pubcache
- yubioath-flutter
- yubioath-flutter.debug
- yubioath-flutter.pubcache

---
### `aarch64-linux`

  :x: 2 packages failed to build:

- flutterPackages-source.v3_35 (flutterPackages-source.stable)
- wox

  :white_check_mark: 29 packages built:

- butterfly
- butterfly.debug
- butterfly.pubcache
- firmware-updater
- firmware-updater.debug
- firmware-updater.pubcache
- flutter (flutter335, flutterPackages-bin.stable, flutterPackages-bin.v3_35, flutterPackages.stable, flutterPackages.v3_35)
- hover
- kazumi
- kazumi.debug
- kazumi.pubcache
- onyx
- onyx.debug
- onyx.pubcache
- piliplus
- piliplus.debug
- piliplus.pubcache
- saber
- saber.debug
- saber.pubcache
- server-box
- server-box.debug
- server-box.pubcache
- venera
- venera.debug
- venera.pubcache
- yubioath-flutter
- yubioath-flutter.debug
- yubioath-flutter.pubcache

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- flutter (flutter335, flutterPackages-bin.stable, flutterPackages-bin.v3_35, flutterPackages.stable, flutterPackages.v3_35)

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- flutter (flutter335, flutterPackages-bin.stable, flutterPackages-bin.v3_35, flutterPackages.stable, flutterPackages.v3_35)
