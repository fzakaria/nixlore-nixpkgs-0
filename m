From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wayshot: 1.6.0 -> 1.7.1-wayshot
Date: Wed, 11 Nov 2026 10:33:17 +0000
Message-ID: <586575.c6793492759@nixpkgs.nixlore.dev>
In-Reply-To: <586575@nixpkgs.nixlore.dev>
References: <586575@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586575#issuecomment-6793492759
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b235b9e`](https://github.com/Defelo/nixpkgs-review-gha/commit/b235b9e4da123d6dafc1fa91a2ff039ff900e49d))

Command: `nixpkgs-review pr 586575`
Commit: [`9a6a0e898c0014b54b010ea689a2eb42f20e5304`](https://github.com/NixOS/nixpkgs/commit/9a6a0e898c0014b54b010ea689a2eb42f20e5304) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/9a6a0e898c0014b54b010ea689a2eb42f20e5304..pull/586575/head))
Merge: [`d60c68f603b45383c7a5a281d6fe7865b15309ef`](https://github.com/NixOS/nixpkgs/commit/d60c68f603b45383c7a5a281d6fe7865b15309ef)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/43003468398/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/im65d9kgbw2dsidbrfswb0yq11fxca1z-wayshot-1.7.1-wayshot
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/2cbayak5nycs3dfj8vp12qk2i3sds0hl-wayshot-1.7.1-wayshot
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- wayshot

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- wayshot
