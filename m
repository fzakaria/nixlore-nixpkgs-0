From: "kevincox" <kevincox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] vllm: 0.16.0 -> 0.24.0
Date: Tue, 04 Aug 2026 17:20:23 +0000
Message-ID: <498040.c5182375340@nixpkgs.nixlore.dev>
In-Reply-To: <498040@nixpkgs.nixlore.dev>
References: <498040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498040#issuecomment-5182375340
X-GitHub-Login: kevincox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also built `pkgsRcom.vllm`.

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 498040 --checkout commit`
Commit: `293b0b205eea70eaee8c988fd6b8ff72a593b91c`

---
### `x86_64-linux`

  :x: 2 packages failed to build:

- python313Packages.kserve
- python313Packages.torchrl

  :white_check_mark: 6 packages built:

- python313Packages.amd-aiter
- python313Packages.model-hosting-container-standards
- python313Packages.vllm
- python314Packages.amd-aiter
- python314Packages.model-hosting-container-standards
- vllm
