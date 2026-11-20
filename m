From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] autobrr: 1.90.0 -> 1.91.1, clean up, add connor-grady as maintainer
Date: Fri, 20 Nov 2026 18:52:17 +0000
Message-ID: <590949.c7047937888@nixpkgs.nixlore.dev>
In-Reply-To: <590949@nixpkgs.nixlore.dev>
References: <590949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590949#issuecomment-7047937888
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`ba6f2de`](https://github.com/Defelo/nixpkgs-review-gha/commit/ba6f2de8683b9bfbe57461a51fc78a82798ca1f8))

Command: `nixpkgs-review pr 590949 --tests`
Commit: [`b77bf24161a110a5cc5b93d7b59be9bff42677bb`](https://github.com/NixOS/nixpkgs/commit/b77bf24161a110a5cc5b93d7b59be9bff42677bb) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/b77bf24161a110a5cc5b93d7b59be9bff42677bb..pull/590949/head))
Merge: [`98b93739d9b3df5e624eee59992704f841fb9ffc`](https://github.com/NixOS/nixpkgs/commit/98b93739d9b3df5e624eee59992704f841fb9ffc)

Triggered by @connor-grady (50903811)
Logs: https://github.com/connor-grady/nixpkgs-review-gha/actions/runs/44794633794/attempts/1

---
### `x86_64-linux`
:white_check_mark: 1 test built:

- autobrr.tests.autobrr
:white_check_mark: 1 package built:

- autobrr

---
### `aarch64-linux`
:white_check_mark: 1 package built:

- autobrr
:grey_question: 1 package not supported on this runner:

- autobrr.tests.autobrr

---
### `aarch64-darwin` (sandbox = relaxed)
:x: 1 package failed to build:

- autobrr
:grey_question: 1 package not supported on this runner:

- autobrr.tests.autobrr
