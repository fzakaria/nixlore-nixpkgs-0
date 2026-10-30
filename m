From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] whisparr_2: 2.0.0.2151 -> 2.2.0-develop.404, build from source
Date: Fri, 30 Oct 2026 02:19:26 +0000
Message-ID: <580770.c6513350543@nixpkgs.nixlore.dev>
In-Reply-To: <580770@nixpkgs.nixlore.dev>
References: <580770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580770#issuecomment-6513350543
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`bfa707b`](https://github.com/Defelo/nixpkgs-review-gha/commit/bfa707b6886559a5de1a37f382be1963e1d22ad8))

Command: `nixpkgs-review pr 580770 --tests -a nixosTests.whisparr_3`
Commit: [`0c0a891e128e0966baf6fa69281a285bc974e995`](https://github.com/NixOS/nixpkgs/commit/0c0a891e128e0966baf6fa69281a285bc974e995) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/0c0a891e128e0966baf6fa69281a285bc974e995..pull/580770/head))
Merge: [`8a81cb2c4bd16ef06d91472c52c6dfaedb894fc1`](https://github.com/NixOS/nixpkgs/commit/8a81cb2c4bd16ef06d91472c52c6dfaedb894fc1)

Triggered by @connor-grady (50903811)
Logs: https://github.com/connor-grady/nixpkgs-review-gha/actions/runs/40989932787/attempts/1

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
