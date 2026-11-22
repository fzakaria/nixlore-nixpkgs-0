From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] terraform-providers.keycloak_keycloak: 5.10.0 -> 5.11.0
Date: Sun, 22 Nov 2026 20:40:59 +0000
Message-ID: <591664.c7085463745@nixpkgs.nixlore.dev>
In-Reply-To: <591664@nixpkgs.nixlore.dev>
References: <591664@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591664#issuecomment-7085463745
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 591664`
Commit: [`217c3dc113038d7c694c9e49a38b765eb45024d6`](https://github.com/NixOS/nixpkgs/commit/217c3dc113038d7c694c9e49a38b765eb45024d6) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/217c3dc113038d7c694c9e49a38b765eb45024d6..pull/591664/head))
Merge: [`74fe246f3c7a664044982847942b7afb8ac9f84f`](https://github.com/NixOS/nixpkgs/commit/74fe246f3c7a664044982847942b7afb8ac9f84f)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/45067313502/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/icli1n43y3rxykxx951982iyy8ki5i4n-terraform-provider-keycloak-5.11.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/z4qc8cjwpc214k64vmpi3f8727p66na7-terraform-provider-keycloak-5.11.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/iksgwsncz1g0rqxjn0s4wfdd5vd5ag01-terraform-provider-keycloak-5.11.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- terraform-providers.keycloak_keycloak

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- terraform-providers.keycloak_keycloak

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- terraform-providers.keycloak_keycloak
