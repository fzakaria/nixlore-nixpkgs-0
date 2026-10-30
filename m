From: "recutita" <recutita@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] blesh: 0.4.0-devel3-unstable-2026-09-08 -> 0.4.0-devel3-unstable-2026-10-27
Date: Fri, 30 Oct 2026 14:21:31 +0000
Message-ID: <580988.c6525079982@nixpkgs.nixlore.dev>
In-Reply-To: <580988@nixpkgs.nixlore.dev>
References: <580988@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580988#issuecomment-6525079982
X-GitHub-Login: recutita
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 580988`
Commit: `1bafc4b987358ea5750b4a6d82f910cd09a392cf`

---
### `aarch64-darwin`

  ❌ 1 package failed to build:

- blesh

---

blesh
<pre>(B(Bble.sh: updating cache/keymap.vi_digraph...(B
(Bble.sh: updating cache/keymap.vi_digraph... done(B
(Bble.sh: updating cache/keymap.vi...(B
(Bble.sh: updating cache/keymap.vi... done(B
(Bble.sh: updating cache/keymap.emacs...(B
(Bble.sh: updating cache/keymap.emacs... done(B
100.0% [section] ble/keymap.vi/space: 2/2 (0 fail, 0 crash, 0 skip)
100.0% [section] ble/keymap.vi/cw: 30/30 (0 fail, 0 crash, 0 skip)
100.0% [section] ble/keymap.vi/search: 10/10 (0 fail, 0 crash, 0 skip)
100.0% [section] ble/keymap.vi/increment: 19/19 (0 fail, 0 crash, 0 skip)
100.0% [section] ble/keymap.vi/macro: 3/3 (0 fail, 0 crash, 0 skip)
100.0% [section] ble/keymap.vi/surround: 7/7 (0 fail, 0 crash, 0 skip)
100.0% [section] ble/keymap.vi/txtobj_quote_xmap: 45/45 (0 fail, 0 crash, 0 skip)
100.0% [section] ble/keymap.vi/txtobj_block_omap: 41/41 (0 fail, 0 crash, 0 skip)
100.0% [section] ble/keymap.vi/txtobj_block_xmap: 145/145 (0 fail, 0 crash, 0 skip)
100.0% [section] ble/keymap.vi/txtobj_word_omap: 79/79 (0 fail, 0 crash, 0 skip)
100.0% [section] ble/keymap.vi/txtobj_word_xmap: 34/34 (0 fail, 0 crash, 0 skip)
100.0% [section] ble/keymap.vi/op.2018-02-22: 4/4 (0 fail, 0 crash, 0 skip)
ble.sh: The test log was saved to &#x27;/nix/var/nix/builds/nix-1795-2306750224/source/out/cache.d/351/test.20261030.142119.log(B&#x27;.
make: *** [GNUmakefile:323: check] Error 1</pre>
