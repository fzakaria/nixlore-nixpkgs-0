From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.verspec: migrate to pyproject
Date: Sat, 22 Aug 2026 22:05:14 +0000
Message-ID: <524160.c5382840398@nixpkgs.nixlore.dev>
In-Reply-To: <524160@nixpkgs.nixlore.dev>
References: <524160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524160#issuecomment-5382840398
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`71d8654`](https://github.com/Defelo/nixpkgs-review-gha/commit/71d865464aa149e8ac87cc23305ece0506089a89))

Command: `nixpkgs-review pr 524160`
Commit: [`4c7b155bdcec010f9716e6e93ff2772a40df4f5e`](https://github.com/NixOS/nixpkgs/commit/4c7b155bdcec010f9716e6e93ff2772a40df4f5e) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/4c7b155bdcec010f9716e6e93ff2772a40df4f5e..pull/524160/head))
Merge: [`d24a9de4f7103f68d2b22a9b105c93313b7a2d86`](https://github.com/NixOS/nixpkgs/commit/d24a9de4f7103f68d2b22a9b105c93313b7a2d86)

Logs: https://github.com/Sigmanificient/nixpkgs-review-gha/actions/runs/32600959958/attempts/1

---
### `x86_64-linux`

  :white_check_mark: 5 packages built:

- mike
- python313Packages.mike
- python313Packages.verspec
- python314Packages.mike
- python314Packages.verspec

---
### `aarch64-linux`

  :white_check_mark: 5 packages built:

- mike
- python313Packages.mike
- python313Packages.verspec
- python314Packages.mike
- python314Packages.verspec

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 3 packages failed to build:

- mike
- python313Packages.mike
- python314Packages.mike

  :white_check_mark: 2 packages built:

- python313Packages.verspec
- python314Packages.verspec
