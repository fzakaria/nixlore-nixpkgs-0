From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bella: 0.1.11 -> 0.1.13
Date: Mon, 26 Oct 2026 04:07:28 +0000
Message-ID: <558757.c6407992474@nixpkgs.nixlore.dev>
In-Reply-To: <558757@nixpkgs.nixlore.dev>
References: <558757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558757#issuecomment-6407992474
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 558757`
Commit: [`74841a4111b7930dc8af16e9423471b6c660a8d8`](https://github.com/NixOS/nixpkgs/commit/74841a4111b7930dc8af16e9423471b6c660a8d8) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/74841a4111b7930dc8af16e9423471b6c660a8d8..pull/558757/head))
Merge: [`f854275bda0a384c4b447d864018e4c83080b09e`](https://github.com/NixOS/nixpkgs/commit/f854275bda0a384c4b447d864018e4c83080b09e)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/40267238099/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/yycgai76ns0i3hz2ha70ffbahk9mb2zd-bella-0.1.13
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/693c3hajngc9w68pm29fwnm3b8rn0vdw-bella-0.1.13
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- bella

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- bella
