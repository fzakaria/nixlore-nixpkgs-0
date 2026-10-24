From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] obs-studio-plugins.obs-shaderfilter: 2.6.0 -> 2.6.1
Date: Sat, 24 Oct 2026 22:29:48 +0000
Message-ID: <578480.c6390342790@nixpkgs.nixlore.dev>
In-Reply-To: <578480@nixpkgs.nixlore.dev>
References: <578480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578480#issuecomment-6390342790
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 578480`
Commit: [`b69db81bdc17f4a755a8c7ddf7cc7b53526b791d`](https://github.com/NixOS/nixpkgs/commit/b69db81bdc17f4a755a8c7ddf7cc7b53526b791d) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/b69db81bdc17f4a755a8c7ddf7cc7b53526b791d..pull/578480/head))
Merge: [`a8a65e349195a59b3eb4ea4801f9427c5f0e03c3`](https://github.com/NixOS/nixpkgs/commit/a8a65e349195a59b3eb4ea4801f9427c5f0e03c3)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/40138615536/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/7da44lkl510kcxr6ahzi37nknmrvqwja-obs-shaderfilter-2.6.1
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/6rnhgbz3xyhhj7vxlr6hy6pscnk46xr7-obs-shaderfilter-2.6.1
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- obs-studio-plugins.obs-shaderfilter

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- obs-studio-plugins.obs-shaderfilter
