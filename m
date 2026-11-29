From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] valeStyles.alex: 0.2.3 -> 0.3.0
Date: Sun, 29 Nov 2026 23:59:59 +0000
Message-ID: <595209.c7264884586@nixpkgs.nixlore.dev>
In-Reply-To: <595209@nixpkgs.nixlore.dev>
References: <595209@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595209#issuecomment-7264884586
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 595209`
Commit: [`00c3db38124c36e9b3b26f2b4cb3f76d371c085e`](https://github.com/NixOS/nixpkgs/commit/00c3db38124c36e9b3b26f2b4cb3f76d371c085e) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/00c3db38124c36e9b3b26f2b4cb3f76d371c085e..pull/595209/head))
Merge: [`c81b86111182a0650251c2cc35287ecbaf7dc955`](https://github.com/NixOS/nixpkgs/commit/c81b86111182a0650251c2cc35287ecbaf7dc955)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/46325764776/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/z2m78q3b9ggvycik758wry0c53q8k1s8-vale-style-alex-0.3.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/zkaaaqbzkv8w4xxa5izyadrzqhvnf1i0-vale-style-alex-0.3.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/a6z3037lsawfc9ml6j4x5c016pjykrp6-vale-style-alex-0.3.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- valeStyles.alex

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- valeStyles.alex

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- valeStyles.alex
