From: "ccicnce113424" <ccicnce113424@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] scx.rustscheds: link only std's rust-src crates, remap rustc paths
Date: Tue, 01 Dec 2026 09:10:20 +0000
Message-ID: <596011.c7306316591@nixpkgs.nixlore.dev>
In-Reply-To: <596011@nixpkgs.nixlore.dev>
References: <596011@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596011#issuecomment-7306316591
X-GitHub-Login: ccicnce113424
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`dfefdaa`](https://github.com/Defelo/nixpkgs-review-gha/commit/dfefdaad33f55bc290131a000e1382bb2806bacf))

Command: `nixpkgs-review pr 596011 --tests`
Commit: [`d30734b82f799732fdc53454b7c27de1e774e64e`](https://github.com/NixOS/nixpkgs/commit/d30734b82f799732fdc53454b7c27de1e774e64e) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/d30734b82f799732fdc53454b7c27de1e774e64e..pull/596011/head))
Merge: [`b337895c88ffbce89d4a650193a3305348fef263`](https://github.com/NixOS/nixpkgs/commit/b337895c88ffbce89d4a650193a3305348fef263)

Logs: https://github.com/ccicnce113424/nixpkgs-review-gha/actions/runs/46608564003/attempts/1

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
