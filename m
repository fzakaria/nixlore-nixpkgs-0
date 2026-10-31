From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pokemmo: 32920 -> 34702
Date: Sat, 31 Oct 2026 11:11:01 +0000
Message-ID: <581239.c6542626225@nixpkgs.nixlore.dev>
In-Reply-To: <581239@nixpkgs.nixlore.dev>
References: <581239@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581239#issuecomment-6542626225
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 581239`
Commit: [`efebe25f88926f46fa24bd64697393642e17e265`](https://github.com/NixOS/nixpkgs/commit/efebe25f88926f46fa24bd64697393642e17e265) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/efebe25f88926f46fa24bd64697393642e17e265..pull/581239/head))
Merge: [`f821c85387b9c077e427882524756f079fc1ab47`](https://github.com/NixOS/nixpkgs/commit/f821c85387b9c077e427882524756f079fc1ab47)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41193154771/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/hrzwhj9y3pzj464jnz3dqcmhjky7rybw-pokemmo-34702
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/bwm8pl4m3rknk8jyrybzi36071msh82j-pokemmo-34702
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/87cxmik44ivjg8kjq37cn4yrsw3sz6sd-pokemmo-34702
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- pokemmo

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- pokemmo

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- pokemmo
