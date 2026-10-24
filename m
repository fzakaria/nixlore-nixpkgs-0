From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stylelint: 17.14.1 -> 18.0.0-next.0
Date: Sat, 24 Oct 2026 23:52:27 +0000
Message-ID: <577867.c6391091808@nixpkgs.nixlore.dev>
In-Reply-To: <577867@nixpkgs.nixlore.dev>
References: <577867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577867#issuecomment-6391091808
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 577867`
Commit: [`5bac0ad79542b4c50e18ec531c7f6eb68d74c328`](https://github.com/NixOS/nixpkgs/commit/5bac0ad79542b4c50e18ec531c7f6eb68d74c328) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/5bac0ad79542b4c50e18ec531c7f6eb68d74c328..pull/577867/head))
Merge: [`26f9c06ed82e6351bfcf4ae3b05cd7911ed4326f`](https://github.com/NixOS/nixpkgs/commit/26f9c06ed82e6351bfcf4ae3b05cd7911ed4326f)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/40143627221/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/lfdi3np837if1gikjv93476q4km16yn0-stylelint-18.0.0-next.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/am5d7nfwbr2va02kxq0jxvll58xm9q4h-stylelint-18.0.0-next.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/jzvcn1qsg4w84l8bg627zskcazxb18n0-stylelint-18.0.0-next.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- stylelint

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- stylelint

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- stylelint
