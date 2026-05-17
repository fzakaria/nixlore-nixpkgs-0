From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libmt32emu: 2.7.3 -> 2.8.0
Date: Sun, 17 May 2026 17:07:31 +0000
Message-ID: <521254.r4305912628@nixpkgs.nixlore.dev>
In-Reply-To: <521254@nixpkgs.nixlore.dev>
References: <521254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521254#pullrequestreview-4305912628
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 521254`
Commit: `51a21b9c7317ab2cf9e72d09c72a19d32f243c0e`

---
### `x86_64-linux`

  :white_check_mark: 6 packages built:

- dosbox-staging
- dosbox-staging.man
- libmt32emu
- libmt32emu.dev
- mt32emu-qt
- mt32emu-smf2wav

---

LGTM, `mt32emu-qt` launches. Bumping the other parts of Munt separately (opened #521302 to add automated updateScripts for all of them).

Reviewed-by: OPNA2608 <OPNA2608@users.noreply.github.com>
