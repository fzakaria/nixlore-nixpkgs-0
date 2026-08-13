From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.plumbum: fix build on Darwin
Date: Thu, 13 Aug 2026 04:54:47 +0000
Message-ID: <551884.c5276128615@nixpkgs.nixlore.dev>
In-Reply-To: <551884@nixpkgs.nixlore.dev>
References: <551884@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551884#issuecomment-5276128615
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`3e99927`](https://github.com/Defelo/nixpkgs-review-gha/commit/3e999274c00361af1c97924d1451b9daf75a7350))

Command: `nixpkgs-review pr 551884`
Commit: [`34a000dcf878cb08c488e1527a8b05b7521fc6d3`](https://github.com/NixOS/nixpkgs/commit/34a000dcf878cb08c488e1527a8b05b7521fc6d3) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/34a000dcf878cb08c488e1527a8b05b7521fc6d3..pull/551884/head))
Merge: [`b8ac23af85cecd5d1b03733ff96f80719961bce9`](https://github.com/NixOS/nixpkgs/commit/b8ac23af85cecd5d1b03733ff96f80719961bce9)

Triggered by @mnixry (32300164)
Logs: https://github.com/mnixry/nixpkgs-review-gha/actions/runs/31602062575/attempts/3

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
