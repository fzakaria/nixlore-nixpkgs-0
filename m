From: "LunNova" <LunNova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rocmPackages.rocm-runtime: fix build with gcc15
Date: Thu, 04 Dec 2025 20:19:43 +0000
Message-ID: <467795.c3614173655@nixpkgs.nixlore.dev>
In-Reply-To: <467795@nixpkgs.nixlore.dev>
References: <467795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467795#issuecomment-3614173655
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 467795 --package rocmPackages.rocm-runtime --package rocmPackages.clr`
Commit: `083d516ae413527dfe385c0b21d51a52a6ad78f0`

---
### `x86_64-linux`

  :white_check_mark: 5 packages built:

- rocmPackages.clr
- rocmPackages.clr.debug (rocmPackages.clr.debug.debug, rocmPackages.clr.debug.icd)
- rocmPackages.clr.icd (rocmPackages.clr.icd.debug, rocmPackages.clr.icd.icd)
- rocmPackages.rocm-runtime
- rocmPackages.rocm-runtime.debug (rocmPackages.rocm-runtime.debug.debug)
