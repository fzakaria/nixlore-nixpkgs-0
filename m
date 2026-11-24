From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] inconsolata-lgc: 3.420 -> 4.000
Date: Tue, 24 Nov 2026 20:59:02 +0000
Message-ID: <592644.c7144318227@nixpkgs.nixlore.dev>
In-Reply-To: <592644@nixpkgs.nixlore.dev>
References: <592644@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592644#issuecomment-7144318227
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 592644`
Commit: [`caafe8547a114ba7d41bd0553f984cda4cbff438`](https://github.com/NixOS/nixpkgs/commit/caafe8547a114ba7d41bd0553f984cda4cbff438) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/caafe8547a114ba7d41bd0553f984cda4cbff438..pull/592644/head))
Merge: [`4f6ce9ae6217efb652fca47ee2020d4f478f55c8`](https://github.com/NixOS/nixpkgs/commit/4f6ce9ae6217efb652fca47ee2020d4f478f55c8)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/45480829456/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/qyybyad6fzcb15qam543l0pl2w76nvxp-inconsolata-lgc-4.000
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/m9sls092y47zwyh3iz6wpc7i77azxd0c-inconsolata-lgc-4.000
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/ydi6l7qad3j3azscwphlqfqgqqyjdr5k-inconsolata-lgc-4.000
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- inconsolata-lgc

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- inconsolata-lgc

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- inconsolata-lgc
