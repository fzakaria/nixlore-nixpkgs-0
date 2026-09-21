From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] python3Packages.tokenspeed-mla: 0.1.5 -> 0.1.0
Date: Mon, 21 Sep 2026 21:19:00 +0000
Message-ID: <563508.c5767664547@nixpkgs.nixlore.dev>
In-Reply-To: <563508@nixpkgs.nixlore.dev>
References: <563508@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563508#issuecomment-5767664547
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 563508 --extra-nixpkgs-config '{ allowUnfree = true; cudaSupport = true; }'`
Commit: `fbfd0dd72db68d56bf50876eaeaf0a78473f245d`

---
### `x86_64-linux`

  ⏩ 6 packages marked as broken and skipped:

- vllm
- python313Packages.vllm
- python314Packages.vllm
- python314Packages.kserve
- python313Packages.kserve
- python313Packages.torchrl

  ✅ 9 packages built:

- python313Packages.tokenspeed-triton-bin
- tokenspeed-triton-llvm
- python314Packages.tokenspeed-triton-bin
- python313Packages.tokenspeed-triton
- python314Packages.tokenspeed-triton
- python314Packages.tokenspeed-mla
- python314Packages.tokenspeed-mla-bin
- python313Packages.tokenspeed-mla-bin
- python313Packages.tokenspeed-mla
