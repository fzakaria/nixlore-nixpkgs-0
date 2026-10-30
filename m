From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xlockmore: 5.89 -> 5.91
Date: Fri, 30 Oct 2026 06:13:37 +0000
Message-ID: <579465.c6516304329@nixpkgs.nixlore.dev>
In-Reply-To: <579465@nixpkgs.nixlore.dev>
References: <579465@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579465#issuecomment-6516304329
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 579465`
Commit: [`8e619d8785ba810c83bb3f86a06dadb362ff0f46`](https://github.com/NixOS/nixpkgs/commit/8e619d8785ba810c83bb3f86a06dadb362ff0f46) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/8e619d8785ba810c83bb3f86a06dadb362ff0f46..pull/579465/head))
Merge: [`31de5ed924f2c88711c9b1d538c955c6360910b2`](https://github.com/NixOS/nixpkgs/commit/31de5ed924f2c88711c9b1d538c955c6360910b2)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41012549886/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/8q39p7p71ba9i8klpz3k1nmrlcjfdsmd-xlockmore-5.90
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/yy3xynflr6cjvwxx94vw9kkkkj81718k-xlockmore-5.90
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- xlockmore

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- xlockmore
