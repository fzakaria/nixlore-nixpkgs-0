From: "MiniHarinn" <MiniHarinn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.three-merge: migrate to pyproject
Date: Fri, 31 Jul 2026 15:43:29 +0000
Message-ID: <547776.c5144725856@nixpkgs.nixlore.dev>
In-Reply-To: <547776@nixpkgs.nixlore.dev>
References: <547776@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547776#issuecomment-5144725856
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`da739d6`](https://github.com/Defelo/nixpkgs-review-gha/commit/da739d6f8aa042c58076aabe30a01639b6ded021))

Command: `nixpkgs-review pr 547776`
Commit: [`124549c98ec3ce369ef9c847473fabf3cd07d40b`](https://github.com/NixOS/nixpkgs/commit/124549c98ec3ce369ef9c847473fabf3cd07d40b) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/124549c98ec3ce369ef9c847473fabf3cd07d40b..pull/547776/head))
Merge: [`4f2f78eef343caca8122490ad7826fefc0a8ec78`](https://github.com/NixOS/nixpkgs/commit/4f2f78eef343caca8122490ad7826fefc0a8ec78)

Logs: https://github.com/MiniHarinn/nixpkgs-review-gha/actions/runs/30643703765/attempts/1

---
### `x86_64-linux`

  :x: 3 packages failed to build:

- python313Packages.spyder
- python314Packages.spyder
- spyder

  :white_check_mark: 2 packages built:

- python313Packages.three-merge
- python314Packages.three-merge

---
### `aarch64-linux`

  :x: 3 packages failed to build:

- python313Packages.spyder
- python314Packages.spyder
- spyder

  :white_check_mark: 2 packages built:

- python313Packages.three-merge
- python314Packages.three-merge

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 2 packages built:

- python313Packages.three-merge
- python314Packages.three-merge
