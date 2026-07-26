From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] scenefx: split into scenefx_0_4 and scenefx_0_5, update mango and swayfx
Date: Sun, 26 Jul 2026 19:31:12 +0000
Message-ID: <539969.c5085045527@nixpkgs.nixlore.dev>
In-Reply-To: <539969@nixpkgs.nixlore.dev>
References: <539969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539969#issuecomment-5085045527
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 539969 --additional-package scenefx_0_5.passthru.tests --additional-package swayfx.passthru.tests --additional-package scenefx_0_4.passthru.tests`
Commit: `4ff7c7d1643bb39a4a6fa88f3e366b9ed96e692c`

---
### `x86_64-linux`

  :white_check_mark: 9 packages built:

- mango
- scenefx_0_4
- scenefx_0_4.passthru.tests.pkg-config
- scenefx_0_5
- scenefx_0_5.passthru.tests.pkg-config
- swayfx
- swayfx-unwrapped
- swayfx.passthru.tests.basic
- swayfx.passthru.tests.version

---
### `aarch64-linux`

  :fast_forward: 1 package marked as broken and skipped:

- swayfx.passthru.tests.basic

  :white_check_mark: 8 packages built:

- mango
- scenefx_0_4
- scenefx_0_4.passthru.tests.pkg-config
- scenefx_0_5
- scenefx_0_5.passthru.tests.pkg-config
- swayfx
- swayfx-unwrapped
- swayfx.passthru.tests.version
