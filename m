From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.deep-gemm: patch runtime cudatoolkit discovery logic
Date: Wed, 03 Jun 2026 12:12:59 +0000
Message-ID: <527498.c4612173336@nixpkgs.nixlore.dev>
In-Reply-To: <527498@nixpkgs.nixlore.dev>
References: <527498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527498#issuecomment-4612173336
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 527498 --extra-nixpkgs-config '{ allowUnfree = true; cudaSupport = true; }'`
Commit: `49206816a1ea8e72fef9d7e27ef5dcd39c1a1d55`

---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- python313Packages.deep-gemm
- python314Packages.deep-gemm
