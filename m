From: "bryanhonof" <bryanhonof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.torch sync supportedTorchCudaCapabilities
Date: Fri, 13 Mar 2026 07:15:23 +0000
Message-ID: <499216.c4053255532@nixpkgs.nixlore.dev>
In-Reply-To: <499216@nixpkgs.nixlore.dev>
References: <499216@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499216#issuecomment-4053255532
X-GitHub-Login: bryanhonof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 499216 --extra-nixpkgs-config '{ allowUnfree = true; cudaSupport = true; }' --package python3Packages.torchvision --package python3Packages.torch --package python3Packages.vllm`
Commit: `427a7c0421c9ae7a6c696ee8ff39228834a99f4a`

---
### `x86_64-linux`

  :white_check_mark: 9 packages built:

- python3Packages.torch
- python3Packages.torch.cxxdev (python3Packages.torch.cxxdev.cxxdev, python3Packages.torch.cxxdev.dev, python3Packages.torch.cxxdev.dist, python3Packages.torch.cxxdev.lib)
- python3Packages.torch.dev (python3Packages.torch.dev.cxxdev, python3Packages.torch.dev.dev, python3Packages.torch.dev.dist, python3Packages.torch.dev.lib)
- python3Packages.torch.dist (python3Packages.torch.dist.cxxdev, python3Packages.torch.dist.dev, python3Packages.torch.dist.dist, python3Packages.torch.dist.lib)
- python3Packages.torch.lib (python3Packages.torch.lib.cxxdev, python3Packages.torch.lib.dev, python3Packages.torch.lib.dist, python3Packages.torch.lib.lib)
- python3Packages.torchvision
- python3Packages.torchvision.dist (python3Packages.torchvision.dist.dist)
- python3Packages.vllm
- python3Packages.vllm.dist (python3Packages.vllm.dist.dist)

---
### `aarch64-linux`

  :white_check_mark: 7 packages built:

- python3Packages.torch
- python3Packages.torch.cxxdev (python3Packages.torch.cxxdev.cxxdev, python3Packages.torch.cxxdev.dev, python3Packages.torch.cxxdev.dist, python3Packages.torch.cxxdev.lib)
- python3Packages.torch.dev (python3Packages.torch.dev.cxxdev, python3Packages.torch.dev.dev, python3Packages.torch.dev.dist, python3Packages.torch.dev.lib)
- python3Packages.torch.dist (python3Packages.torch.dist.cxxdev, python3Packages.torch.dist.dev, python3Packages.torch.dist.dist, python3Packages.torch.dist.lib)
- python3Packages.torch.lib (python3Packages.torch.lib.cxxdev, python3Packages.torch.lib.dev, python3Packages.torch.lib.dist, python3Packages.torch.lib.lib)
- python3Packages.torchvision
- python3Packages.torchvision.dist (python3Packages.torchvision.dist.dist)
