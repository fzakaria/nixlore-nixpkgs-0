From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.{pycsdr,pydigiham}: fix build with GCC 16
Date: Sun, 08 Nov 2026 13:05:09 +0000
Message-ID: <584938.c6721852502@nixpkgs.nixlore.dev>
In-Reply-To: <584938@nixpkgs.nixlore.dev>
References: <584938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584938#issuecomment-6721852502
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`56d60b8`](https://github.com/Defelo/nixpkgs-review-gha/commit/56d60b811158e3222c0a234ea84bc671fe3ad56c))

Command: `nixpkgs-review pr 584938`
Commit: [`a85d4b0c92af690b2c9bf355dcaf51a742dda9f2`](https://github.com/NixOS/nixpkgs/commit/a85d4b0c92af690b2c9bf355dcaf51a742dda9f2) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/a85d4b0c92af690b2c9bf355dcaf51a742dda9f2..pull/584938/head))
Merge: [`da24f53318304b7b48592ecaf5a2c5c59bf9f6ed`](https://github.com/NixOS/nixpkgs/commit/da24f53318304b7b48592ecaf5a2c5c59bf9f6ed)

Triggered by @thesn10 (38666407)
Logs: https://github.com/thesn10/nixpkgs-review-gha/actions/runs/42482678091/attempts/1

---
### `x86_64-linux`
:x: 2 packages failed to build:

- python313Packages.pydigiham
- python314Packages.pydigiham
:white_check_mark: 2 packages built:

- python313Packages.pycsdr
- python314Packages.pycsdr

---
### `aarch64-linux`
:x: 2 packages failed to build:

- python313Packages.pydigiham
- python314Packages.pydigiham
:white_check_mark: 2 packages built:

- python314Packages.pycsdr
- python313Packages.pycsdr

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
