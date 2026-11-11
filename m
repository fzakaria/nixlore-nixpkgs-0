From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] stash: build fix -> pinned buildGoModule to version 1.26
Date: Wed, 11 Nov 2026 14:15:51 +0000
Message-ID: <586418.c6798198863@nixpkgs.nixlore.dev>
In-Reply-To: <586418@nixpkgs.nixlore.dev>
References: <586418@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586418#issuecomment-6798198863
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`272fbe1`](https://github.com/Defelo/nixpkgs-review-gha/commit/272fbe1ae308c5076fed59d02e08627e9e6fd39f))

Command: `nixpkgs-review pr 586418 --tests`
Commit: [`4af585750807679888339638405b4d979c215879`](https://github.com/NixOS/nixpkgs/commit/4af585750807679888339638405b4d979c215879) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/4af585750807679888339638405b4d979c215879..pull/586418/head))
Merge: [`bb43738e75b1992eeaa65a6c94587be232d4b109`](https://github.com/NixOS/nixpkgs/commit/bb43738e75b1992eeaa65a6c94587be232d4b109)

Triggered by @a4blue (1339417)
Logs: https://github.com/a4blue/nixpkgs-review-gha/actions/runs/43034370520/attempts/1

---
### `x86_64-linux`
:white_check_mark: 2 tests built:

- stash.tests.version
- stash.tests.stash
:white_check_mark: 1 package built:

- stash

---
### `aarch64-linux`
:white_check_mark: 1 test built:

- stash.tests.version
:white_check_mark: 1 package built:

- stash
:grey_question: 1 package not supported on this runner:

- stash.tests.stash

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin` (sandbox = true)
:white_check_mark: 1 test built:

- stash.tests.version
:white_check_mark: 1 package built:

- stash
