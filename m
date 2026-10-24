From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gridtracker2: 2.260723.0 -> 2.261019.5
Date: Sat, 24 Oct 2026 07:35:18 +0000
Message-ID: <577737.c6381516377@nixpkgs.nixlore.dev>
In-Reply-To: <577737@nixpkgs.nixlore.dev>
References: <577737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577737#issuecomment-6381516377
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 577737`
Commit: [`7cdc6330aa3d091a741324dbcd5e420312f4fc9e`](https://github.com/NixOS/nixpkgs/commit/7cdc6330aa3d091a741324dbcd5e420312f4fc9e) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/7cdc6330aa3d091a741324dbcd5e420312f4fc9e..pull/577737/head))
Merge: [`77ade31c86bef841c77c0aba455eb2c1fac7fb54`](https://github.com/NixOS/nixpkgs/commit/77ade31c86bef841c77c0aba455eb2c1fac7fb54)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/40074434684/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/9ishmkniz64mv0hb9xl67h5n5yxcar02-gridtracker2-2.261019.5
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/2yym28mwlzgjn7g74k2dingryvsfam2p-gridtracker2-2.261019.5
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/15r0qj6hxkcrqjxmza0yw3r0n43bj81k-gridtracker2-2.261019.5
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- gridtracker2

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- gridtracker2

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- gridtracker2
