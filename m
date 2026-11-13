From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] home-assistant-custom-components.garmin_connect: 3.0.22 -> 3.1.0
Date: Fri, 13 Nov 2026 07:04:44 +0000
Message-ID: <587458.c6846530266@nixpkgs.nixlore.dev>
In-Reply-To: <587458@nixpkgs.nixlore.dev>
References: <587458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587458#issuecomment-6846530266
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b235b9e`](https://github.com/Defelo/nixpkgs-review-gha/commit/b235b9e4da123d6dafc1fa91a2ff039ff900e49d))

Command: `nixpkgs-review pr 587458`
Commit: [`34248a74d5b5a95804cc46da6071cac660c221bb`](https://github.com/NixOS/nixpkgs/commit/34248a74d5b5a95804cc46da6071cac660c221bb) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/34248a74d5b5a95804cc46da6071cac660c221bb..pull/587458/head))
Merge: [`3ee5534cf10a7f0b45eab85998a84a37a299466c`](https://github.com/NixOS/nixpkgs/commit/3ee5534cf10a7f0b45eab85998a84a37a299466c)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/43382915384/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/pi12i70zg16y21g94xjmcnmaxbsi0dpd-python3.14-cyberjunky-garmin_connect-3.1.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/pllxdrc8vbs6369xfidpdf9qx015cds3-python3.14-cyberjunky-garmin_connect-3.1.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- home-assistant-custom-components.garmin_connect

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- home-assistant-custom-components.garmin_connect
