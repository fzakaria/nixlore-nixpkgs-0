From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cloud-init: fix writing ssh host key to console
Date: Sat, 10 Oct 2026 07:14:00 +0000
Message-ID: <570654.c6095012443@nixpkgs.nixlore.dev>
In-Reply-To: <570654@nixpkgs.nixlore.dev>
References: <570654@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570654#issuecomment-6095012443
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`8d5c5bd`](https://github.com/Defelo/nixpkgs-review-gha/commit/8d5c5bd327a182770c4c97f91d7e5c36455803d4))

Command: `nixpkgs-review pr 570654 -p cloud-init -p nixosTests.cloud-init`
Commit: [`3f5843fff504f0f7a23cafdffd7408966e7d2d8e`](https://github.com/NixOS/nixpkgs/commit/3f5843fff504f0f7a23cafdffd7408966e7d2d8e) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/3f5843fff504f0f7a23cafdffd7408966e7d2d8e..pull/570654/head))
Merge: [`e27e34c327ae574e32497394f747b9ce4f44587a`](https://github.com/NixOS/nixpkgs/commit/e27e34c327ae574e32497394f747b9ce4f44587a)

Triggered by @Prince213 (25235514)
Logs: https://github.com/Prince213/nixpkgs-review-gha/actions/runs/38033387430/attempts/1

---
### `x86_64-linux`
:white_check_mark: 1 test built:

- nixosTests.cloud-init
:white_check_mark: 1 package built:

- cloud-init

---
### `aarch64-linux`
:white_check_mark: 1 package built:

- cloud-init
:grey_question: 1 package not supported on this runner:

- nixosTests.cloud-init

---
### `aarch64-darwin` (sandbox = relaxed)
:grey_question: 1 package not supported on this runner:

- nixosTests.cloud-init
