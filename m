From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] whisparr_2: 2.0.0.2151 -> 2.2.0-develop.404, build from source
Date: Fri, 30 Oct 2026 21:24:19 +0000
Message-ID: <580770.c6533764984@nixpkgs.nixlore.dev>
In-Reply-To: <580770@nixpkgs.nixlore.dev>
References: <580770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580770#issuecomment-6533764984
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`bfa707b`](https://github.com/Defelo/nixpkgs-review-gha/commit/bfa707b6886559a5de1a37f382be1963e1d22ad8))

Command: `nixpkgs-review pr 580770 --tests -a nixosTests.whisparr_3`
Commit: [`ec22797271bcd665df5f1bf86d413cfe5278491c`](https://github.com/NixOS/nixpkgs/commit/ec22797271bcd665df5f1bf86d413cfe5278491c) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/ec22797271bcd665df5f1bf86d413cfe5278491c..pull/580770/head))
Merge: [`c98fd2e61952944c2940af05985e3d9019d41a98`](https://github.com/NixOS/nixpkgs/commit/c98fd2e61952944c2940af05985e3d9019d41a98)

Triggered by @connor-grady (50903811)
Logs: https://github.com/connor-grady/nixpkgs-review-gha/actions/runs/41129379665/attempts/1

---
### `x86_64-linux`
:white_check_mark: 2 tests built:

- whisparr.tests.whisparr_2 (whisparr_2.tests.whisparr_2)
- nixosTests.whisparr_3
:white_check_mark: 1 package built:

- whisparr (whisparr_2)

---
### `aarch64-linux`
:white_check_mark: 1 package built:

- whisparr (whisparr_2)
:grey_question: 2 packages not supported on this runner:

- nixosTests.whisparr_3
- whisparr.tests.whisparr_2 (whisparr_2.tests.whisparr_2)

---
### `aarch64-darwin` (sandbox = relaxed)
:white_check_mark: 1 package built:

- whisparr (whisparr_2)
:grey_question: 2 packages not supported on this runner:

- nixosTests.whisparr_3
- whisparr.tests.whisparr_2 (whisparr_2.tests.whisparr_2)
