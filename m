From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.ale-py: add missing nvcc to fix CUDA build
Date: Mon, 06 Jul 2026 16:01:59 +0000
Message-ID: <538995.c4894919994@nixpkgs.nixlore.dev>
In-Reply-To: <538995@nixpkgs.nixlore.dev>
References: <538995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538995#issuecomment-4894919994
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 538995 --extra-nixpkgs-config '{ allowUnfree = true; cudaSupport = true; }'`
Commit: `0898e3e770df8ccdbf003c125f376dfc3e95054d`

---
### `x86_64-linux`

  :white_check_mark: 4 packages built:

- python313Packages.ale-py
- python313Packages.shimmy
- python313Packages.stable-baselines3
- python313Packages.vmas
