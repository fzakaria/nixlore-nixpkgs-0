From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xpipe: 23.9 -> 24.6
Date: Fri, 23 Oct 2026 01:51:02 +0000
Message-ID: <559835.c6355463497@nixpkgs.nixlore.dev>
In-Reply-To: <559835@nixpkgs.nixlore.dev>
References: <559835@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559835#issuecomment-6355463497
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 559835`
Commit: [`f2f4c78b7d4e1b12f2af095721804f957a7db533`](https://github.com/NixOS/nixpkgs/commit/f2f4c78b7d4e1b12f2af095721804f957a7db533) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/f2f4c78b7d4e1b12f2af095721804f957a7db533..pull/559835/head))
Merge: [`4f069cbb8f5d9bddd389142d159f3fcc1913a688`](https://github.com/NixOS/nixpkgs/commit/4f069cbb8f5d9bddd389142d159f3fcc1913a688)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39886048475/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/vds5nqcbg9g7wj6khlbmcqawqsa0gqw2-xpipe-24.6
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- xpipe

---
### `aarch64-linux`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
