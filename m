From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mosdepth: 0.3.14 -> 0.3.15
Date: Fri, 30 Oct 2026 05:18:49 +0000
Message-ID: <580587.c6515606841@nixpkgs.nixlore.dev>
In-Reply-To: <580587@nixpkgs.nixlore.dev>
References: <580587@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580587#issuecomment-6515606841
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 580587`
Commit: [`214309477b3e91d425da8cf0a4eeb89f19c7e32c`](https://github.com/NixOS/nixpkgs/commit/214309477b3e91d425da8cf0a4eeb89f19c7e32c) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/214309477b3e91d425da8cf0a4eeb89f19c7e32c..pull/580587/head))
Merge: [`e0413625c358948ad0f0deb642daa51cae6ff6f7`](https://github.com/NixOS/nixpkgs/commit/e0413625c358948ad0f0deb642daa51cae6ff6f7)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41007553110/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/zj452gikc2lr1xbwsq8a4qm0aq0fwc8d-mosdepth-0.3.15
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/cmblv87ispvl9zkq55ip3mfjqrinqmdp-mosdepth-0.3.15
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- mosdepth

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- mosdepth
