From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tiny-cuda-nn: fix build
Date: Thu, 30 Jul 2026 09:27:29 +0000
Message-ID: <541375.c5129033151@nixpkgs.nixlore.dev>
In-Reply-To: <541375@nixpkgs.nixlore.dev>
References: <541375@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541375#issuecomment-5129033151
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 541375 --extra-nixpkgs-config '{ allowUnfree = true; cudaSupport = true; }'`
Commit: `74e93976ac41f9da6bbf9895e83ed77e16173de6`

---
### `x86_64-linux`

  :white_check_mark: 3 packages built:

- python313Packages.tiny-cuda-nn
- python314Packages.tiny-cuda-nn
- tiny-cuda-nn
