From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pkg-config{,unwrapped}: enable structuredAttrs
Date: Wed, 26 Aug 2026 15:46:59 +0000
Message-ID: <551474.c5427646545@nixpkgs.nixlore.dev>
In-Reply-To: <551474@nixpkgs.nixlore.dev>
References: <551474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551474#issuecomment-5427646545
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 551474 --package tests.pkg-config.defaultPkgConfigPackages.tests-combined --package pkg-config --package tests.pkg-config.defaultPkgConfigPackages.ncurses --package tests.pkg-config.defaultPkgConfigPackages.zlib --package tests.pkg-config.defaultPkgConfigPackages.libssh2 --package pkg-config-unwrapped --package tests.pkg-config.defaultPkgConfigPackages.bzip2 --package tests.pkg-config.defaultPkgConfigPackages.libcurl --package tests.pkg-config.defaultPkgConfigPackages.libidn`
Commit: `84a004e6e72520dff24137487a0a04a6cc367caf`

---
### `x86_64-linux`

  :fast_forward: 1 package blacklisted:

- tests.pkg-config.defaultPkgConfigPackages.tests-combined

  :white_check_mark: 8 packages built:

- pkg-config
- pkg-config-unwrapped
- tests.pkg-config.defaultPkgConfigPackages.bzip2
- tests.pkg-config.defaultPkgConfigPackages.libcurl
- tests.pkg-config.defaultPkgConfigPackages.libidn
- tests.pkg-config.defaultPkgConfigPackages.libssh2
- tests.pkg-config.defaultPkgConfigPackages.ncurses
- tests.pkg-config.defaultPkgConfigPackages.zlib
