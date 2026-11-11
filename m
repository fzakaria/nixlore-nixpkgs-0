From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sstorytime: 1.0.0-unstable-2026-10-28 -> 1.0.0-unstable-2026-11-22
Date: Wed, 11 Nov 2026 10:19:46 +0000
Message-ID: <586646.c6793227455@nixpkgs.nixlore.dev>
In-Reply-To: <586646@nixpkgs.nixlore.dev>
References: <586646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586646#issuecomment-6793227455
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b235b9e`](https://github.com/Defelo/nixpkgs-review-gha/commit/b235b9e4da123d6dafc1fa91a2ff039ff900e49d))

Command: `nixpkgs-review pr 586646`
Commit: [`79c8a46a5be9c4da5d7b729a630b967cabddf895`](https://github.com/NixOS/nixpkgs/commit/79c8a46a5be9c4da5d7b729a630b967cabddf895) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/79c8a46a5be9c4da5d7b729a630b967cabddf895..pull/586646/head))
Merge: [`144f4153bbd955d6d34034f0be1e7ab94b61a9ec`](https://github.com/NixOS/nixpkgs/commit/144f4153bbd955d6d34034f0be1e7ab94b61a9ec)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/43002295776/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/i16p4y66l64d2wnw2h32nhf0x734wwvk-sstorytime-1.0.0-unstable-2026-11-09-examples \
  /nix/store/7pkdnvb9j4mx1bb3ir4b5j3bfr2zzdan-sstorytime-1.0.0-unstable-2026-11-09
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/3zg1zwak1083hf07rj0ydcjra0xkl5g8-sstorytime-1.0.0-unstable-2026-11-09-examples \
  /nix/store/ymzp8h3vfa3dshjkldlcq5ag28bc1ga9-sstorytime-1.0.0-unstable-2026-11-09
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- sstorytime

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- sstorytime
