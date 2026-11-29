From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] squeekboard: Use non-fragile patch
Date: Sun, 29 Nov 2026 15:06:56 +0000
Message-ID: <595068.c7257831704@nixpkgs.nixlore.dev>
In-Reply-To: <595068@nixpkgs.nixlore.dev>
References: <595068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595068#issuecomment-7257831704
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`dfefdaa`](https://github.com/Defelo/nixpkgs-review-gha/commit/dfefdaad33f55bc290131a000e1382bb2806bacf))

Command: `nixpkgs-review pr 595068 --tests`
Commit: [`35d4eea008899f62b00418d98a4c9b0ec2aab2ae`](https://github.com/NixOS/nixpkgs/commit/35d4eea008899f62b00418d98a4c9b0ec2aab2ae) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/35d4eea008899f62b00418d98a4c9b0ec2aab2ae..pull/595068/head))
Merge: [`2170184b3184206b7432f1b04c6e0d9cd370eeeb`](https://github.com/NixOS/nixpkgs/commit/2170184b3184206b7432f1b04c6e0d9cd370eeeb)

Triggered by @Prince213 (25235514)
Logs: https://github.com/Prince213/nixpkgs-review-gha/actions/runs/46276233683/attempts/1

---
### `x86_64-linux`
:x: 1 package failed to build:

- squeekboard
:white_check_mark: 1 test built:

- squeekboard.tests.phosh

---
### `aarch64-linux`
:x: 1 package failed to build:

- squeekboard
:white_check_mark: 1 test built:

- squeekboard.tests.phosh

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
