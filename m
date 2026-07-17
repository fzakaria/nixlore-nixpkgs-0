From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] vtk: fix build with gdal-3.13; vtk_9_6: 9.6.0 -> 9.6.2; python3Packages.vtk: drop wslink; vtk: propagate qttools;
Date: Fri, 17 Jul 2026 14:30:59 +0000
Message-ID: <537721.c5004322329@nixpkgs.nixlore.dev>
In-Reply-To: <537721@nixpkgs.nixlore.dev>
References: <537721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537721#issuecomment-5004322329
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`25f82fc`](https://github.com/Defelo/nixpkgs-review-gha/commit/25f82fc95ba922d5f59e31796567a510b87d7682))

Command: `nixpkgs-review pr 537721 -p python3Packages.vtk -p vtk_9_6`
Commit: [`45b0f92837b33825681279bde2f75a168e99058b`](https://github.com/NixOS/nixpkgs/commit/45b0f92837b33825681279bde2f75a168e99058b) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/45b0f92837b33825681279bde2f75a168e99058b..pull/537721/head))
Merge: [`bb84339050fb4ed414553a644c496fa0d4bcad42`](https://github.com/NixOS/nixpkgs/commit/bb84339050fb4ed414553a644c496fa0d4bcad42)

Triggered by @qbisi (84267544)
Logs: https://github.com/qbisi/nixpkgs-review-gha/actions/runs/29576757915/attempts/2

---
### `x86_64-linux`
:x: 1 package failed to build:

- vtk_9_6
:white_check_mark: 1 package built:

- python3Packages.vtk

---
### `aarch64-linux`
:x: 1 package failed to build:

- vtk_9_6
:white_check_mark: 1 package built:

- python3Packages.vtk

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin` (sandbox = relaxed)
:x: 2 packages failed to build:

- python3Packages.vtk
- vtk_9_6
