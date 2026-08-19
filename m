From: "4evy" <4evy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] koboldcpp: refactor, 1.119 -> 1.124
Date: Wed, 19 Aug 2026 12:49:22 +0000
Message-ID: <537338.c5342329106@nixpkgs.nixlore.dev>
In-Reply-To: <537338@nixpkgs.nixlore.dev>
References: <537338@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537338#issuecomment-5342329106
X-GitHub-Login: 4evy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b0ab82d`](https://github.com/Defelo/nixpkgs-review-gha/commit/b0ab82d778a1d560a28162740e63d23dad3e546c))

Command: `nixpkgs-review pr 537338`
Commit: [`306f3f35d5e446743871358da89a54a5f601a040`](https://github.com/NixOS/nixpkgs/commit/306f3f35d5e446743871358da89a54a5f601a040) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/306f3f35d5e446743871358da89a54a5f601a040..pull/537338/head))
Merge: [`8cabb343fa7cbf2af84279b8c58fc3263f5af61c`](https://github.com/NixOS/nixpkgs/commit/8cabb343fa7cbf2af84279b8c58fc3263f5af61c)

Logs: https://github.com/4evy/nixpkgs-review-gha/actions/runs/32246623856/attempts/1

---
### `x86_64-linux`

  :x: 1 package failed to build:

- koboldcpp-rocm

  :white_check_mark: 3 packages built:

- koboldcpp
- koboldcpp-cuda
- koboldcpp-vulkan

---
### `aarch64-linux`

  :white_check_mark: 3 packages built:

- koboldcpp
- koboldcpp-cuda
- koboldcpp-vulkan

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 3 packages built:

- koboldcpp
- koboldcpp-metal
- koboldcpp-vulkan
