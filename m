From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.triton-cuda.tests.axpy-cuda.gpuCheck: fix by making $HOME writable
Date: Wed, 28 Jan 2026 00:29:09 +0000
Message-ID: <484582.c3808264427@nixpkgs.nixlore.dev>
In-Reply-To: <484582@nixpkgs.nixlore.dev>
References: <484582@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484582#issuecomment-3808264427
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 484582 --extra-nixpkgs-config '{ allowUnfree = true; cudaSupport = true; }' --package python3Packages.triton-cuda.tests.axpy-cuda.gpuCheck --package python314Packages.triton-cuda.tests.axpy-cuda.gpuCheck`
Commit: `0a379705cef72e298e4fbe844abae612b58bd386`

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- python3Packages.triton-cuda.tests.axpy-cuda.gpuCheck
