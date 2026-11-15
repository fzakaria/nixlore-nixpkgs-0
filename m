From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.xformers: 0.0.35 -> 0.0.36
Date: Sun, 15 Nov 2026 18:42:40 +0000
Message-ID: <588534.c6899368784@nixpkgs.nixlore.dev>
In-Reply-To: <588534@nixpkgs.nixlore.dev>
References: <588534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588534#issuecomment-6899368784
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 588534 --extra-nixpkgs-config '{ allowUnfree = true; cudaSupport = true; }'`
Commit: `4a05deef7d965c1eefbb95bfd811a25cb9483f75`

---
### `x86_64-linux`

  ⏩ 6 packages marked as broken and skipped:

- vllm
- python313Packages.vllm
- python314Packages.vllm
- python313Packages.kserve
- python314Packages.kserve
- python313Packages.torchrl

  ✅ 9 packages built:

- python314Packages.mslk
- mistral-inference
- python313Packages.mslk
- python314Packages.mistral-inference
- python314Packages.xformers
- python313Packages.xformers
- python313Packages.unsloth
- python313Packages.mistral-inference
- python314Packages.unsloth
