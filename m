From: "MiniHarinn" <MiniHarinn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.shodan: migrate to pyproject
Date: Thu, 02 Jul 2026 17:12:15 +0000
Message-ID: <537848.c4868498103@nixpkgs.nixlore.dev>
In-Reply-To: <537848@nixpkgs.nixlore.dev>
References: <537848@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537848#issuecomment-4868498103
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`da739d6`](https://github.com/Defelo/nixpkgs-review-gha/commit/da739d6f8aa042c58076aabe30a01639b6ded021))

Command: `nixpkgs-review pr 537848`
Commit: [`024ad092fe9e9fd2d2c3d847c8f7074eef0cb77c`](https://github.com/NixOS/nixpkgs/commit/024ad092fe9e9fd2d2c3d847c8f7074eef0cb77c) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/024ad092fe9e9fd2d2c3d847c8f7074eef0cb77c..pull/537848/head))
Merge: [`3c42512ebd83d3201f5105ec8f2a66892e3d881c`](https://github.com/NixOS/nixpkgs/commit/3c42512ebd83d3201f5105ec8f2a66892e3d881c)

Logs: https://github.com/MiniHarinn/nixpkgs-review-gha/actions/runs/28602852938/attempts/1

---
### `x86_64-linux`

  :white_check_mark: 6 packages built:

- luminaut
- prowler
- python313Packages.shodan
- python314Packages.shodan
- theharvester
- wtfis

---
### `aarch64-linux`

  :white_check_mark: 6 packages built:

- luminaut
- prowler
- python313Packages.shodan
- python314Packages.shodan
- theharvester
- wtfis

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 2 packages failed to build:

- prowler
- theharvester

  :white_check_mark: 4 packages built:

- luminaut
- python313Packages.shodan
- python314Packages.shodan
- wtfis
