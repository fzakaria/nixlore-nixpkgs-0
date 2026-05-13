From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cudaPackages.libcusolvermp: fix build
Date: Wed, 13 May 2026 14:33:51 +0000
Message-ID: <519810.c4442087033@nixpkgs.nixlore.dev>
In-Reply-To: <519810@nixpkgs.nixlore.dev>
References: <519810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519810#issuecomment-4442087033
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 519810 --extra-nixpkgs-config '{ allowUnfree = true; cudaSupport = true; }' --package cudaPackages.libcusolvermp`
Commit: `a2baf7bb693c314782b07c5e649b41bf979eb325`

---
### `x86_64-linux`

  :white_check_mark: 4 packages built:

- cudaPackages.libcusolvermp
- cudaPackages.libcusolvermp.dev (cudaPackages.libcusolvermp.dev.dev, cudaPackages.libcusolvermp.dev.include, cudaPackages.libcusolvermp.dev.lib)
- cudaPackages.libcusolvermp.include (cudaPackages.libcusolvermp.include.dev, cudaPackages.libcusolvermp.include.include, cudaPackages.libcusolvermp.include.lib)
- cudaPackages.libcusolvermp.lib (cudaPackages.libcusolvermp.lib.dev, cudaPackages.libcusolvermp.lib.include, cudaPackages.libcusolvermp.lib.lib)
