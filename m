From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.plumbum: only use nixpkgs ps on Linux
Date: Tue, 11 Aug 2026 13:43:31 +0000
Message-ID: <551087.c5253986695@nixpkgs.nixlore.dev>
In-Reply-To: <551087@nixpkgs.nixlore.dev>
References: <551087@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551087#issuecomment-5253986695
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`0d7e614`](https://github.com/Defelo/nixpkgs-review-gha/commit/0d7e614b5286627eae0066a4f4e6a4a3bd2555f3))

Command: `nixpkgs-review pr 551087`
Commit: [`67807ad3b383217b38c39a7c1fc2ceb23884cc41`](https://github.com/NixOS/nixpkgs/commit/67807ad3b383217b38c39a7c1fc2ceb23884cc41) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/67807ad3b383217b38c39a7c1fc2ceb23884cc41..pull/551087/head))
Merge: [`57719cb3ebf8538af4121ae5ec2f9d3774b3a1a3`](https://github.com/NixOS/nixpkgs/commit/57719cb3ebf8538af4121ae5ec2f9d3774b3a1a3)

Triggered by @mnixry (32300164)
Logs: https://github.com/mnixry/nixpkgs-review-gha/actions/runs/31494777159/attempts/2

---
### `x86_64-linux`
:white_check_mark: *No rebuilds*

---
### `aarch64-linux`
:white_check_mark: *No rebuilds*

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin` (sandbox = relaxed)
:x: 8 packages failed to build:

- python313Packages.angr
- python313Packages.angrcli
- python313Packages.angrop
- python313Packages.habitipy
- python314Packages.angr
- python314Packages.angrcli
- python314Packages.angrop
- python314Packages.habitipy
:white_check_mark: 14 packages built:

- adenum
- copier
- flexget
- pwntools
- python313Packages.copier
- python313Packages.copier-template-tester
- python313Packages.plumbum
- python313Packages.pwntools
- python313Packages.rpyc
- python314Packages.copier
- python314Packages.copier-template-tester
- python314Packages.plumbum
- python314Packages.pwntools
- python314Packages.rpyc
