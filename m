From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.hydra-core: skip failing test on python>=3.14
Date: Tue, 20 Jan 2026 12:57:29 +0000
Message-ID: <481936.c3772762550@nixpkgs.nixlore.dev>
In-Reply-To: <481936@nixpkgs.nixlore.dev>
References: <481936@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481936#issuecomment-3772762550
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 481936`
Commit: `78aca25a8091c36d9e3818e9c89ad8e92d7c0f54`

---
### `x86_64-linux`

  :x: 2 packages failed to build:

- python314Packages.executorch
- python314Packages.executorch.dist

  :white_check_mark: 8 packages built:

- python314Packages.detectron2
- python314Packages.detectron2.dist
- python314Packages.hydra-core
- python314Packages.hydra-core.dist
- python314Packages.nocturne
- python314Packages.nocturne.dist
- python314Packages.sam2
- python314Packages.sam2.dist

---
### `aarch64-linux`

  :white_check_mark: 8 packages built:

- python314Packages.detectron2
- python314Packages.detectron2.dist
- python314Packages.hydra-core
- python314Packages.hydra-core.dist
- python314Packages.nocturne
- python314Packages.nocturne.dist
- python314Packages.sam2
- python314Packages.sam2.dist

---
### `x86_64-darwin`

  :white_check_mark: 6 packages built:

- python314Packages.detectron2
- python314Packages.detectron2.dist
- python314Packages.hydra-core
- python314Packages.hydra-core.dist
- python314Packages.sam2
- python314Packages.sam2.dist

---
### `aarch64-darwin`

  :white_check_mark: 6 packages built:

- python314Packages.detectron2
- python314Packages.detectron2.dist
- python314Packages.hydra-core
- python314Packages.hydra-core.dist
- python314Packages.sam2
- python314Packages.sam2.dist
