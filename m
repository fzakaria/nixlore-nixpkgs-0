From: "MiniHarinn" <MiniHarinn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.dawg-python: migrate to pyproject
Date: Wed, 15 Jul 2026 05:13:04 +0000
Message-ID: <542076.c4977086246@nixpkgs.nixlore.dev>
In-Reply-To: <542076@nixpkgs.nixlore.dev>
References: <542076@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542076#issuecomment-4977086246
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`da739d6`](https://github.com/Defelo/nixpkgs-review-gha/commit/da739d6f8aa042c58076aabe30a01639b6ded021))

Command: `nixpkgs-review pr 542076`
Commit: [`9fe1bcd1a6d565f1966dd105e9b92a98fded3f12`](https://github.com/NixOS/nixpkgs/commit/9fe1bcd1a6d565f1966dd105e9b92a98fded3f12) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/9fe1bcd1a6d565f1966dd105e9b92a98fded3f12..pull/542076/head))
Merge: [`242be7d700d99afef65767db2bdbe266c39e654d`](https://github.com/NixOS/nixpkgs/commit/242be7d700d99afef65767db2bdbe266c39e654d)

Logs: https://github.com/MiniHarinn/nixpkgs-review-gha/actions/runs/29390499115/attempts/1

---
### `x86_64-linux`

  :x: 4 packages failed to build:

- python313Packages.natasha
- python313Packages.yargy
- python314Packages.natasha
- python314Packages.yargy

  :white_check_mark: 4 packages built:

- python313Packages.dawg-python
- python313Packages.pymorphy2
- python314Packages.dawg-python
- python314Packages.pymorphy2

---
### `aarch64-linux`

  :x: 4 packages failed to build:

- python313Packages.natasha
- python313Packages.yargy
- python314Packages.natasha
- python314Packages.yargy

  :white_check_mark: 4 packages built:

- python313Packages.dawg-python
- python313Packages.pymorphy2
- python314Packages.dawg-python
- python314Packages.pymorphy2

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 4 packages failed to build:

- python313Packages.natasha
- python313Packages.yargy
- python314Packages.natasha
- python314Packages.yargy

  :white_check_mark: 4 packages built:

- python313Packages.dawg-python
- python313Packages.pymorphy2
- python314Packages.dawg-python
- python314Packages.pymorphy2
