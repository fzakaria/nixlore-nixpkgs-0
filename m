From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] various: fix darwin builds and unbreak (3/4)
Date: Sun, 01 Nov 2026 23:37:57 +0000
Message-ID: <581957.c6565601187@nixpkgs.nixlore.dev>
In-Reply-To: <581957@nixpkgs.nixlore.dev>
References: <581957@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581957#issuecomment-6565601187
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`710407f`](https://github.com/Defelo/nixpkgs-review-gha/commit/710407fbaaed51d3233a28a8358434bad7e60d43))

Command: `nixpkgs-review pr 581957`
Commit: [`77817ffddc110dc3e5ff3c0f8378c07aaf2236e9`](https://github.com/NixOS/nixpkgs/commit/77817ffddc110dc3e5ff3c0f8378c07aaf2236e9) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/77817ffddc110dc3e5ff3c0f8378c07aaf2236e9..pull/581957/head))
Merge: [`1b0338be0778a1072a8447bd4e07b6bc0943c4ff`](https://github.com/NixOS/nixpkgs/commit/1b0338be0778a1072a8447bd4e07b6bc0943c4ff)

Triggered by @thetayloredman (26350849)
Logs: https://github.com/thetayloredman/nixpkgs-review-gha/actions/runs/41360939325/attempts/1

---
### `x86_64-linux`
:white_check_mark: *No rebuilds*

---
### `aarch64-linux`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin` (sandbox = true)
:white_check_mark: 9 packages built:

- element
- enigma
- evebox
- flitter
- git-chain
- git-instafix
- gittyup
- grit
- klog-rs
