From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kamailio: 6.1.3 -> 6.1.6
Date: Sat, 24 Oct 2026 22:07:33 +0000
Message-ID: <554880.c6390131466@nixpkgs.nixlore.dev>
In-Reply-To: <554880@nixpkgs.nixlore.dev>
References: <554880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554880#issuecomment-6390131466
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 554880`
Commit: [`16d87400d4590bc56756241e2dd99e7cf4cc0a8d`](https://github.com/NixOS/nixpkgs/commit/16d87400d4590bc56756241e2dd99e7cf4cc0a8d) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/16d87400d4590bc56756241e2dd99e7cf4cc0a8d..pull/554880/head))
Merge: [`3ade17077786542c53f605e5aedce0d8da6fd44b`](https://github.com/NixOS/nixpkgs/commit/3ade17077786542c53f605e5aedce0d8da6fd44b)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/40136674003/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/2gvakfxf83qyqfd9h0r9yqi6hvclsqh7-kamailio-6.1.5
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/zcnlwz3b7cvrc6hqhkzvwpaz1y6sihal-kamailio-6.1.5
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- kamailio

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- kamailio
