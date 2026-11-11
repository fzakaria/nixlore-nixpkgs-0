From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cargo-sort-derives: 0.14.1 -> 0.15.0
Date: Wed, 11 Nov 2026 10:55:00 +0000
Message-ID: <586537.c6793924345@nixpkgs.nixlore.dev>
In-Reply-To: <586537@nixpkgs.nixlore.dev>
References: <586537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586537#issuecomment-6793924345
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b235b9e`](https://github.com/Defelo/nixpkgs-review-gha/commit/b235b9e4da123d6dafc1fa91a2ff039ff900e49d))

Command: `nixpkgs-review pr 586537`
Commit: [`aca029fd57533770a42cfe9368c1fcb9f1b17e35`](https://github.com/NixOS/nixpkgs/commit/aca029fd57533770a42cfe9368c1fcb9f1b17e35) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/aca029fd57533770a42cfe9368c1fcb9f1b17e35..pull/586537/head))
Merge: [`7803f9b112bac535f825a6f68486a416ba78644f`](https://github.com/NixOS/nixpkgs/commit/7803f9b112bac535f825a6f68486a416ba78644f)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/43006067294/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/4ppasq4agb5qzimk0kc0a299zza5q8p4-cargo-sort-derives-0.15.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/iq7rsivm35gci6qdcfcjyvs4qlcp3db8-cargo-sort-derives-0.15.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/vzcq581414crbw0zg6hg3vkn7y4jm474-cargo-sort-derives-0.15.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- cargo-sort-derives

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- cargo-sort-derives

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- cargo-sort-derives
