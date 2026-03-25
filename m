From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.xformers: 0.0.30 -> 0.0.35
Date: Wed, 25 Mar 2026 00:32:46 +0000
Message-ID: <502963.c4122338232@nixpkgs.nixlore.dev>
In-Reply-To: <502963@nixpkgs.nixlore.dev>
References: <502963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502963#issuecomment-4122338232
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 502963 --skip-package-regex .*torchrl`
Commit: `d2dcbe90b81f6764dffda27e4ff744dd42017773`

---
### `x86_64-linux`

  :x: 2 packages failed to build:

- python313Packages.unsloth
- python313Packages.unsloth.dist

  :white_check_mark: 8 packages built:

- python313Packages.kserve
- python313Packages.kserve.dist
- vllm (python313Packages.vllm)
- vllm.dist (python313Packages.vllm.dist)
- python313Packages.xformers
- python313Packages.xformers.dist
- python314Packages.xformers
- python314Packages.xformers.dist

---
### `aarch64-linux`

  :x: 2 packages failed to build:

- python313Packages.unsloth
- python313Packages.unsloth.dist

  :white_check_mark: 4 packages built:

- python313Packages.xformers
- python313Packages.xformers.dist
- python314Packages.xformers
- python314Packages.xformers.dist
