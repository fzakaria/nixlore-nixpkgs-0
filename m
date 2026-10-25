From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] i2p: 2.13.0 -> 2.14.0
Date: Sun, 25 Oct 2026 00:25:34 +0000
Message-ID: <576834.c6391393691@nixpkgs.nixlore.dev>
In-Reply-To: <576834@nixpkgs.nixlore.dev>
References: <576834@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576834#issuecomment-6391393691
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 576834`
Commit: [`8c0fd722d3f4ed8e1c75749e26805152ed4b41db`](https://github.com/NixOS/nixpkgs/commit/8c0fd722d3f4ed8e1c75749e26805152ed4b41db) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/8c0fd722d3f4ed8e1c75749e26805152ed4b41db..pull/576834/head))
Merge: [`2b5fa601cf221853cf9b7f702cb62b991df72d4f`](https://github.com/NixOS/nixpkgs/commit/2b5fa601cf221853cf9b7f702cb62b991df72d4f)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/40146441834/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/2y6r43axfqvflsad6ih3z363npgnwrgy-i2p-2.14.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/9rpyb7nb16kir8pxzr36m2krj7k808kl-i2p-2.14.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- i2p

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- i2p
