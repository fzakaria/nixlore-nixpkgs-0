From: "thefossguy" <thefossguy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.nccl4py: add support for `cudaPackages.nccl-ep`
Date: Sun, 09 Aug 2026 11:19:25 +0000
Message-ID: <550732.c5231233371@nixpkgs.nixlore.dev>
In-Reply-To: <550732@nixpkgs.nixlore.dev>
References: <550732@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550732#issuecomment-5231233371
X-GitHub-Login: thefossguy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 550732 --extra-nixpkgs-config '{ cudaSupport = true; allowBroken = true; allowUnfree = true; }'`
Commit: `ded227d63bf94b0ea7b4bc0f344d38c1a16eed9f`

---
### `aarch64-linux`

  :white_check_mark: 3 packages built:

- python313Packages.nccl4py
- python314Packages.nccl4py
- tests.config-nix-unit
