From: "MiniHarinn" <MiniHarinn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.three-merge: migrate to pyproject
Date: Fri, 31 Jul 2026 14:38:52 +0000
Message-ID: <547776.c5144069132@nixpkgs.nixlore.dev>
In-Reply-To: <547776@nixpkgs.nixlore.dev>
References: <547776@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547776#issuecomment-5144069132
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`da739d6`](https://github.com/Defelo/nixpkgs-review-gha/commit/da739d6f8aa042c58076aabe30a01639b6ded021))

Command: `nixpkgs-review pr 547776`
Commit: [`af31abf706b38ecded7852f0e5374bd7449056f5`](https://github.com/NixOS/nixpkgs/commit/af31abf706b38ecded7852f0e5374bd7449056f5) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/af31abf706b38ecded7852f0e5374bd7449056f5..pull/547776/head))
Merge: [`6fc9e9fb530907f0859455248a3bf5c059d43382`](https://github.com/NixOS/nixpkgs/commit/6fc9e9fb530907f0859455248a3bf5c059d43382)

Logs: https://github.com/MiniHarinn/nixpkgs-review-gha/actions/runs/30638179037/attempts/1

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
