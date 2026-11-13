From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] whisparr_3: fix build on darwin
Date: Fri, 13 Nov 2026 08:55:33 +0000
Message-ID: <587559.c6848473911@nixpkgs.nixlore.dev>
In-Reply-To: <587559@nixpkgs.nixlore.dev>
References: <587559@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587559#issuecomment-6848473911
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`272fbe1`](https://github.com/Defelo/nixpkgs-review-gha/commit/272fbe1ae308c5076fed59d02e08627e9e6fd39f))

Command: `nixpkgs-review pr 587559 --tests`
Commit: [`daa871af0e5dd9e608900ae997ab9b48252480a6`](https://github.com/NixOS/nixpkgs/commit/daa871af0e5dd9e608900ae997ab9b48252480a6) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/daa871af0e5dd9e608900ae997ab9b48252480a6..pull/587559/head))
Merge: [`a7c67975e576ce49693fa0335fc34f742e373240`](https://github.com/NixOS/nixpkgs/commit/a7c67975e576ce49693fa0335fc34f742e373240)

Triggered by @connor-grady (50903811)
Logs: https://github.com/connor-grady/nixpkgs-review-gha/actions/runs/43395603332/attempts/1

---
### `x86_64-linux`
:white_check_mark: 1 test built:

- whisparr_3.tests.whisparr_3
:white_check_mark: 1 package built:

- whisparr_3

---
### `aarch64-linux`
:white_check_mark: 1 package built:

- whisparr_3
:grey_question: 1 package not supported on this runner:

- whisparr_3.tests.whisparr_3

---
### `aarch64-darwin` (sandbox = relaxed)
:white_check_mark: 1 package built:

- whisparr_3
:grey_question: 1 package not supported on this runner:

- whisparr_3.tests.whisparr_3
