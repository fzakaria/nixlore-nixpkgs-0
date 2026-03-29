From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.torch: fetch upstream patch to allow gcc 14 with cuda 12.9
Date: Sun, 29 Mar 2026 07:03:09 +0000
Message-ID: <504339.c4149592802@nixpkgs.nixlore.dev>
In-Reply-To: <504339@nixpkgs.nixlore.dev>
References: <504339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504339#issuecomment-4149592802
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 504339 --extra-nixpkgs-config '{ allowUnfree = true; cudaSupport = true; }' --package python313Packages.torch --package python313Packages.torchaudio --package python314Packages.torchvision --package python314Packages.torch --package python313Packages.torchvision --package python3Packages.torchcodec --package python314Packages.torchaudio --package python314Packages.torchcodec`
Commit: `9bca68f253a1b184e06a92196228b7b168e81acc`

---
### `x86_64-linux`

  :white_check_mark: 22 packages built:

- python313Packages.torch
- python313Packages.torch.cxxdev (python313Packages.torch.cxxdev.cxxdev, python313Packages.torch.cxxdev.dev, python313Packages.torch.cxxdev.dist, python313Packages.torch.cxxdev.lib)
- python313Packages.torch.dev (python313Packages.torch.dev.cxxdev, python313Packages.torch.dev.dev, python313Packages.torch.dev.dist, python313Packages.torch.dev.lib)
- python313Packages.torch.dist (python313Packages.torch.dist.cxxdev, python313Packages.torch.dist.dev, python313Packages.torch.dist.dist, python313Packages.torch.dist.lib)
- python313Packages.torch.lib (python313Packages.torch.lib.cxxdev, python313Packages.torch.lib.dev, python313Packages.torch.lib.dist, python313Packages.torch.lib.lib)
- python313Packages.torchaudio
- python313Packages.torchaudio.dist (python313Packages.torchaudio.dist.dist)
- python313Packages.torchvision
- python313Packages.torchvision.dist (python313Packages.torchvision.dist.dist)
- python314Packages.torch
- python314Packages.torch.cxxdev (python314Packages.torch.cxxdev.cxxdev, python314Packages.torch.cxxdev.dev, python314Packages.torch.cxxdev.dist, python314Packages.torch.cxxdev.lib)
- python314Packages.torch.dev (python314Packages.torch.dev.cxxdev, python314Packages.torch.dev.dev, python314Packages.torch.dev.dist, python314Packages.torch.dev.lib)
- python314Packages.torch.dist (python314Packages.torch.dist.cxxdev, python314Packages.torch.dist.dev, python314Packages.torch.dist.dist, python314Packages.torch.dist.lib)
- python314Packages.torch.lib (python314Packages.torch.lib.cxxdev, python314Packages.torch.lib.dev, python314Packages.torch.lib.dist, python314Packages.torch.lib.lib)
- python314Packages.torchaudio
- python314Packages.torchaudio.dist (python314Packages.torchaudio.dist.dist)
- python314Packages.torchcodec
- python314Packages.torchcodec.dist (python314Packages.torchcodec.dist.dist)
- python314Packages.torchvision
- python314Packages.torchvision.dist (python314Packages.torchvision.dist.dist)
- python3Packages.torchcodec
- python3Packages.torchcodec.dist (python3Packages.torchcodec.dist.dist)
