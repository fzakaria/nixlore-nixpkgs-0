From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.nixl: fix by relaxing torch in build-system
Date: Wed, 10 Jun 2026 13:54:45 +0000
Message-ID: <530363.c4670989923@nixpkgs.nixlore.dev>
In-Reply-To: <530363@nixpkgs.nixlore.dev>
References: <530363@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530363#issuecomment-4670989923
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 530363 --extra-nixpkgs-config '{ allowUnfree = true; cudaSupport = true; }'`
Commit: `1d32c154bc08532837757025681b89efd611e61e`

---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- python313Packages.nixl
- python314Packages.nixl
