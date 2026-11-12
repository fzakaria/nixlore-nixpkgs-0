From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sonic-server: fix build with system zstd and jemalloc
Date: Thu, 12 Nov 2026 07:52:00 +0000
Message-ID: <587056.c6817966165@nixpkgs.nixlore.dev>
In-Reply-To: <587056@nixpkgs.nixlore.dev>
References: <587056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587056#issuecomment-6817966165
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`272fbe1`](https://github.com/Defelo/nixpkgs-review-gha/commit/272fbe1ae308c5076fed59d02e08627e9e6fd39f))

Command: `nixpkgs-review pr 587056 --tests`
Commit: [`ba4d8df74b698ff12ccf0482921f3271e311830d`](https://github.com/NixOS/nixpkgs/commit/ba4d8df74b698ff12ccf0482921f3271e311830d) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/ba4d8df74b698ff12ccf0482921f3271e311830d..pull/587056/head))
Merge: [`9ed3ab83108dced718a4a54fafee0241d2995001`](https://github.com/NixOS/nixpkgs/commit/9ed3ab83108dced718a4a54fafee0241d2995001)

Triggered by @anthonyroussel (220084)
Logs: https://github.com/anthonyroussel/nixpkgs-review-gha/actions/runs/43176340191/attempts/1

---
### `x86_64-linux`
:white_check_mark: 1 test built:

- sonic-server.tests.sonic-server
:white_check_mark: 1 package built:

- sonic-server

---
### `aarch64-linux`
:white_check_mark: 1 package built:

- sonic-server
:grey_question: 1 package not supported on this runner:

- sonic-server.tests.sonic-server

---
### `aarch64-darwin` (sandbox = relaxed)
:white_check_mark: 1 package built:

- sonic-server
:grey_question: 1 package not supported on this runner:

- sonic-server.tests.sonic-server
