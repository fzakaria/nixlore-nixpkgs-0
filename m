From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.gwcs: 1.0.1 -> 1.0.3
Date: Sun, 25 Oct 2026 11:05:46 +0000
Message-ID: <578707.c6396847570@nixpkgs.nixlore.dev>
In-Reply-To: <578707@nixpkgs.nixlore.dev>
References: <578707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578707#issuecomment-6396847570
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`710407f`](https://github.com/Defelo/nixpkgs-review-gha/commit/710407fbaaed51d3233a28a8358434bad7e60d43))

Command: `nixpkgs-review pr 578707`
Commit: [`4ee497970a3f79eba7993e52f9e482befb7b9c3a`](https://github.com/NixOS/nixpkgs/commit/4ee497970a3f79eba7993e52f9e482befb7b9c3a) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/4ee497970a3f79eba7993e52f9e482befb7b9c3a..pull/578707/head))
Merge: [`d0b37b19410f1f5a25544b608c67744c583b3c33`](https://github.com/NixOS/nixpkgs/commit/d0b37b19410f1f5a25544b608c67744c583b3c33)

Triggered by @fabaff (116184)
Logs: https://github.com/fabaff/nixpkgs-review-gha/actions/runs/40183111758/attempts/1

---
### `x86_64-linux`
:x: 2 packages failed to build:

- python313Packages.sunpy
- python314Packages.sunpy
:white_check_mark: 10 packages built:

- python313Packages.gwcs
- python313Packages.reproject
- python313Packages.aplpy
- python313Packages.spectral-cube
- python314Packages.gwcs
- python314Packages.aplpy
- python314Packages.reproject
- python314Packages.spectral-cube
- python314Packages.pvextractor
- python313Packages.pvextractor

---
### `aarch64-linux`
:x: 2 packages failed to build:

- python313Packages.sunpy
- python314Packages.sunpy
:white_check_mark: 10 packages built:

- python313Packages.gwcs
- python313Packages.reproject
- python313Packages.aplpy
- python313Packages.spectral-cube
- python313Packages.pvextractor
- python314Packages.gwcs
- python314Packages.aplpy
- python314Packages.reproject
- python314Packages.spectral-cube
- python314Packages.pvextractor

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin` (sandbox = relaxed)
:x: 4 packages failed to build:

- python313Packages.pvextractor
- python313Packages.sunpy
- python314Packages.pvextractor
- python314Packages.sunpy
:white_check_mark: 8 packages built:

- python313Packages.aplpy
- python313Packages.gwcs
- python313Packages.reproject
- python313Packages.spectral-cube
- python314Packages.aplpy
- python314Packages.gwcs
- python314Packages.reproject
- python314Packages.spectral-cube
