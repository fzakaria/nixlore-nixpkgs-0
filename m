From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.borb: fix build with stale disabledTestPaths
Date: Sat, 14 Nov 2026 22:18:28 +0000
Message-ID: <588167.c6885072240@nixpkgs.nixlore.dev>
In-Reply-To: <588167@nixpkgs.nixlore.dev>
References: <588167@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588167#issuecomment-6885072240
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`bfa707b`](https://github.com/Defelo/nixpkgs-review-gha/commit/bfa707b6886559a5de1a37f382be1963e1d22ad8))

Command: `nixpkgs-review pr 588167`
Commit: [`b55bc1c8b2d8fc7199641c1c29f116d5351f3ef6`](https://github.com/NixOS/nixpkgs/commit/b55bc1c8b2d8fc7199641c1c29f116d5351f3ef6) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/b55bc1c8b2d8fc7199641c1c29f116d5351f3ef6..pull/588167/head))
Merge: [`b86a038e613c9d273cddffa247704986cbe563cf`](https://github.com/NixOS/nixpkgs/commit/b86a038e613c9d273cddffa247704986cbe563cf)

Triggered by @iedame (60272)
Logs: https://github.com/iedame/nixpkgs-review-gha/actions/runs/43647024731/attempts/1

---
### `x86_64-linux`
:white_check_mark: 2 packages built:

- python314Packages.borb
- python313Packages.borb

---
### `aarch64-linux`
:white_check_mark: 2 packages built:

- python314Packages.borb
- python313Packages.borb

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin` (sandbox = relaxed)
:x: 2 packages failed to build:

- python313Packages.borb
- python314Packages.borb
