From: "bryanhonof" <bryanhonof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.torch: add withCusparselt and withCufile options
Date: Wed, 14 Oct 2026 03:24:07 +0000
Message-ID: <573577.c6160170905@nixpkgs.nixlore.dev>
In-Reply-To: <573577@nixpkgs.nixlore.dev>
References: <573577@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573577#issuecomment-6160170905
X-GitHub-Login: bryanhonof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 573577 --extra-nixpkgs-config '{ allowUnfree = true; cudaSupport = true; }' --package python3Packages.torch.tests --package python3Packages.torch`
Commit: `5b3d6760757b8d1695cdf58dcec2d3c4e65eb86b`

---
### `x86_64-linux`

  :white_check_mark: 9 packages built:

- python3Packages.torch
- python3Packages.torch.tests.compileCpu
- python3Packages.torch.tests.mnist-example
- python3Packages.torch.tests.tester-compileCpu
- python3Packages.torch.tests.tester-compileCuda
- python3Packages.torch.tests.tester-cudaAvailable
- python3Packages.torch.tests.torchaudio
- python3Packages.torch.tests.torchcodec
- python3Packages.torch.tests.torchvision

---
### `aarch64-linux`

  :white_check_mark: 9 packages built:

- python3Packages.torch
- python3Packages.torch.tests.compileCpu
- python3Packages.torch.tests.mnist-example
- python3Packages.torch.tests.tester-compileCpu
- python3Packages.torch.tests.tester-compileCuda
- python3Packages.torch.tests.tester-cudaAvailable
- python3Packages.torch.tests.torchaudio
- python3Packages.torch.tests.torchcodec
- python3Packages.torch.tests.torchvision
