From: "matteo-pacini" <matteo-pacini@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-25.05] wordpress: 6.8.2 -> 6.8.3
Date: Sun, 05 Oct 2025 23:07:28 +0000
Message-ID: <448972.c3369406964@nixpkgs.nixlore.dev>
In-Reply-To: <448972@nixpkgs.nixlore.dev>
References: <448972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448972#issuecomment-3369406964
X-GitHub-Login: matteo-pacini
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 448972 -p wordpress -p nixosTests.wordpress`
Commit: [`3537e1d097e21a5ceecb3dd07b3e1927df5d1524`](https://github.com/NixOS/nixpkgs/commit/3537e1d097e21a5ceecb3dd07b3e1927df5d1524) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/3537e1d097e21a5ceecb3dd07b3e1927df5d1524..pull/448972/head))
Merge: [`b5a43a88e20f4ae8b0ab29221273c83629447336`](https://github.com/NixOS/nixpkgs/commit/b5a43a88e20f4ae8b0ab29221273c83629447336)

Logs: https://github.com/matteo-pacini/nixpkgs-review-gha/actions/runs/18265481586

---
### `x86_64-linux`

  :white_check_mark: 1 test built:

- nixosTests.wordpress

  :white_check_mark: 1 package built:

- wordpress

---
### `aarch64-linux`

  :x: 1 package failed to build:

- nixosTests.wordpress

  :white_check_mark: 1 package built:

- wordpress

---
### `x86_64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- nixosTests.wordpress

  :white_check_mark: 1 package built:

- wordpress

---
### `aarch64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- nixosTests.wordpress

  :white_check_mark: 1 package built:

- wordpress
