From: "MiniHarinn" <MiniHarinn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.clean-fid: migrate to pyproject
Date: Sun, 07 Jun 2026 08:05:07 +0000
Message-ID: <529051.c4641897340@nixpkgs.nixlore.dev>
In-Reply-To: <529051@nixpkgs.nixlore.dev>
References: <529051@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529051#issuecomment-4641897340
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 529051`
Commit: [`8724b8cd53b3f8ef3e7ed1e5969efb144c9b4195`](https://github.com/NixOS/nixpkgs/commit/8724b8cd53b3f8ef3e7ed1e5969efb144c9b4195) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/8724b8cd53b3f8ef3e7ed1e5969efb144c9b4195..pull/529051/head))
Merge: [`9fe3ee33c403200abc6c30c9452485796dfa188d`](https://github.com/NixOS/nixpkgs/commit/9fe3ee33c403200abc6c30c9452485796dfa188d)

Logs: https://github.com/MiniHarinn/nixpkgs-review-gha/actions/runs/27086644791

---
### `x86_64-linux`

  :white_check_mark: 10 packages built:

- python313Packages.clean-fid
- python313Packages.clean-fid.dist
- python313Packages.k-diffusion
- python313Packages.k-diffusion.dist
- python314Packages.clean-fid
- python314Packages.clean-fid.dist
- python314Packages.k-diffusion
- python314Packages.k-diffusion.dist
- tts
- tts.dist

---
### `aarch64-linux`

  :white_check_mark: 4 packages built:

- python313Packages.clean-fid
- python313Packages.clean-fid.dist
- python314Packages.clean-fid
- python314Packages.clean-fid.dist

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 4 packages built:

- python313Packages.clean-fid
- python313Packages.clean-fid.dist
- python314Packages.clean-fid
- python314Packages.clean-fid.dist

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 4 packages failed to build:

- python313Packages.k-diffusion
- python313Packages.k-diffusion.dist
- tts
- tts.dist

  :white_check_mark: 6 packages built:

- python313Packages.clean-fid
- python313Packages.clean-fid.dist
- python314Packages.clean-fid
- python314Packages.clean-fid.dist
- python314Packages.k-diffusion
- python314Packages.k-diffusion.dist
