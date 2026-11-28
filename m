From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.intesis-gw-modbus: 0.3.1 -> 0.3.2
Date: Sat, 28 Nov 2026 02:43:03 +0000
Message-ID: <594409.c7232548231@nixpkgs.nixlore.dev>
In-Reply-To: <594409@nixpkgs.nixlore.dev>
References: <594409@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594409#issuecomment-7232548231
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 594409`
Commit: [`fed4f3c115b8c8c51ad326e18616a9503d36d57c`](https://github.com/NixOS/nixpkgs/commit/fed4f3c115b8c8c51ad326e18616a9503d36d57c) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/fed4f3c115b8c8c51ad326e18616a9503d36d57c..pull/594409/head))
Merge: [`402191540cfe923d64cee1a7cf223959b4790851`](https://github.com/NixOS/nixpkgs/commit/402191540cfe923d64cee1a7cf223959b4790851)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/46099211876/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/lnja92vs4aqw1r0v1vg0m0ybji2dk2qs-python3.13-intesis-gw-modbus-0.3.2 \
  /nix/store/b9dyjr65x9bwxd64b137ap4pc3a2mpza-python3.14-intesis-gw-modbus-0.3.2 \
  /nix/store/gindar0jh3xzw5xwmidzybiwqblqv5dz-python3.14-intesis-gw-modbus-0.3.2-dist \
  /nix/store/f9fdlfrq7md2q0vhpvrcy6zrkml780yv-python3.13-intesis-gw-modbus-0.3.2-dist
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/i27fwkpnhvqvzg949akdg8ap6a19acyk-python3.14-intesis-gw-modbus-0.3.2 \
  /nix/store/71rddmy4crgmwk14df85dz9xqna5cpnk-python3.14-intesis-gw-modbus-0.3.2-dist \
  /nix/store/89b8xwlrp1vvrszs8m260zp57w0rmc7h-python3.13-intesis-gw-modbus-0.3.2 \
  /nix/store/4bmfy9fx9zay6xafqqx9h6164i63lx1p-python3.13-intesis-gw-modbus-0.3.2-dist
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- python313Packages.intesis-gw-modbus
- python314Packages.intesis-gw-modbus

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- python313Packages.intesis-gw-modbus
- python314Packages.intesis-gw-modbus
