From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] portmaster: 2.2.4 -> 2.2.7
Date: Fri, 30 Oct 2026 06:20:00 +0000
Message-ID: <579477.c6516389779@nixpkgs.nixlore.dev>
In-Reply-To: <579477@nixpkgs.nixlore.dev>
References: <579477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579477#issuecomment-6516389779
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 579477`
Commit: [`1a7b1bf503403810f71af3d2e023b6cb0278266c`](https://github.com/NixOS/nixpkgs/commit/1a7b1bf503403810f71af3d2e023b6cb0278266c) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/1a7b1bf503403810f71af3d2e023b6cb0278266c..pull/579477/head))
Merge: [`9887f6aeb9e12b76fefe4c30dd97d37e03395f34`](https://github.com/NixOS/nixpkgs/commit/9887f6aeb9e12b76fefe4c30dd97d37e03395f34)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41012409551/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/niprn6ljxxv8qdhchcgkrs80q7y1kkfd-portmaster-2.2.7
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/kxnyf56vskk5grqb0s269aqmyk3yzlcc-portmaster-2.2.7
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- portmaster

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- portmaster
