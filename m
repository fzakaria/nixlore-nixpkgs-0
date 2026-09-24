From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-26.05] tor: 0.4.9.12 -> 0.4.9.13
Date: Thu, 24 Sep 2026 18:26:27 +0000
Message-ID: <566401.r5308501503@nixpkgs.nixlore.dev>
In-Reply-To: <566401@nixpkgs.nixlore.dev>
References: <566401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566401#pullrequestreview-5308501503
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Looks good.

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 566401 --tests`
Commit: `7f90708ea40799ca1b0f84b911aa521377774728`

---
### `aarch64-linux`

  ✅ 2 tests built:

- feather.tests.version
- tor.tests.proxyHook

  ✅ 10 packages built:

- bisq2
- feather
- carburetor
- onionshare
- onionshare-gui (onionshare.tests.onionshare-gui)
- sparrow
- tor
- tractor
- trezor-suite
- wahay

Reviewed-by: LeSuisse <LeSuisse@users.noreply.github.com>
