From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sing-box: 1.14.7 -> 1.14.8
Date: Mon, 07 Dec 2026 03:16:29 +0000
Message-ID: <598244.c7470626015@nixpkgs.nixlore.dev>
In-Reply-To: <598244@nixpkgs.nixlore.dev>
References: <598244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598244#issuecomment-7470626015
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`dfefdaa`](https://github.com/Defelo/nixpkgs-review-gha/commit/dfefdaad33f55bc290131a000e1382bb2806bacf))

Command: `nixpkgs-review pr 598244 --tests`
Commit: [`4c392af95ee8b6ac799cc9faf8ab60ea2827b45a`](https://github.com/NixOS/nixpkgs/commit/4c392af95ee8b6ac799cc9faf8ab60ea2827b45a) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/4c392af95ee8b6ac799cc9faf8ab60ea2827b45a..pull/598244/head))
Merge: [`0fd827b10535f011a41d1c39237d723594855eba`](https://github.com/NixOS/nixpkgs/commit/0fd827b10535f011a41d1c39237d723594855eba)

Triggered by @Prince213 (25235514)
Logs: https://github.com/Prince213/nixpkgs-review-gha/actions/runs/47739868592/attempts/1

---
### `x86_64-linux`
:white_check_mark: 1 test built:

- sing-box.tests.sing-box
:white_check_mark: 1 package built:

- sing-box

---
### `aarch64-linux`
:white_check_mark: 1 package built:

- sing-box
:grey_question: 1 package not supported on this runner:

- sing-box.tests.sing-box

---
### `aarch64-darwin` (sandbox = relaxed)
:fast_forward: 1 package marked as broken and skipped:

- sing-box.tests.sing-box
:white_check_mark: 1 package built:

- sing-box
