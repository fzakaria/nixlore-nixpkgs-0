From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.triton: fix libcublas dlopen, python3Packages.triton.gpuCheck: skip failing tests
Date: Tue, 10 Feb 2026 00:09:56 +0000
Message-ID: <488887.c3874567163@nixpkgs.nixlore.dev>
In-Reply-To: <488887@nixpkgs.nixlore.dev>
References: <488887@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488887#issuecomment-3874567163
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 488887 --extra-nixpkgs-config '{ allowUnfree = true; cudaSupport = true; }' --package python313Packages.triton.gpuCheck --package python314Packages.triton.gpuCheck`
Commit: `d7b64449321b264e73617c4dcc7f16b054b9298e`

---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- python313Packages.triton.gpuCheck
- python314Packages.triton.gpuCheck
