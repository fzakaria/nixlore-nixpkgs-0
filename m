From: "luuumine" <luuumine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] statix: 0.5.8-unstable-2026-07-17 -> 0.6.0-unstable-2026-11-20
Date: Sat, 21 Nov 2026 13:06:03 +0000
Message-ID: <591269.r6005348952@nixpkgs.nixlore.dev>
In-Reply-To: <591269@nixpkgs.nixlore.dev>
References: <591269@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591269#pullrequestreview-6005348952
X-GitHub-Login: luuumine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Looks good to me. Wondering why the version stays `0.5.8-unstable-<date>`  then statix Cargot.toml at `https://github.com/molybdenumsoftware/statix/blob/master/bin/Cargo.toml` says 0.6.0 though.

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 591269`
Commit: `df84c163390f81f5cf773d69b3c64e4831328d90`

---
### `x86_64-linux`

  ✅ 2 packages built:

- statix
- vimPlugins.statix

Reviewed-by: luuumine <luuumine@users.noreply.github.com>
