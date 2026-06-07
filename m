From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.triton-bin: revisit cuda & rocm patching
Date: Sun, 07 Jun 2026 11:52:30 +0000
Message-ID: <504354.c4642429637@nixpkgs.nixlore.dev>
In-Reply-To: <504354@nixpkgs.nixlore.dev>
References: <504354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504354#issuecomment-4642429637
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 504354 --extra-nixpkgs-config '{ allowUnfree = true; cudaSupport = true; }'`
Commit: `f012a712b4576d41bccf8b4a791f581f7fd4c347`

---
### `x86_64-linux`

  :white_check_mark: 8 packages built:

- python313Packages.torch-bin
- python313Packages.torchaudio-bin
- python313Packages.torchvision-bin
- python313Packages.triton-bin
- python314Packages.torch-bin
- python314Packages.torchaudio-bin
- python314Packages.torchvision-bin
- python314Packages.triton-bin
