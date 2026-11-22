From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] terraform-providers.equinix_equinix: 5.3.1 -> 5.4.0
Date: Sun, 22 Nov 2026 20:00:25 +0000
Message-ID: <591800.c7084861514@nixpkgs.nixlore.dev>
In-Reply-To: <591800@nixpkgs.nixlore.dev>
References: <591800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591800#issuecomment-7084861514
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 591800`
Commit: [`6331a02171006f196b48386dd9772ffc5ecd60b1`](https://github.com/NixOS/nixpkgs/commit/6331a02171006f196b48386dd9772ffc5ecd60b1) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/6331a02171006f196b48386dd9772ffc5ecd60b1..pull/591800/head))
Merge: [`f76901b968562cacb008af0ebc186a6b7b6a5c93`](https://github.com/NixOS/nixpkgs/commit/f76901b968562cacb008af0ebc186a6b7b6a5c93)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/45063264111/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/s774g5n4z6fr3a76hdv24dhm4pc6f90h-terraform-provider-equinix-5.4.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/yms17i8ch1qfb2i31x978hx31g3ch377-terraform-provider-equinix-5.4.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/443wsy1mhqq6f70bqrmjb8jxs2fqx0m7-terraform-provider-equinix-5.4.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- terraform-providers.equinix_equinix

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- terraform-providers.equinix_equinix

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- terraform-providers.equinix_equinix
