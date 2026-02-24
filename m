From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.compressed-tensors: fix build, adopt
Date: Tue, 24 Feb 2026 21:01:33 +0000
Message-ID: <493778.c3954705460@nixpkgs.nixlore.dev>
In-Reply-To: <493778@nixpkgs.nixlore.dev>
References: <493778@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493778#issuecomment-3954705460
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 493778`
Commit: `d845ec5e530facecbb8658a2d06f319f9f8b2358`

---
### `x86_64-linux`

  :x: 6 packages failed to build:

- python313Packages.kserve
- python313Packages.kserve.dist
- python313Packages.torchrl
- python313Packages.torchrl.dist
- vllm (python313Packages.vllm)
- vllm.dist (python313Packages.vllm.dist)

  :white_check_mark: 2 packages built:

- python313Packages.compressed-tensors
- python313Packages.compressed-tensors.dist
