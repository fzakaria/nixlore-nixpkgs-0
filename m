From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.flash-attn: fix cudaCapabilities handling
Date: Mon, 02 Nov 2026 22:21:51 +0000
Message-ID: <582424.c6589955333@nixpkgs.nixlore.dev>
In-Reply-To: <582424@nixpkgs.nixlore.dev>
References: <582424@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582424#issuecomment-6589955333
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 582424 --extra-nixpkgs-config '{ allowUnfree = true; cudaSupport = true; }'`
Commit: `1d60ab1868aa79e171525cd3bbe5bb38aff0ea70`

---
### `x86_64-linux`

  ✅ 2 packages built:

- python313Packages.flash-attn
- python314Packages.flash-attn
