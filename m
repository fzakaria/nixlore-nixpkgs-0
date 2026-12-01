From: "ccicnce113424" <ccicnce113424@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] scx.rustscheds: link only std's rust-src crates, remap rustc paths
Date: Tue, 01 Dec 2026 10:51:24 +0000
Message-ID: <596011.c7308825363@nixpkgs.nixlore.dev>
In-Reply-To: <596011@nixpkgs.nixlore.dev>
References: <596011@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596011#issuecomment-7308825363
X-GitHub-Login: ccicnce113424
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`dfefdaa`](https://github.com/Defelo/nixpkgs-review-gha/commit/dfefdaad33f55bc290131a000e1382bb2806bacf))

Command: `nixpkgs-review pr 596011 --tests`
Commit: [`50830c1e861464cf8a7a7f837de3d7faf0d59f4b`](https://github.com/NixOS/nixpkgs/commit/50830c1e861464cf8a7a7f837de3d7faf0d59f4b) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/50830c1e861464cf8a7a7f837de3d7faf0d59f4b..pull/596011/head))
Merge: [`3c7b9ca43032ccae281b9da69e45e232f6fd33fc`](https://github.com/NixOS/nixpkgs/commit/3c7b9ca43032ccae281b9da69e45e232f6fd33fc)

Logs: https://github.com/ccicnce113424/nixpkgs-review-gha/actions/runs/46626332295/attempts/1

---
### `x86_64-linux`

  :white_check_mark: 1 test built:

- scx.rustscheds.tests.basic

  :white_check_mark: 2 packages built:

- scx.full
- scx.rustscheds

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- scx.rustscheds
- scx.full

  :grey_question: 1 package not supported on this runner:

- scx.rustscheds.tests.basic
