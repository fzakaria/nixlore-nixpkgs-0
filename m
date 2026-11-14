From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] awscli: deprecate and mark for removal in 27.05
Date: Sat, 14 Nov 2026 14:52:43 +0000
Message-ID: <583585.c6879185742@nixpkgs.nixlore.dev>
In-Reply-To: <583585@nixpkgs.nixlore.dev>
References: <583585@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583585#issuecomment-6879185742
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`272fbe1`](https://github.com/Defelo/nixpkgs-review-gha/commit/272fbe1ae308c5076fed59d02e08627e9e6fd39f))

Command: `nixpkgs-review pr 583585 --tests`
Commit: [`0471d7120f8a69fdd9f662af13ca87b337eb36dd`](https://github.com/NixOS/nixpkgs/commit/0471d7120f8a69fdd9f662af13ca87b337eb36dd) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/0471d7120f8a69fdd9f662af13ca87b337eb36dd..pull/583585/head))
Merge: [`d19bb1eff379e41d6c3b08d230a5dad9427907f1`](https://github.com/NixOS/nixpkgs/commit/d19bb1eff379e41d6c3b08d230a5dad9427907f1)

Triggered by @anthonyroussel (220084)
Logs: https://github.com/anthonyroussel/nixpkgs-review-gha/actions/runs/43606856660/attempts/1

---
### `x86_64-linux`
:fast_forward: 1 package blacklisted:

- tests.nixos-functions.nixos-test
:white_check_mark: 1 test built:

- nixpkgs-manual.tests.manpage-urls
:white_check_mark: 2 packages built:

- iceshelf
- nixpkgs-manual

---
### `aarch64-linux`
:fast_forward: 1 package blacklisted:

- tests.nixos-functions.nixos-test
:white_check_mark: 1 test built:

- nixpkgs-manual.tests.manpage-urls
:white_check_mark: 2 packages built:

- iceshelf
- nixpkgs-manual

---
### `aarch64-darwin` (sandbox = relaxed)
:white_check_mark: 1 test built:

- nixpkgs-manual.tests.manpage-urls
:white_check_mark: 2 packages built:

- iceshelf
- nixpkgs-manual
