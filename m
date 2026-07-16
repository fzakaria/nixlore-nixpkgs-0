From: "mrcjkb" <mrcjkb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [Backport release-26.05] dovecot: Fix building with Lua
Date: Thu, 16 Jul 2026 07:41:09 +0000
Message-ID: <542490.c4989390806@nixpkgs.nixlore.dev>
In-Reply-To: <542490@nixpkgs.nixlore.dev>
References: <542490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542490#issuecomment-4989390806
X-GitHub-Login: mrcjkb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`25f82fc`](https://github.com/Defelo/nixpkgs-review-gha/commit/25f82fc95ba922d5f59e31796567a510b87d7682))

Command: `nixpkgs-review pr 542490`
Commit: [`7f3381ce1823aa65cc09400887cdef5bee70483e`](https://github.com/NixOS/nixpkgs/commit/7f3381ce1823aa65cc09400887cdef5bee70483e) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/7f3381ce1823aa65cc09400887cdef5bee70483e..pull/542490/head))
Merge: [`f395c20873f1b77f2abf6d3f2582d9d14225b975`](https://github.com/NixOS/nixpkgs/commit/f395c20873f1b77f2abf6d3f2582d9d14225b975)

Logs: https://github.com/mrcjkb/nixpkgs-review-gha/actions/runs/29479730655/attempts/1

---
### `x86_64-linux`

  :white_check_mark: 11 packages built:

- dovecot (dovecot_2_4)
- dovecot-fts-flatcurve
- dovecot_2_3
- dovecot_pigeonhole (dovecot_pigeonhole_2_4)
- dovecot_pigeonhole_0_5
- lua51Packages.json
- luaPackages.json (lua52Packages.json)
- lua53Packages.json
- lua54Packages.json
- lua55Packages.json
- luajitPackages.json

---
### `aarch64-linux`

  :white_check_mark: 11 packages built:

- dovecot (dovecot_2_4)
- dovecot-fts-flatcurve
- dovecot_2_3
- dovecot_pigeonhole (dovecot_pigeonhole_2_4)
- dovecot_pigeonhole_0_5
- lua51Packages.json
- luaPackages.json (lua52Packages.json)
- lua53Packages.json
- lua54Packages.json
- lua55Packages.json
- luajitPackages.json

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 5 packages failed to build:

- dovecot (dovecot_2_4)
- dovecot-fts-flatcurve
- dovecot_2_3
- dovecot_pigeonhole (dovecot_pigeonhole_2_4)
- dovecot_pigeonhole_0_5

  :white_check_mark: 6 packages built:

- lua51Packages.json
- luaPackages.json (lua52Packages.json)
- lua53Packages.json
- lua54Packages.json
- lua55Packages.json
- luajitPackages.json

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 5 packages failed to build:

- dovecot (dovecot_2_4)
- dovecot-fts-flatcurve
- dovecot_2_3
- dovecot_pigeonhole (dovecot_pigeonhole_2_4)
- dovecot_pigeonhole_0_5

  :white_check_mark: 6 packages built:

- lua51Packages.json
- luaPackages.json (lua52Packages.json)
- lua53Packages.json
- lua54Packages.json
- lua55Packages.json
- luajitPackages.json
