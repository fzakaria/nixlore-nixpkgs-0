From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] llama-swap: 224 -> 240; nixos/llama-swap: share model cache with llama-cpp
Date: Tue, 21 Jul 2026 13:01:37 +0000
Message-ID: <541027.c5034360324@nixpkgs.nixlore.dev>
In-Reply-To: <541027@nixpkgs.nixlore.dev>
References: <541027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541027#issuecomment-5034360324
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`25f82fc`](https://github.com/Defelo/nixpkgs-review-gha/commit/25f82fc95ba922d5f59e31796567a510b87d7682))

Command: `nixpkgs-review pr 541027`
Commit: [`be9a23a3b2db45bc04d457505b1a1a8615f1fc1c`](https://github.com/NixOS/nixpkgs/commit/be9a23a3b2db45bc04d457505b1a1a8615f1fc1c) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/be9a23a3b2db45bc04d457505b1a1a8615f1fc1c..pull/541027/head))
Merge: [`3ed5ee4b9f782242a197098077b65805e377dd85`](https://github.com/NixOS/nixpkgs/commit/3ed5ee4b9f782242a197098077b65805e377dd85)

Triggered by @06kellyjac (9866621)
Logs: https://github.com/06kellyjac/nixpkgs-review-gha/actions/runs/29832004098/attempts/1

---
### `x86_64-linux`
:fast_forward: 2 packages blacklisted:

- nixos-install-tools
- tests.nixos-functions.nixos-test
:white_check_mark: 2 packages built:

- llama-swap
- llama-swap-minimal

---
### `aarch64-linux`
:fast_forward: 2 packages blacklisted:

- nixos-install-tools
- tests.nixos-functions.nixos-test
:white_check_mark: 2 packages built:

- llama-swap
- llama-swap-minimal

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin` (sandbox = relaxed)
:white_check_mark: 2 packages built:

- llama-swap
- llama-swap-minimal
