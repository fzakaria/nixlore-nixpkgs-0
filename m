From: "kevincox" <kevincox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] vllm: 0.16.0 -> 0.24.0
Date: Tue, 30 Jun 2026 16:47:18 +0000
Message-ID: <498040.c4845889870@nixpkgs.nixlore.dev>
In-Reply-To: <498040@nixpkgs.nixlore.dev>
References: <498040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498040#issuecomment-4845889870
X-GitHub-Login: kevincox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This still doesn't build for me. Is this building for you? Am I supposed to do something unusual to get this working?

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 498040 --checkout commit`
Commit: `97406f489a7827bba9c81f807f4c3a245e0f2282`

---
### `x86_64-linux`

  :x: 3 packages failed to build:

- python313Packages.kserve
- python313Packages.torchrl
- vllm (python313Packages.vllm)
