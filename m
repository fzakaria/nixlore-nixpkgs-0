From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sing-box: 1.14.4 -> 1.14.5
Date: Sat, 28 Nov 2026 07:18:53 +0000
Message-ID: <594074.c7235854336@nixpkgs.nixlore.dev>
In-Reply-To: <594074@nixpkgs.nixlore.dev>
References: <594074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594074#issuecomment-7235854336
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`dfefdaa`](https://github.com/Defelo/nixpkgs-review-gha/commit/dfefdaad33f55bc290131a000e1382bb2806bacf))

Command: `nixpkgs-review pr 594074 --tests`
Commit: [`c17616089189b2e6e6911d646a6a84ba91efc07f`](https://github.com/NixOS/nixpkgs/commit/c17616089189b2e6e6911d646a6a84ba91efc07f) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/c17616089189b2e6e6911d646a6a84ba91efc07f..pull/594074/head))
Merge: [`7bac7bc688e22dde57c6ae7644260f45fced10dc`](https://github.com/NixOS/nixpkgs/commit/7bac7bc688e22dde57c6ae7644260f45fced10dc)

Triggered by @Prince213 (25235514)
Logs: https://github.com/Prince213/nixpkgs-review-gha/actions/runs/46116861397/attempts/1

---
### `x86_64-linux`
:white_check_mark: 1 test built:

- sing-box.tests.sing-box
:white_check_mark: 2 packages built:

- cronet-go
- sing-box

---
### `aarch64-linux`
:white_check_mark: 2 packages built:

- cronet-go
- sing-box
:grey_question: 1 package not supported on this runner:

- sing-box.tests.sing-box

---
### `aarch64-darwin` (sandbox = false)
:fast_forward: 1 package marked as broken and skipped:

- sing-box.tests.sing-box
:white_check_mark: 2 packages built:

- cronet-go
- sing-box
