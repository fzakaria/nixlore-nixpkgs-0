From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] iotop-c: 1.32 -> 1.33
Date: Tue, 03 Nov 2026 04:17:49 +0000
Message-ID: <582358.c6595327687@nixpkgs.nixlore.dev>
In-Reply-To: <582358@nixpkgs.nixlore.dev>
References: <582358@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582358#issuecomment-6595327687
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 582358`
Commit: [`c447599b986e1e793880b6517d56b6a746ef3c66`](https://github.com/NixOS/nixpkgs/commit/c447599b986e1e793880b6517d56b6a746ef3c66) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/c447599b986e1e793880b6517d56b6a746ef3c66..pull/582358/head))
Merge: [`5aafb2472544578fde6f81dae317f4b874d0dd05`](https://github.com/NixOS/nixpkgs/commit/5aafb2472544578fde6f81dae317f4b874d0dd05)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41577065437/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/9wnqv6k3ghfk70mfxc35b6cmd4hpxi1k-iotop-c-1.33
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/h31nckq7nnppz5qrgk89727f6kvqwdvn-iotop-c-1.33
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- iotop-c

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- iotop-c
