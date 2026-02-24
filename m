From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.gguf: 7789 -> 8145
Date: Tue, 24 Feb 2026 20:10:46 +0000
Message-ID: <493767.c3954462810@nixpkgs.nixlore.dev>
In-Reply-To: <493767@nixpkgs.nixlore.dev>
References: <493767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493767#issuecomment-3954462810
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 493767`
Commit: `551a50d5814035585421be287107872f98f2eda4`

---
### `x86_64-linux`

  :x: 6 packages failed to build:

- python313Packages.kserve
- python313Packages.kserve.dist
- python313Packages.torchrl
- python313Packages.torchrl.dist
- vllm (python313Packages.vllm)
- vllm.dist (python313Packages.vllm.dist)

  :white_check_mark: 4 packages built:

- python313Packages.gguf
- python313Packages.gguf.dist
- python314Packages.gguf
- python314Packages.gguf.dist
