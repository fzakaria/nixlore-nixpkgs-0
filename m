From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] upbound: 0.40.3 -> 0.56.0, upbound-main: 0.41.0-0.rc.0.152.g4da0ccab -> 0.57.0-9-g82577d52
Date: Tue, 10 Nov 2026 07:31:06 +0000
Message-ID: <585961.c6761684128@nixpkgs.nixlore.dev>
In-Reply-To: <585961@nixpkgs.nixlore.dev>
References: <585961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585961#issuecomment-6761684128
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`272fbe1`](https://github.com/Defelo/nixpkgs-review-gha/commit/272fbe1ae308c5076fed59d02e08627e9e6fd39f))

Command: `nixpkgs-review pr 585961 --tests`
Commit: [`1ff8432a14876e695f4d989b575ecd5f98f22d29`](https://github.com/NixOS/nixpkgs/commit/1ff8432a14876e695f4d989b575ecd5f98f22d29) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/1ff8432a14876e695f4d989b575ecd5f98f22d29..pull/585961/head))
Merge: [`1873d6b6f442be10ed1d6216c44698bb1d17bf03`](https://github.com/NixOS/nixpkgs/commit/1873d6b6f442be10ed1d6216c44698bb1d17bf03)

Triggered by @savyajha (3996019)
Logs: https://github.com/savyajha/nixpkgs-review-gha/actions/runs/42775095822/attempts/1

---
### `x86_64-linux`
:fast_forward: 1 package blacklisted:

- tests.nixos-functions.nixos-test
:x: 1 package failed to build:

- nixpkgs-manual.tests.manpage-urls
:white_check_mark: 3 packages built:

- nixpkgs-manual
- upbound
- upbound-main

---
### `aarch64-linux`
:fast_forward: 1 package blacklisted:

- tests.nixos-functions.nixos-test
:x: 1 package failed to build:

- nixpkgs-manual.tests.manpage-urls
:white_check_mark: 3 packages built:

- nixpkgs-manual
- upbound
- upbound-main

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin` (sandbox = relaxed)
:x: 1 package failed to build:

- nixpkgs-manual.tests.manpage-urls
:white_check_mark: 3 packages built:

- nixpkgs-manual
- upbound
- upbound-main
