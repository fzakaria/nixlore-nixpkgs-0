From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.cuda-bindings: fix lib lookups
Date: Fri, 24 Apr 2026 18:00:23 +0000
Message-ID: <512828.c4315261795@nixpkgs.nixlore.dev>
In-Reply-To: <512828@nixpkgs.nixlore.dev>
References: <512828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512828#issuecomment-4315261795
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 512828 --extra-nixpkgs-config '{ allowUnfree = true; cudaSupport = true; }' --package python314Packages.xformers.gpuCheck --package python3Packages.xformers.gpuCheck`
Commit: `df356804c4b541336b4be5d59770e7320bb3d1fb`

---
### `x86_64-linux`

  :white_check_mark: 4 packages built:

- python314Packages.xformers.gpuCheck
- python314Packages.xformers.gpuCheck.dist (python314Packages.xformers.gpuCheck.dist.dist)
- python3Packages.xformers.gpuCheck
- python3Packages.xformers.gpuCheck.dist (python3Packages.xformers.gpuCheck.dist.dist)
