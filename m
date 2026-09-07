From: "tebriel" <tebriel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] navidromePlugins: refactor to add buildNavidromeRustPlugin; lyrics-plugin: init at 8.1.0
Date: Mon, 07 Sep 2026 15:24:07 +0000
Message-ID: <541813.c5572757860@nixpkgs.nixlore.dev>
In-Reply-To: <541813@nixpkgs.nixlore.dev>
References: <541813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541813#issuecomment-5572757860
X-GitHub-Login: tebriel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 541813 --checkout commit --additional-package navidrome.passthru.tests --additional-package pkgsCross.wasi32.navidromePlugins`
Commit: `d220a686da8983c45f57ff5c4a2791f9e2704e45`

---
### `x86_64-linux`

  :fast_forward: 2 packages blacklisted:

- nixos-install-tools
- tests.nixos-functions.nixos-test

  :white_check_mark: 8 packages built:

- navidrome.passthru.tests.navidrome
- navidromePluginInstallHook
- nixpkgs-manual
- pkgsCross.wasi32.navidromePlugins.apple-music
- pkgsCross.wasi32.navidromePlugins.audiomuseai
- pkgsCross.wasi32.navidromePlugins.discord-rich-presence
- pkgsCross.wasi32.navidromePlugins.listenbrainz-daily-playlist
- pkgsCross.wasi32.navidromePlugins.lyrics-plugin
