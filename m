From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] krankerl: 0.14.1 -> 0.14.3
Date: Mon, 16 Nov 2026 21:58:02 +0000
Message-ID: <588705.c6930616720@nixpkgs.nixlore.dev>
In-Reply-To: <588705@nixpkgs.nixlore.dev>
References: <588705@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588705#issuecomment-6930616720
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b235b9e`](https://github.com/Defelo/nixpkgs-review-gha/commit/b235b9e4da123d6dafc1fa91a2ff039ff900e49d))

Command: `nixpkgs-review pr 588705`
Commit: [`bdea764b445563041004118e3898ab9dcef265e3`](https://github.com/NixOS/nixpkgs/commit/bdea764b445563041004118e3898ab9dcef265e3) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/bdea764b445563041004118e3898ab9dcef265e3..pull/588705/head))
Merge: [`d1748f2e7ea8862b67f2528280df9e03af2b7936`](https://github.com/NixOS/nixpkgs/commit/d1748f2e7ea8862b67f2528280df9e03af2b7936)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/43964733730/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/3vslxvakya9sdlgnif5vrngjmfjx86pv-krankerl-0.14.3
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/g3935pmz6nr0v7l2m9xbn1py3nwyk45w-krankerl-0.14.3
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- krankerl

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- krankerl
