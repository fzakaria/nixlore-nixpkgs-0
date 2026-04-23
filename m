From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.cuda-bindings: fix lib lookups
Date: Thu, 23 Apr 2026 22:30:29 +0000
Message-ID: <512828.c4308708090@nixpkgs.nixlore.dev>
In-Reply-To: <512828@nixpkgs.nixlore.dev>
References: <512828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512828#issuecomment-4308708090
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 512828 --extra-nixpkgs-config '{ allowUnfree = true; cudaSupport = true; }' --package python3Packages.cuda-bindings.gpuCheck --package python314Packages.cuda-bindings.gpuCheck`
Commit: `5fbc677b62e7f0dde7fb117325d559608ad77f11`

---
### `x86_64-linux`

  :white_check_mark: 4 packages built:

- python314Packages.cuda-bindings.gpuCheck
- python314Packages.cuda-bindings.gpuCheck.dist (python314Packages.cuda-bindings.gpuCheck.dist.dist)
- python3Packages.cuda-bindings.gpuCheck
- python3Packages.cuda-bindings.gpuCheck.dist (python3Packages.cuda-bindings.gpuCheck.dist.dist)
