From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ucx: fix with cudaSupport
Date: Mon, 10 Nov 2025 13:49:18 +0000
Message-ID: <460294.c3511765297@nixpkgs.nixlore.dev>
In-Reply-To: <460294@nixpkgs.nixlore.dev>
References: <460294@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460294#issuecomment-3511765297
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 460294 --extra-nixpkgs-config '{ allowUnfree = true; cudaSupport = true; }' --package nixosTests.slurm`
Commit: `3f5a60fbb9b5219a9e4be6fde0ac00f8da217b91`

---
### `x86_64-linux`

  :white_check_mark: 1 test built:

- nixosTests.slurm
