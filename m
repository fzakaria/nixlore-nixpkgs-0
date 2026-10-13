From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cudaPackages.cccl: backport cuda::make_tma_descriptor fix
Date: Tue, 13 Oct 2026 09:57:58 +0000
Message-ID: <573489.c6143027949@nixpkgs.nixlore.dev>
In-Reply-To: <573489@nixpkgs.nixlore.dev>
References: <573489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573489#issuecomment-6143027949
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 573489 --extra-nixpkgs-config '{ allowUnfree = true; cudaSupport = true; }' --package cudaPackages.cccl`
Commit: `761908ffd7acac342fcb34633ceb982ddbe2042f`

---
### `x86_64-linux`

  ✅ 1 package built:

- cudaPackages.cccl
