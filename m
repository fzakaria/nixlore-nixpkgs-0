From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zoraxy: 3.3.1 -> 3.3.5
Date: Fri, 23 Oct 2026 06:30:02 +0000
Message-ID: <556293.c6358950767@nixpkgs.nixlore.dev>
In-Reply-To: <556293@nixpkgs.nixlore.dev>
References: <556293@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556293#issuecomment-6358950767
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 556293`
Commit: [`98a3f93f2c42e7f96ab53482fc8218bcfcf9cb2d`](https://github.com/NixOS/nixpkgs/commit/98a3f93f2c42e7f96ab53482fc8218bcfcf9cb2d) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/98a3f93f2c42e7f96ab53482fc8218bcfcf9cb2d..pull/556293/head))
Merge: [`d81ecb6068d6b0acc161ee76a7277556f8c87f22`](https://github.com/NixOS/nixpkgs/commit/d81ecb6068d6b0acc161ee76a7277556f8c87f22)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39911140645/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/v43m9l0naml78h7l3qq8714g6a3x4nsy-zoraxy-3.3.4
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/2jc9pfr61idvw5www0i1n5bdklf6c2lb-zoraxy-3.3.4
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- zoraxy

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- zoraxy

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
