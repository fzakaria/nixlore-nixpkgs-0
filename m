From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] shairport-sync-airplay2: 5.6.2 -> 5.6.3
Date: Wed, 11 Nov 2026 10:50:55 +0000
Message-ID: <586104.c6793840140@nixpkgs.nixlore.dev>
In-Reply-To: <586104@nixpkgs.nixlore.dev>
References: <586104@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586104#issuecomment-6793840140
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b235b9e`](https://github.com/Defelo/nixpkgs-review-gha/commit/b235b9e4da123d6dafc1fa91a2ff039ff900e49d))

Command: `nixpkgs-review pr 586104`
Commit: [`3f988376836fec7d63ddc93fffa53a41fb777097`](https://github.com/NixOS/nixpkgs/commit/3f988376836fec7d63ddc93fffa53a41fb777097) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/3f988376836fec7d63ddc93fffa53a41fb777097..pull/586104/head))
Merge: [`44cb28416f811ccab6f33d274c3fed764c35e72b`](https://github.com/NixOS/nixpkgs/commit/44cb28416f811ccab6f33d274c3fed764c35e72b)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/43006615908/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/cn080v3wcxak5cllqwvdprajz1x714lh-shairport-sync-5.6.3 \
  /nix/store/1smwhjlaaqkm8q37y4072rlqv2q028bv-shairport-sync-5.6.3
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/lzh5rh3vplfqs9gkgirp25r4lnn7havs-shairport-sync-5.6.3 \
  /nix/store/4090cp91k0xz9hswp49ii53b3ps9vg3x-shairport-sync-5.6.3
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- shairport-sync
- shairport-sync-airplay2

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- shairport-sync
- shairport-sync-airplay2
