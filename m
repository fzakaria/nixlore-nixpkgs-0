From: "anund" <anund@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.comfy-kitchen: add rocm build support
Date: Mon, 12 Oct 2026 04:59:46 +0000
Message-ID: <562637.c6118046631@nixpkgs.nixlore.dev>
In-Reply-To: <562637@nixpkgs.nixlore.dev>
References: <562637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562637#issuecomment-6118046631
X-GitHub-Login: anund
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changed to accept `gpuTargets` and rebased.
## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review --extra-nixpkgs-config '{ rocmSupport = true; }'`
Commit: `be6ee605b56b8e84c02cdf8e4ea2013c07f3bd60`

---
### `x86_64-linux`

  ✅ 3 packages built:

- python314Packages.comfy-kitchen
- python313Packages.comfy-kitchen
- comfyui
