From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.xformers: use nvidia-ml-py instead of deprecated pynvml
Date: Fri, 24 Apr 2026 18:02:11 +0000
Message-ID: <513123.c4315271176@nixpkgs.nixlore.dev>
In-Reply-To: <513123@nixpkgs.nixlore.dev>
References: <513123@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513123#issuecomment-4315271176
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 513123 --extra-nixpkgs-config '{ allowUnfree = true; cudaSupport = true; }' --package python314Packages.xformers.gpuCheck --package python3Packages.xformers.gpuCheck`
Commit: `f0e5df32acff3ac093bdf33aa7327d3af7129891`

---
### `x86_64-linux`

  :white_check_mark: 4 packages built:

- python314Packages.xformers.gpuCheck
- python314Packages.xformers.gpuCheck.dist (python314Packages.xformers.gpuCheck.dist.dist)
- python3Packages.xformers.gpuCheck
- python3Packages.xformers.gpuCheck.dist (python3Packages.xformers.gpuCheck.dist.dist)
