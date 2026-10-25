From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xrootd: disable FUSE before upstream bumps to FUSE 3
Date: Sun, 25 Oct 2026 18:16:12 +0000
Message-ID: <578924.c6401342543@nixpkgs.nixlore.dev>
In-Reply-To: <578924@nixpkgs.nixlore.dev>
References: <578924@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578924#issuecomment-6401342543
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b0ab82d`](https://github.com/Defelo/nixpkgs-review-gha/commit/b0ab82d778a1d560a28162740e63d23dad3e546c))

Command: `nixpkgs-review pr 578924 -pxrootd -ppython313Packages.xrootd -ppython314Packages.xrootd -axrootd.tests`
Commit: [`b708df7d667e3ae28d7564357bd134a96ca04bb1`](https://github.com/NixOS/nixpkgs/commit/b708df7d667e3ae28d7564357bd134a96ca04bb1) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/b708df7d667e3ae28d7564357bd134a96ca04bb1..pull/578924/head))
Merge: [`c839f06cc87be5000509d643d06d54e92a6e05f3`](https://github.com/NixOS/nixpkgs/commit/c839f06cc87be5000509d643d06d54e92a6e05f3)

Triggered by @ShamrockLee (44064051)
Logs: https://github.com/ShamrockLee/nixpkgs-review-gha/actions/runs/40219954155/attempts/1

---
### `x86_64-linux`
:white_check_mark: 4 packages built:

- python313Packages.xrootd
- python314Packages.xrootd
- xrootd
- xrootd.tests.test-xrdcp

---
### `aarch64-linux`
:white_check_mark: 4 packages built:

- python313Packages.xrootd
- python314Packages.xrootd
- xrootd
- xrootd.tests.test-xrdcp

---
### `aarch64-darwin` (sandbox = relaxed)
:white_check_mark: 4 packages built:

- python313Packages.xrootd
- python314Packages.xrootd
- xrootd
- xrootd.tests.test-xrdcp
