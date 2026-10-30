From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] whisparr_2: 2.0.0.2151 -> 2.2.0-develop.404, build from source
Date: Fri, 30 Oct 2026 01:48:54 +0000
Message-ID: <580770.c6512948719@nixpkgs.nixlore.dev>
In-Reply-To: <580770@nixpkgs.nixlore.dev>
References: <580770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580770#issuecomment-6512948719
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`bfa707b`](https://github.com/Defelo/nixpkgs-review-gha/commit/bfa707b6886559a5de1a37f382be1963e1d22ad8))

Command: `nixpkgs-review pr 580770 --tests -a nixosTests.whisparr_3`
Commit: [`ab5dc723f52fbe10c9b2a64f3815e8ce86cb160e`](https://github.com/NixOS/nixpkgs/commit/ab5dc723f52fbe10c9b2a64f3815e8ce86cb160e) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/ab5dc723f52fbe10c9b2a64f3815e8ce86cb160e..pull/580770/head))
Merge: [`4e90ef4e679bc536211f791b381f5d6ffc9953eb`](https://github.com/NixOS/nixpkgs/commit/4e90ef4e679bc536211f791b381f5d6ffc9953eb)

Triggered by @connor-grady (50903811)
Logs: https://github.com/connor-grady/nixpkgs-review-gha/actions/runs/40987418684/attempts/1

---
### `x86_64-linux`
:white_check_mark: 2 tests built:

- whisparr.tests.whisparr_2 (whisparr_2.tests.whisparr_2)
- nixosTests.whisparr_3
:white_check_mark: 1 package built:

- whisparr (whisparr_2)

---
### `aarch64-linux`
:x: 1 package failed to build:

- whisparr (whisparr_2)
:grey_question: 2 packages not supported on this runner:

- whisparr.tests.whisparr_2 (whisparr_2.tests.whisparr_2)
- nixosTests.whisparr_3

---
### `aarch64-darwin` (sandbox = relaxed)
:x: 1 package failed to build:

- whisparr (whisparr_2)
:grey_question: 2 packages not supported on this runner:

- nixosTests.whisparr_3
- whisparr.tests.whisparr_2 (whisparr_2.tests.whisparr_2)
