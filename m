From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.pyocr: disable cuneiform support, cuneiform: fix CMake 4 build and soft-deprecate
Date: Sun, 05 Oct 2025 20:17:14 +0000
Message-ID: <448868.c3369300198@nixpkgs.nixlore.dev>
In-Reply-To: <448868@nixpkgs.nixlore.dev>
References: <448868@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448868#issuecomment-3369300198
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 448868`
Commit: [`e58353399bcbc966379f4e59f87f191ed65d7d7c`](https://github.com/NixOS/nixpkgs/commit/e58353399bcbc966379f4e59f87f191ed65d7d7c) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/e58353399bcbc966379f4e59f87f191ed65d7d7c..pull/448868/head))
Merge: [`da711911c8a981b587fa436a0384f9c6bbd16701`](https://github.com/NixOS/nixpkgs/commit/da711911c8a981b587fa436a0384f9c6bbd16701)

Logs: https://github.com/Sigmanificient/nixpkgs-review-gha/actions/runs/18260976539

---
### `x86_64-linux`

  :fast_forward: 1 package blacklisted:

- tests.nixos-functions.nixos-test

  :white_check_mark: 16 packages built:

- cuneiform
- nixpkgs-manual
- paperwork
- paperwork.dist
- python312Packages.paperwork-backend
- python312Packages.paperwork-backend.dist
- python312Packages.paperwork-shell
- python312Packages.paperwork-shell.dist
- python312Packages.pyocr
- python312Packages.pyocr.dist
- python313Packages.paperwork-backend
- python313Packages.paperwork-backend.dist
- python313Packages.paperwork-shell
- python313Packages.paperwork-shell.dist
- python313Packages.pyocr
- python313Packages.pyocr.dist

---
### `aarch64-linux`

  :fast_forward: 1 package blacklisted:

- tests.nixos-functions.nixos-test

  :white_check_mark: 16 packages built:

- cuneiform
- nixpkgs-manual
- paperwork
- paperwork.dist
- python312Packages.paperwork-backend
- python312Packages.paperwork-backend.dist
- python312Packages.paperwork-shell
- python312Packages.paperwork-shell.dist
- python312Packages.pyocr
- python312Packages.pyocr.dist
- python313Packages.paperwork-backend
- python313Packages.paperwork-backend.dist
- python313Packages.paperwork-shell
- python313Packages.paperwork-shell.dist
- python313Packages.pyocr
- python313Packages.pyocr.dist

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- nixpkgs-manual

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- nixpkgs-manual
