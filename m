From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.apex: fix CUDA capabilities selection in setup.py
Date: Sun, 07 Jun 2026 10:37:36 +0000
Message-ID: <525504.c4642235620@nixpkgs.nixlore.dev>
In-Reply-To: <525504@nixpkgs.nixlore.dev>
References: <525504@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525504#issuecomment-4642235620
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 525504 --extra-nixpkgs-config '{ allowUnfree = true; cudaSupport = true; }'`
Commit: `68b325de92b55b9c7c9ae392d25bccc442b0df98`

---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- python313Packages.apex
- python314Packages.apex
