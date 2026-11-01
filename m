From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] various: fix darwin builds and unbreak (2/4)
Date: Sun, 01 Nov 2026 23:26:29 +0000
Message-ID: <581956.c6565476585@nixpkgs.nixlore.dev>
In-Reply-To: <581956@nixpkgs.nixlore.dev>
References: <581956@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581956#issuecomment-6565476585
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`710407f`](https://github.com/Defelo/nixpkgs-review-gha/commit/710407fbaaed51d3233a28a8358434bad7e60d43))

Command: `nixpkgs-review pr 581956`
Commit: [`29cf888de499f747694c1c23a7cf91aec7c492f5`](https://github.com/NixOS/nixpkgs/commit/29cf888de499f747694c1c23a7cf91aec7c492f5) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/29cf888de499f747694c1c23a7cf91aec7c492f5..pull/581956/head))
Merge: [`379efd2f309236534a0e6e742aa7c388a41b6412`](https://github.com/NixOS/nixpkgs/commit/379efd2f309236534a0e6e742aa7c388a41b6412)

Triggered by @thetayloredman (26350849)
Logs: https://github.com/thetayloredman/nixpkgs-review-gha/actions/runs/41360923809/attempts/1

---
### `x86_64-linux`
:white_check_mark: *No rebuilds*

---
### `aarch64-linux`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin` (sandbox = true)
:x: 1 package failed to build:

- cod
:white_check_mark: 8 packages built:

- conceal
- coturn
- dnsmonster
- fjo
- jsign
- livedl
- mole
- rsop
