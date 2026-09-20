From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.cuda-cccl: init at 1.2.0
Date: Sun, 20 Sep 2026 09:11:27 +0000
Message-ID: <550937.c5748872659@nixpkgs.nixlore.dev>
In-Reply-To: <550937@nixpkgs.nixlore.dev>
References: <550937@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550937#issuecomment-5748872659
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 550937 --extra-nixpkgs-config '{ allowUnfree = true; cudaSupport = true; }' --additional-package python313Packages.cuda-cccl.gpuCheck --additional-package python314Packages.cuda-cccl.gpuCheck`
Commit: `5088bc9cc3fc824cb96087bd54ae9f68ab1fb982`

---
### `x86_64-linux`

  ✅ 4 packages built:

- python314Packages.cuda-cccl.gpuCheck
- python313Packages.cuda-cccl.gpuCheck
- python313Packages.cuda-cccl
- python314Packages.cuda-cccl
