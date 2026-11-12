From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] stash: build fix -> pinned buildGoModule to version 1.26
Date: Thu, 12 Nov 2026 01:06:54 +0000
Message-ID: <586418.c6811321688@nixpkgs.nixlore.dev>
In-Reply-To: <586418@nixpkgs.nixlore.dev>
References: <586418@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586418#issuecomment-6811321688
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`272fbe1`](https://github.com/Defelo/nixpkgs-review-gha/commit/272fbe1ae308c5076fed59d02e08627e9e6fd39f))

Command: `nixpkgs-review pr 586418 --tests`
Commit: [`d90390cc12fa5b185cfd3cd69b65eeec0f8c7b63`](https://github.com/NixOS/nixpkgs/commit/d90390cc12fa5b185cfd3cd69b65eeec0f8c7b63) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/d90390cc12fa5b185cfd3cd69b65eeec0f8c7b63..pull/586418/head))
Merge: [`69c00a4da6f32b76351ee745bc638dd9c1ad9fbb`](https://github.com/NixOS/nixpkgs/commit/69c00a4da6f32b76351ee745bc638dd9c1ad9fbb)

Triggered by @a4blue (1339417)
Logs: https://github.com/a4blue/nixpkgs-review-gha/actions/runs/43109605863/attempts/1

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
