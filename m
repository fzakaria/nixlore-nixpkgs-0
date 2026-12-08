From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] teamviewer: 15.82.6 -> 15.84.7
Date: Tue, 08 Dec 2026 15:32:14 +0000
Message-ID: <599381.c7521908211@nixpkgs.nixlore.dev>
In-Reply-To: <599381@nixpkgs.nixlore.dev>
References: <599381@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599381#issuecomment-7521908211
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b0cc51e`](https://github.com/Defelo/nixpkgs-review-gha/commit/b0cc51ee0f6c9184a573102f314ccaf77a8321a6))

Command: `nixpkgs-review pr 599381`
Commit: [`6f0c54e9bc9580cc998a1e1818362445cd649730`](https://github.com/NixOS/nixpkgs/commit/6f0c54e9bc9580cc998a1e1818362445cd649730) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/6f0c54e9bc9580cc998a1e1818362445cd649730..pull/599381/head))
Merge: [`5f468629bf82daf22e1ccbc407079db1fa39bab0`](https://github.com/NixOS/nixpkgs/commit/5f468629bf82daf22e1ccbc407079db1fa39bab0)

Triggered by @schembriaiden (81376423)
Logs: https://github.com/schembriaiden/nixpkgs-review-gha/actions/runs/48093412751/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://schembriaiden.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    schembriaiden.cachix.org-1:RZFUtz2M+lZMB92WeB1Sr7HuwEmE5AIKgswai7oG8is=
  ' \
  /nix/store/lwrmsq9fk0gbhr17q8spzqfw13qdn7lw-teamviewer-15.84.7-dev \
  /nix/store/4ljpiwkwq8cy58hmhxpbiwbj2gh9zfsv-teamviewer-15.84.7
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://schembriaiden.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    schembriaiden.cachix.org-1:RZFUtz2M+lZMB92WeB1Sr7HuwEmE5AIKgswai7oG8is=
  ' \
  /nix/store/w2jxnzkpxvzmfrqashfq2sczvh0blma1-teamviewer-15.84.7-dev \
  /nix/store/aaw4gwd3w9cbbnhzgm0hg5bjm8fkb1rk-teamviewer-15.84.7
```
---
### `x86_64-linux`
:white_check_mark: 1 package built:

- teamviewer

---
### `aarch64-linux`
:white_check_mark: 1 package built:

- teamviewer

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
