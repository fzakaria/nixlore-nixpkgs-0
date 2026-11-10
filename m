From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] stash: build fix -> pinned buildGoModule to version 1.26
Date: Tue, 10 Nov 2026 21:54:46 +0000
Message-ID: <586418.c6780289235@nixpkgs.nixlore.dev>
In-Reply-To: <586418@nixpkgs.nixlore.dev>
References: <586418@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586418#issuecomment-6780289235
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`272fbe1`](https://github.com/Defelo/nixpkgs-review-gha/commit/272fbe1ae308c5076fed59d02e08627e9e6fd39f))

Command: `nixpkgs-review pr 586418 --tests`
Commit: [`e395a60fd9fc99d6c59cc8fee97c85972622813f`](https://github.com/NixOS/nixpkgs/commit/e395a60fd9fc99d6c59cc8fee97c85972622813f) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/e395a60fd9fc99d6c59cc8fee97c85972622813f..pull/586418/head))
Merge: [`8b302a6d19ecebbf2ed2665e12159f8b5722d567`](https://github.com/NixOS/nixpkgs/commit/8b302a6d19ecebbf2ed2665e12159f8b5722d567)

Triggered by @a4blue (1339417)
Logs: https://github.com/a4blue/nixpkgs-review-gha/actions/runs/42907893460/attempts/1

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
