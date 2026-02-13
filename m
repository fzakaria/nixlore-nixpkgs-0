From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] [Backport release-25.11] python3Packages.triton: fix libcublas dlopen, python3Packages.triton.gpuCheck: skip failing tests
Date: Fri, 13 Feb 2026 19:26:06 +0000
Message-ID: <490181.c3898981677@nixpkgs.nixlore.dev>
In-Reply-To: <490181@nixpkgs.nixlore.dev>
References: <490181@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490181#issuecomment-3898981677
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 490181 --extra-nixpkgs-config '{ allowUnfree = true; cudaSupport = true; }' --package python3Packages.triton-cuda.gpuCheck`
Commit: `4f580ec95c03fa10982e7c1469a12f9580923a20`

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- python3Packages.triton-cuda.gpuCheck
