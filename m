From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nodebb: init at 4.15.1
Date: Wed, 26 Aug 2026 12:06:27 +0000
Message-ID: <556079.c5425014859@nixpkgs.nixlore.dev>
In-Reply-To: <556079@nixpkgs.nixlore.dev>
References: <556079@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556079#issuecomment-5425014859
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`3e99927`](https://github.com/Defelo/nixpkgs-review-gha/commit/3e999274c00361af1c97924d1451b9daf75a7350))

Command: `nixpkgs-review pr 556079 -p nixosTests.nodebb -p nixosTests.nodebb-redis`
Commit: [`3b3b8004334c329e7d98680fee05538982d27807`](https://github.com/NixOS/nixpkgs/commit/3b3b8004334c329e7d98680fee05538982d27807) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/3b3b8004334c329e7d98680fee05538982d27807..pull/556079/head))
Merge: [`66211ae0da2e88ee04f57f4b942de436c20f2bf2`](https://github.com/NixOS/nixpkgs/commit/66211ae0da2e88ee04f57f4b942de436c20f2bf2)

Triggered by @lucasew (15693688)
Logs: https://github.com/lucasew/nixpkgs-review-gha/actions/runs/32966176120/attempts/1

---
### `x86_64-linux`
:white_check_mark: 2 tests built:

- nixosTests.nodebb
- nixosTests.nodebb-redis

---
### `aarch64-linux`
:grey_question: 2 packages not supported on this runner:

- nixosTests.nodebb
- nixosTests.nodebb-redis

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin` (sandbox = relaxed)
:grey_question: 2 packages not supported on this runner:

- nixosTests.nodebb
- nixosTests.nodebb-redis
