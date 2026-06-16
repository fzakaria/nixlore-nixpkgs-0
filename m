From: "Prince213" <Prince213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-26.05] sing-box: 1.13.12 -> 1.13.13
Date: Tue, 16 Jun 2026 03:30:50 +0000
Message-ID: <532171.c4714599471@nixpkgs.nixlore.dev>
In-Reply-To: <532171@nixpkgs.nixlore.dev>
References: <532171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532171#issuecomment-4714599471
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`ff36915`](https://github.com/Defelo/nixpkgs-review-gha/commit/ff36915f1e28da0b665acd3c3c5cc93c6bcb12c1))

Command: `nixpkgs-review pr 532171 -p sing-box -p nixosTests.sing-box`
Commit: [`a149ff98678ae82f212340822fda2422148adba8`](https://github.com/NixOS/nixpkgs/commit/a149ff98678ae82f212340822fda2422148adba8) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/a149ff98678ae82f212340822fda2422148adba8..pull/532171/head))
Merge: [`7938e27e36683f0e9643604f17aeb5494f378c82`](https://github.com/NixOS/nixpkgs/commit/7938e27e36683f0e9643604f17aeb5494f378c82)

Logs: https://github.com/Prince213/nixpkgs-review-gha/actions/runs/27591991156/attempts/1

---
### `x86_64-linux`

  :white_check_mark: 1 test built:

- nixosTests.sing-box

  :white_check_mark: 1 package built:

- sing-box

---
### `aarch64-linux`

  :x: 1 package failed to build:

- nixosTests.sing-box

  :white_check_mark: 1 package built:

- sing-box

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- sing-box

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- sing-box
