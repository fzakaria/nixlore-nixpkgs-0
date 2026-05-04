From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gpu-burn: better cudaCapability selection
Date: Mon, 04 May 2026 11:53:08 +0000
Message-ID: <516450.c4370796961@nixpkgs.nixlore.dev>
In-Reply-To: <516450@nixpkgs.nixlore.dev>
References: <516450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516450#issuecomment-4370796961
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 516450 --extra-nixpkgs-config '{ allowUnfree = true; cudaSupport = true; cudaCapabilities = ["8.9"]; }' --package gpu-burn`
Commit: `3e7e65b16390085be71a81f97abdc2e85a41d652`

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- gpu-burn

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- gpu-burn
