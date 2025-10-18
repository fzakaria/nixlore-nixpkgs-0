From: "andrewzah" <andrewzah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] shark: fix build with cmake-4
Date: Sat, 18 Oct 2025 17:24:56 +0000
Message-ID: <453157.c3418678383@nixpkgs.nixlore.dev>
In-Reply-To: <453157@nixpkgs.nixlore.dev>
References: <453157@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453157#issuecomment-3418678383
X-GitHub-Login: andrewzah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 453157`
Commit: [`2c3348d7f44875b7e06032651ea575806745d044`](https://github.com/NixOS/nixpkgs/commit/2c3348d7f44875b7e06032651ea575806745d044) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/2c3348d7f44875b7e06032651ea575806745d044..pull/453157/head))
Merge: [`ab4b3a48d4e5e8f610d5a0e13ca1c6bac1a4d1d4`](https://github.com/NixOS/nixpkgs/commit/ab4b3a48d4e5e8f610d5a0e13ca1c6bac1a4d1d4)

Logs: https://github.com/andrewzah/nixpkgs-review-gha/actions/runs/18617777377

---
### `x86_64-linux`

  :x: 5 packages failed to build:

- otb
- python312Packages.pyotb
- python312Packages.pyotb.dist
- python313Packages.pyotb
- python313Packages.pyotb.dist

  :white_check_mark: 1 package built:

- shark

---
### `aarch64-linux`

  :x: 5 packages failed to build:

- otb
- python312Packages.pyotb
- python312Packages.pyotb.dist
- python313Packages.pyotb
- python313Packages.pyotb.dist

  :white_check_mark: 1 package built:

- shark

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- shark

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- shark
