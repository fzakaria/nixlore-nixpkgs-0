From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gmm: 5.4.4 -> 5.6
Date: Sat, 31 Oct 2026 02:00:51 +0000
Message-ID: <530383.c6537515312@nixpkgs.nixlore.dev>
In-Reply-To: <530383@nixpkgs.nixlore.dev>
References: <530383@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530383#issuecomment-6537515312
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 530383 --eval local`
Commit: [`71f44c701e13783bd67a2b3b33d04c7de1ede2aa`](https://github.com/NixOS/nixpkgs/commit/71f44c701e13783bd67a2b3b33d04c7de1ede2aa) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/71f44c701e13783bd67a2b3b33d04c7de1ede2aa..pull/530383/head))
Merge: [`a8d21fcf2cef4ee008110e85981874f73dfbe99a`](https://github.com/NixOS/nixpkgs/commit/a8d21fcf2cef4ee008110e85981874f73dfbe99a)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41155305654/attempts/1

---
### `x86_64-linux`

  :x: 9 packages failed to build:

- gmm
- gmsh
- octavePackages.msh
- octavePackages.bim
- python313Packages.gmsh
- python314Packages.emerge
- python314Packages.gmsh
- freecad
- python313Packages.emerge

---
### `aarch64-linux`

  :x: 9 packages failed to build:

- gmm
- gmsh
- octavePackages.msh
- octavePackages.bim
- python313Packages.gmsh
- python314Packages.emerge
- python314Packages.gmsh
- python313Packages.emerge
- freecad

---
### `aarch64-darwin` (sandbox = true)

  :x: 8 packages failed to build:

- gmm
- gmsh
- octavePackages.bim
- octavePackages.msh
- python313Packages.emerge
- python313Packages.gmsh
- python314Packages.emerge
- python314Packages.gmsh
