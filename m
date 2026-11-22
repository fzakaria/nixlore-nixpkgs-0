From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] terraform-providers.rancher_rancher2: 15.1.2 -> 15.3.0
Date: Sun, 22 Nov 2026 19:57:01 +0000
Message-ID: <591815.c7084808087@nixpkgs.nixlore.dev>
In-Reply-To: <591815@nixpkgs.nixlore.dev>
References: <591815@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591815#issuecomment-7084808087
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 591815`
Commit: [`46e8a595ec410deff0aff19ee2da8f4045c0d9ee`](https://github.com/NixOS/nixpkgs/commit/46e8a595ec410deff0aff19ee2da8f4045c0d9ee) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/46e8a595ec410deff0aff19ee2da8f4045c0d9ee..pull/591815/head))
Merge: [`db1d1f8780cb5d6e8303be5e476f8ebb24cf27be`](https://github.com/NixOS/nixpkgs/commit/db1d1f8780cb5d6e8303be5e476f8ebb24cf27be)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/45062896516/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/jznakbh9b7amcs0gsxhnrk522jddyf87-terraform-provider-rancher2-15.3.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/i8nbr98k2yz82gfc9sjp95y0kby0jpic-terraform-provider-rancher2-15.3.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/3j33qjk7c1j0a81vn54wbw0wm12k1cdi-terraform-provider-rancher2-15.3.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- terraform-providers.rancher_rancher2

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- terraform-providers.rancher_rancher2

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- terraform-providers.rancher_rancher2
