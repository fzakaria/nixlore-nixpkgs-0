From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [Backport release-26.05] gfal2: fix build with gcc 16 and fix enablePluginStatus.dcap
Date: Tue, 06 Oct 2026 21:57:53 +0000
Message-ID: <571074.c6026204292@nixpkgs.nixlore.dev>
In-Reply-To: <571074@nixpkgs.nixlore.dev>
References: <571074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571074#issuecomment-6026204292
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b0ab82d`](https://github.com/Defelo/nixpkgs-review-gha/commit/b0ab82d778a1d560a28162740e63d23dad3e546c))

Command: `nixpkgs-review pr 571074`
Commit: [`7f522d98d26e2912bf3ebd1cd1ed635a193d7813`](https://github.com/NixOS/nixpkgs/commit/7f522d98d26e2912bf3ebd1cd1ed635a193d7813) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/7f522d98d26e2912bf3ebd1cd1ed635a193d7813..pull/571074/head))
Merge: [`aabeaeea432f8a8ee3e5d980ff55e9bbeea571d3`](https://github.com/NixOS/nixpkgs/commit/aabeaeea432f8a8ee3e5d980ff55e9bbeea571d3)

Triggered by @ShamrockLee (44064051)
Logs: https://github.com/ShamrockLee/nixpkgs-review-gha/actions/runs/37536830918/attempts/1

---
### `x86_64-linux`
:white_check_mark: 7 packages built:

- gfal2
- gfal2-util (python313Packages.gfal2-util)
- python313Packages.gfal2-python
- rucio (python313Packages.rucio)
- python314Packages.gfal2-python
- python314Packages.gfal2-util
- python314Packages.rucio

---
### `aarch64-linux`
:white_check_mark: 7 packages built:

- gfal2
- gfal2-util (python313Packages.gfal2-util)
- python313Packages.gfal2-python
- rucio (python313Packages.rucio)
- python314Packages.gfal2-python
- python314Packages.gfal2-util
- python314Packages.rucio

---
### `aarch64-darwin` (sandbox = relaxed)
:white_check_mark: 7 packages built:

- gfal2
- gfal2-util (python313Packages.gfal2-util)
- python313Packages.gfal2-python
- rucio (python313Packages.rucio)
- python314Packages.gfal2-python
- python314Packages.gfal2-util
- python314Packages.rucio
