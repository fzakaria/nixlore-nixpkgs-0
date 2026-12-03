From: "ccicnce113424" <ccicnce113424@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] scx.rustscheds: link only std's rust-src crates, remap rustc paths
Date: Thu, 03 Dec 2026 15:09:46 +0000
Message-ID: <596011.c7382668795@nixpkgs.nixlore.dev>
In-Reply-To: <596011@nixpkgs.nixlore.dev>
References: <596011@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596011#issuecomment-7382668795
X-GitHub-Login: ccicnce113424
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`dfefdaa`](https://github.com/Defelo/nixpkgs-review-gha/commit/dfefdaad33f55bc290131a000e1382bb2806bacf))

Command: `nixpkgs-review pr 596011 --tests`
Commit: [`d230bdc958e91052552c343185b09164285cd19f`](https://github.com/NixOS/nixpkgs/commit/d230bdc958e91052552c343185b09164285cd19f) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/d230bdc958e91052552c343185b09164285cd19f..pull/596011/head))
Merge: [`5256a3082a3a4bf8b9067cdd6b8c383e6b70c1a5`](https://github.com/NixOS/nixpkgs/commit/5256a3082a3a4bf8b9067cdd6b8c383e6b70c1a5)

Logs: https://github.com/ccicnce113424/nixpkgs-review-gha/actions/runs/47128887072/attempts/1

---
### `x86_64-linux`

  :white_check_mark: 1 test built:

- scx.rustscheds.tests.basic

  :white_check_mark: 2 packages built:

- scx.rustscheds
- scx.full

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- scx.rustscheds
- scx.full

  :grey_question: 1 package not supported on this runner:

- scx.rustscheds.tests.basic
