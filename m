From: "LunNova" <LunNova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.triton: 3.5.0 -> 3.5.1; python3Packages.torch: 2.8.0 -> 2.9.0
Date: Tue, 18 Nov 2025 16:18:59 +0000
Message-ID: <462810.c3548451614@nixpkgs.nixlore.dev>
In-Reply-To: <462810@nixpkgs.nixlore.dev>
References: <462810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462810#issuecomment-3548451614
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 462810 --extra-nixpkgs-config '{ rocmSupport = true; }' --package python3Packages.bitsandbytes --package python3Packages.torchvision --package python3Packages.triton --package python3Packages.torch --package python3Packages.torchaudio`
Commit: `69910367bce6b7c03ff2cccdc9cf404891dcadd3`

---
### `x86_64-linux`

  :white_check_mark: 13 packages built:

- python3Packages.bitsandbytes
- python3Packages.bitsandbytes.dist (python3Packages.bitsandbytes.dist.dist)
- python3Packages.torch
- python3Packages.torch.cxxdev (python3Packages.torch.cxxdev.cxxdev, python3Packages.torch.cxxdev.dev, python3Packages.torch.cxxdev.dist, python3Packages.torch.cxxdev.lib)
- python3Packages.torch.dev (python3Packages.torch.dev.cxxdev, python3Packages.torch.dev.dev, python3Packages.torch.dev.dist, python3Packages.torch.dev.lib)
- python3Packages.torch.dist (python3Packages.torch.dist.cxxdev, python3Packages.torch.dist.dev, python3Packages.torch.dist.dist, python3Packages.torch.dist.lib)
- python3Packages.torch.lib (python3Packages.torch.lib.cxxdev, python3Packages.torch.lib.dev, python3Packages.torch.lib.dist, python3Packages.torch.lib.lib)
- python3Packages.torchaudio
- python3Packages.torchaudio.dist (python3Packages.torchaudio.dist.dist)
- python3Packages.torchvision
- python3Packages.torchvision.dist (python3Packages.torchvision.dist.dist)
- python3Packages.triton
- python3Packages.triton.dist (python3Packages.triton.dist.dist)
