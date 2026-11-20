From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] terraform-providers.auth0_auth0: 1.60.0 -> 1.63.0
Date: Fri, 20 Nov 2026 20:57:49 +0000
Message-ID: <590813.c7050447802@nixpkgs.nixlore.dev>
In-Reply-To: <590813@nixpkgs.nixlore.dev>
References: <590813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590813#issuecomment-7050447802
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`d1a8f12`](https://github.com/Defelo/nixpkgs-review-gha/commit/d1a8f12f19666c2a2eb24e4f45346b792673e3f0))

Command: `nixpkgs-review pr 590813`
Commit: [`53833a974baaafc297afd6aff44add0a65baa755`](https://github.com/NixOS/nixpkgs/commit/53833a974baaafc297afd6aff44add0a65baa755) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/53833a974baaafc297afd6aff44add0a65baa755..pull/590813/head))
Merge: [`591b13759a749e65bdc9c43f0bad32a2127595ef`](https://github.com/NixOS/nixpkgs/commit/591b13759a749e65bdc9c43f0bad32a2127595ef)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/44814668417/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/604mzlp0c8i7zzbsmfrsfg22sdra10vm-terraform-provider-auth0-1.63.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/1m4d0bcn02p3kwk3cssdg1g3md91b4r2-terraform-provider-auth0-1.63.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/ski9ahzb3hjh8wsr6m1iqca7ijzg4dpn-terraform-provider-auth0-1.63.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- terraform-providers.auth0_auth0

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- terraform-providers.auth0_auth0

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- terraform-providers.auth0_auth0
