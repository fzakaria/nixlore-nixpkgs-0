From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] automatic-timezoned: 2.0.162 -> 2.0.164
Date: Tue, 03 Nov 2026 04:08:28 +0000
Message-ID: <582433.c6595205750@nixpkgs.nixlore.dev>
In-Reply-To: <582433@nixpkgs.nixlore.dev>
References: <582433@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582433#issuecomment-6595205750
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 582433`
Commit: [`90020fbad0458e8deb3c381d7808c78603c62111`](https://github.com/NixOS/nixpkgs/commit/90020fbad0458e8deb3c381d7808c78603c62111) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/90020fbad0458e8deb3c381d7808c78603c62111..pull/582433/head))
Merge: [`9ef79edd315f53c07b64c04de5db042dc15bab54`](https://github.com/NixOS/nixpkgs/commit/9ef79edd315f53c07b64c04de5db042dc15bab54)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41575849353/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/1d1arhxm9hg1hh2c49hc4wgan0kpwr6x-automatic-timezoned-2.0.164
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/g4dqsbpk5z2m82gx2vxm4cx136yi7w1h-automatic-timezoned-2.0.164
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- automatic-timezoned

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- automatic-timezoned
