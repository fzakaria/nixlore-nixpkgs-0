From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] whisparr_2: 2.2.0-develop.404 -> 2.3.0-release.455
Date: Fri, 20 Nov 2026 22:39:53 +0000
Message-ID: <590985.c7052355552@nixpkgs.nixlore.dev>
In-Reply-To: <590985@nixpkgs.nixlore.dev>
References: <590985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590985#issuecomment-7052355552
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`ba6f2de`](https://github.com/Defelo/nixpkgs-review-gha/commit/ba6f2de8683b9bfbe57461a51fc78a82798ca1f8))

Command: `nixpkgs-review pr 590985 --tests`
Commit: [`53c8e746c8bac8db5a3bb166316051bf0899afb4`](https://github.com/NixOS/nixpkgs/commit/53c8e746c8bac8db5a3bb166316051bf0899afb4) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/53c8e746c8bac8db5a3bb166316051bf0899afb4..pull/590985/head))
Merge: [`020095b2821e2b740dce05588b9c72f8230a89f8`](https://github.com/NixOS/nixpkgs/commit/020095b2821e2b740dce05588b9c72f8230a89f8)

Triggered by @connor-grady (50903811)
Logs: https://github.com/connor-grady/nixpkgs-review-gha/actions/runs/44811639095/attempts/1

---
### `x86_64-linux`
:white_check_mark: 1 test built:

- whisparr.tests.whisparr_2 (whisparr_2.tests.whisparr_2)
:white_check_mark: 1 package built:

- whisparr (whisparr_2)

---
### `aarch64-linux`
:white_check_mark: 1 package built:

- whisparr (whisparr_2)
:grey_question: 1 package not supported on this runner:

- whisparr.tests.whisparr_2 (whisparr_2.tests.whisparr_2)

---
### `aarch64-darwin` (sandbox = relaxed)
:x: 1 package still failing to build (also failed on master):

- whisparr (whisparr_2)
:grey_question: 1 package not supported on this runner:

- whisparr.tests.whisparr_2 (whisparr_2.tests.whisparr_2)
