From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flat-remix-gnome: 20250926 -> 20261117
Date: Wed, 18 Nov 2026 18:39:26 +0000
Message-ID: <589500.c6988020226@nixpkgs.nixlore.dev>
In-Reply-To: <589500@nixpkgs.nixlore.dev>
References: <589500@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589500#issuecomment-6988020226
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b235b9e`](https://github.com/Defelo/nixpkgs-review-gha/commit/b235b9e4da123d6dafc1fa91a2ff039ff900e49d))

Command: `nixpkgs-review pr 589500`
Commit: [`66d7b1bd3205d256c8221cff4608c6d01620f962`](https://github.com/NixOS/nixpkgs/commit/66d7b1bd3205d256c8221cff4608c6d01620f962) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/66d7b1bd3205d256c8221cff4608c6d01620f962..pull/589500/head))
Merge: [`a20f38a375c645f20b3deeffd077fe76af8d019c`](https://github.com/NixOS/nixpkgs/commit/a20f38a375c645f20b3deeffd077fe76af8d019c)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/44371751849/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/jrmv50wgw2cbf6lzdzk4wny250n9xm3s-flat-remix-gnome-20261117
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/80cmjsr57drfkfj9yw9x0snqp59cqy35-flat-remix-gnome-20261117
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- flat-remix-gnome

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- flat-remix-gnome
