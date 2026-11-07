From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] rns: 1.5.7 -> 1.6.0
Date: Sat, 07 Nov 2026 18:04:04 +0000
Message-ID: <584607.c6711064580@nixpkgs.nixlore.dev>
In-Reply-To: <584607@nixpkgs.nixlore.dev>
References: <584607@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584607#issuecomment-6711064580
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`56d60b8`](https://github.com/Defelo/nixpkgs-review-gha/commit/56d60b811158e3222c0a234ea84bc671fe3ad56c))

Command: `nixpkgs-review pr 584607`
Commit: [`d9d7eea0bbe223b25b40c76eef6cafa32aaadf30`](https://github.com/NixOS/nixpkgs/commit/d9d7eea0bbe223b25b40c76eef6cafa32aaadf30) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/d9d7eea0bbe223b25b40c76eef6cafa32aaadf30..pull/584607/head))
Merge: [`beed9ee8267469938562d25d6fa83e7ed71c9077`](https://github.com/NixOS/nixpkgs/commit/beed9ee8267469938562d25d6fa83e7ed71c9077)

Logs: https://github.com/drupol/nixpkgs-review-gha/actions/runs/42398623513/attempts/1

---
### `x86_64-linux`

  :x: 1 package failed to build:

- rnsapi

  :white_check_mark: 14 packages built:

- nomadnet
- lxmf
- python313Packages.nomadnet
- python313Packages.rns
- python313Packages.lxmf
- python313Packages.lxst
- python314Packages.nomadnet
- python314Packages.rns
- python314Packages.lxmf
- rnmon
- python314Packages.lxst
- rns
- reticulated
- sideband

---
### `aarch64-linux`

  :x: 1 package failed to build:

- rnsapi

  :white_check_mark: 14 packages built:

- nomadnet
- lxmf
- python313Packages.nomadnet
- python313Packages.rns
- python313Packages.lxmf
- python314Packages.lxmf
- python314Packages.nomadnet
- python314Packages.rns
- python313Packages.lxst
- rnmon
- python314Packages.lxst
- rns
- reticulated
- sideband

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- rnsapi

  :white_check_mark: 14 packages built:

- lxmf
- nomadnet
- python313Packages.lxmf
- python313Packages.lxst
- python313Packages.nomadnet
- python313Packages.rns
- python314Packages.lxmf
- python314Packages.lxst
- python314Packages.nomadnet
- python314Packages.rns
- reticulated
- rnmon
- rns
- sideband
