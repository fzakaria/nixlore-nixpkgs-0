From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.plumbum: only use nixpkgs ps on Linux
Date: Tue, 11 Aug 2026 03:28:56 +0000
Message-ID: <551087.c5248649317@nixpkgs.nixlore.dev>
In-Reply-To: <551087@nixpkgs.nixlore.dev>
References: <551087@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551087#issuecomment-5248649317
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`0d7e614`](https://github.com/Defelo/nixpkgs-review-gha/commit/0d7e614b5286627eae0066a4f4e6a4a3bd2555f3))

Command: `nixpkgs-review pr 551087`
Commit: [`b43bcaa5640c1f41d0eb6ad4ae256712b4419a1a`](https://github.com/NixOS/nixpkgs/commit/b43bcaa5640c1f41d0eb6ad4ae256712b4419a1a) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/b43bcaa5640c1f41d0eb6ad4ae256712b4419a1a..pull/551087/head))
Merge: [`0a3bbb548598681a25fc5fef0e3c698a49408ce4`](https://github.com/NixOS/nixpkgs/commit/0a3bbb548598681a25fc5fef0e3c698a49408ce4)

Triggered by @mnixry (32300164)
Logs: https://github.com/mnixry/nixpkgs-review-gha/actions/runs/31455182231/attempts/1

---
### `x86_64-linux`
:x: 9 packages failed to build:

- angr-management
- python313Packages.angr
- python313Packages.angrcli
- python313Packages.angrop
- python313Packages.habitipy
- python314Packages.angr
- python314Packages.angrcli
- python314Packages.angrop
- python314Packages.habitipy
:white_check_mark: 17 packages built:

- adenum
- copier
- flexget
- pwntools
- python313Packages.copier
- python313Packages.copier-template-tester
- python313Packages.plumbum
- python313Packages.pwntools
- python313Packages.rpyc
- python313Packages.streamcontroller-plugin-tools
- python314Packages.copier
- python314Packages.copier-template-tester
- python314Packages.plumbum
- python314Packages.pwntools
- python314Packages.rpyc
- python314Packages.streamcontroller-plugin-tools
- streamcontroller

---
### `aarch64-linux`
:x: 9 packages failed to build:

- angr-management
- python313Packages.angr
- python313Packages.angrcli
- python313Packages.angrop
- python313Packages.habitipy
- python314Packages.angr
- python314Packages.angrcli
- python314Packages.angrop
- python314Packages.habitipy
:white_check_mark: 17 packages built:

- adenum
- copier
- flexget
- pwntools
- python313Packages.copier
- python313Packages.copier-template-tester
- python313Packages.plumbum
- python313Packages.pwntools
- python313Packages.rpyc
- python313Packages.streamcontroller-plugin-tools
- python314Packages.copier
- python314Packages.copier-template-tester
- python314Packages.plumbum
- python314Packages.pwntools
- python314Packages.rpyc
- python314Packages.streamcontroller-plugin-tools
- streamcontroller

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin` (sandbox = relaxed)
:x: 22 packages failed to build:

- adenum
- copier
- flexget
- pwntools
- python313Packages.angr
- python313Packages.angrcli
- python313Packages.angrop
- python313Packages.copier
- python313Packages.copier-template-tester
- python313Packages.habitipy
- python313Packages.plumbum
- python313Packages.pwntools
- python313Packages.rpyc
- python314Packages.angr
- python314Packages.angrcli
- python314Packages.angrop
- python314Packages.copier
- python314Packages.copier-template-tester
- python314Packages.habitipy
- python314Packages.plumbum
- python314Packages.pwntools
- python314Packages.rpyc
