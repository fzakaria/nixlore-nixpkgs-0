From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] deadbeef: remove gtk2, cleanup
Date: Sun, 12 Oct 2025 14:01:43 +0000
Message-ID: <451307.c3394484884@nixpkgs.nixlore.dev>
In-Reply-To: <451307@nixpkgs.nixlore.dev>
References: <451307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451307#issuecomment-3394484884
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 451307`
Commit: [`0474967e0ef56bef6fc9ce8cddc61fb97628d48b`](https://github.com/NixOS/nixpkgs/commit/0474967e0ef56bef6fc9ce8cddc61fb97628d48b) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/0474967e0ef56bef6fc9ce8cddc61fb97628d48b..pull/451307/head))
Merge: [`3e4f8e77f1fe4d14d4370191091edd10301f10b3`](https://github.com/NixOS/nixpkgs/commit/3e4f8e77f1fe4d14d4370191091edd10301f10b3)

Logs: https://github.com/Sigmanificient/nixpkgs-review-gha/actions/runs/18444714216

---
### `x86_64-linux`

  :fast_forward: 1 package blacklisted:

- tests.nixos-functions.nixos-test

  :white_check_mark: 3 packages built:

- deadbeef
- deadbeef-with-plugins
- nixpkgs-manual

---
### `aarch64-linux`

  :fast_forward: 1 package blacklisted:

- tests.nixos-functions.nixos-test

  :white_check_mark: 1 package built:

- nixpkgs-manual

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- nixpkgs-manual

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- nixpkgs-manual
