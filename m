From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] [26.05] bazarr: 1.6.0 -> 1.6.2, patch CVE-2026-130156 and GHSA-cf4p-fcvr-78pp
Date: Fri, 20 Nov 2026 17:56:29 +0000
Message-ID: <590938.c7046773715@nixpkgs.nixlore.dev>
In-Reply-To: <590938@nixpkgs.nixlore.dev>
References: <590938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590938#issuecomment-7046773715
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`ba6f2de`](https://github.com/Defelo/nixpkgs-review-gha/commit/ba6f2de8683b9bfbe57461a51fc78a82798ca1f8))

Command: `nixpkgs-review pr 590938 --tests`
Commit: [`f5dd7c674a6e0bc982cca869818ca2d0f05cd560`](https://github.com/NixOS/nixpkgs/commit/f5dd7c674a6e0bc982cca869818ca2d0f05cd560) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/f5dd7c674a6e0bc982cca869818ca2d0f05cd560..pull/590938/head))
Merge: [`768d5aba833d04e0db93916f1405ee5ee3b64a18`](https://github.com/NixOS/nixpkgs/commit/768d5aba833d04e0db93916f1405ee5ee3b64a18)

Triggered by @connor-grady (50903811)
Logs: https://github.com/connor-grady/nixpkgs-review-gha/actions/runs/44786968238/attempts/1

---
### `x86_64-linux`
:white_check_mark: 1 test built:

- bazarr.tests.smoke-test
:white_check_mark: 1 package built:

- bazarr

---
### `aarch64-linux`
:white_check_mark: 1 package built:

- bazarr
:grey_question: 1 package not supported on this runner:

- bazarr.tests.smoke-test

---
### `aarch64-darwin` (sandbox = relaxed)
:white_check_mark: 1 package built:

- bazarr
:grey_question: 1 package not supported on this runner:

- bazarr.tests.smoke-test
