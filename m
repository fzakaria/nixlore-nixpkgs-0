From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.llama-index-readers-weather: 0.5.0 -> 0.6.0
Date: Fri, 23 Oct 2026 04:09:39 +0000
Message-ID: <559552.c6357157743@nixpkgs.nixlore.dev>
In-Reply-To: <559552@nixpkgs.nixlore.dev>
References: <559552@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559552#issuecomment-6357157743
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 559552`
Commit: [`886e9f1b9da27b7626069b95a8f23c228e94ea01`](https://github.com/NixOS/nixpkgs/commit/886e9f1b9da27b7626069b95a8f23c228e94ea01) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/886e9f1b9da27b7626069b95a8f23c228e94ea01..pull/559552/head))
Merge: [`d81fec5b921e3bd71300dc7994881c665478748d`](https://github.com/NixOS/nixpkgs/commit/d81fec5b921e3bd71300dc7994881c665478748d)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39887918543/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/jf2waz63ddkshw3ccddkcbq2v4a4lxya-python3.14-llama-index-readers-weather-0.6.0 \
  /nix/store/y6w0x7qc93gysa471i0cw1gbx45g6xff-python3.13-llama-index-readers-weather-0.6.0-dist \
  /nix/store/6br2gvffznb85y9l17r9cgpc1afbb7a3-python3.13-llama-index-readers-weather-0.6.0 \
  /nix/store/zwhx6zh86kkspcciwfzvx5qfj7wapc21-python3.14-llama-index-readers-weather-0.6.0-dist
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/y4fidm77mj4g19idzbvx2ji7xa0w6inr-python3.14-llama-index-readers-weather-0.6.0-dist \
  /nix/store/qx1jfysry07sfr8jf01czbl12ssw7dzm-python3.13-llama-index-readers-weather-0.6.0 \
  /nix/store/fy3w7r3r0lahb9nwlljg7n67hmcy8hnm-python3.13-llama-index-readers-weather-0.6.0-dist \
  /nix/store/7rs1kyiwzww5ysmk992ljxry4ks0s2j1-python3.14-llama-index-readers-weather-0.6.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/31pclmvqggc79p1xk5wycwk2h1y5yqan-python3.14-llama-index-readers-weather-0.6.0-dist \
  /nix/store/lrpixbm0jfvcp8810xb8pdwck2h7drhd-python3.14-llama-index-readers-weather-0.6.0 \
  /nix/store/q63ghifva5ycz3yfldizqsyfrjblfbh7-python3.13-llama-index-readers-weather-0.6.0 \
  /nix/store/sy3q2aiks292m9vlsix230q2wd67x6hc-python3.13-llama-index-readers-weather-0.6.0-dist
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- python313Packages.llama-index-readers-weather
- python314Packages.llama-index-readers-weather

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- python313Packages.llama-index-readers-weather
- python314Packages.llama-index-readers-weather

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 2 packages built:

- python313Packages.llama-index-readers-weather
- python314Packages.llama-index-readers-weather
