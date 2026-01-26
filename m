From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cudaPackages.cuda_nvcc: patch math_functions.h signatures
Date: Mon, 26 Jan 2026 15:15:38 +0000
Message-ID: <484031.c3800113139@nixpkgs.nixlore.dev>
In-Reply-To: <484031@nixpkgs.nixlore.dev>
References: <484031@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484031#issuecomment-3800113139
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 484031 --extra-nixpkgs-config '{ allowUnfree = true; cudaSupport = true; }' --package python3Packages.bitsandbytes`
Commit: `0fcee7419cb5778cc60605239ab41cefeb696f91`

---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- python3Packages.bitsandbytes
- python3Packages.bitsandbytes.dist (python3Packages.bitsandbytes.dist.dist)
