From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] home-assistant-custom-lovelace-modules.sonos-card: 10.8.5 -> 10.8.6
Date: Tue, 03 Nov 2026 03:57:07 +0000
Message-ID: <582524.c6595058844@nixpkgs.nixlore.dev>
In-Reply-To: <582524@nixpkgs.nixlore.dev>
References: <582524@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582524#issuecomment-6595058844
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 582524`
Commit: [`b6f175c19b9e14ccbfa06de7a033b1841597bd66`](https://github.com/NixOS/nixpkgs/commit/b6f175c19b9e14ccbfa06de7a033b1841597bd66) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/b6f175c19b9e14ccbfa06de7a033b1841597bd66..pull/582524/head))
Merge: [`e0d939e8b98d006f52e6d1d1fb4a6775d3cd1b9f`](https://github.com/NixOS/nixpkgs/commit/e0d939e8b98d006f52e6d1d1fb4a6775d3cd1b9f)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41574803330/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/97jlwpjfrzjx49cgcbq9mi2q7mdjwii1-sonos-card-10.8.6
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/nryz1j9xdgipyrsicvr5zckxv6r9wdjg-sonos-card-10.8.6
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/wxia1sc7pl503qj4ldnrhinf99jxilij-sonos-card-10.8.6
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- home-assistant-custom-lovelace-modules.sonos-card

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- home-assistant-custom-lovelace-modules.sonos-card

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- home-assistant-custom-lovelace-modules.sonos-card
