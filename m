From: "MiniHarinn" <MiniHarinn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.daemonize: migrate to pyproject
Date: Mon, 07 Sep 2026 12:47:47 +0000
Message-ID: <560871.c5570864110@nixpkgs.nixlore.dev>
In-Reply-To: <560871@nixpkgs.nixlore.dev>
References: <560871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560871#issuecomment-5570864110
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`da739d6`](https://github.com/Defelo/nixpkgs-review-gha/commit/da739d6f8aa042c58076aabe30a01639b6ded021))

Command: `nixpkgs-review pr 560871`
Commit: [`6fe63d162a12421cc803856a052f3de8a26a0b49`](https://github.com/NixOS/nixpkgs/commit/6fe63d162a12421cc803856a052f3de8a26a0b49) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/6fe63d162a12421cc803856a052f3de8a26a0b49..pull/560871/head))
Merge: [`40233da707d492e1a85f9182969ac92ecd37a8bd`](https://github.com/NixOS/nixpkgs/commit/40233da707d492e1a85f9182969ac92ecd37a8bd)

Logs: https://github.com/MiniHarinn/nixpkgs-review-gha/actions/runs/34120492830/attempts/1

---
### `x86_64-linux`

  :white_check_mark: 10 packages built:

- errbot
- openrazer-daemon
- polychromatic
- python313Packages.daemonize
- python313Packages.openrazer
- python313Packages.openrazer-daemon
- python314Packages.daemonize
- python314Packages.openrazer
- python314Packages.openrazer-daemon
- razer-cli

---
### `aarch64-linux`

  :x: 1 package failed to build:

- errbot

  :white_check_mark: 9 packages built:

- openrazer-daemon
- polychromatic
- python313Packages.daemonize
- python313Packages.openrazer
- python313Packages.openrazer-daemon
- python314Packages.daemonize
- python314Packages.openrazer
- python314Packages.openrazer-daemon
- razer-cli

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 2 packages built:

- python313Packages.daemonize
- python314Packages.daemonize
