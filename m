From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] c-ascii-render: init at 0-unstable-2025-11-18
Date: Thu, 01 Jan 2026 01:38:00 +0000
Message-ID: <463627.c3703149578@nixpkgs.nixlore.dev>
In-Reply-To: <463627@nixpkgs.nixlore.dev>
References: <463627@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463627#issuecomment-3703149578
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 463627`
Commit: [`add0aa9006efa2a037265a20b508b52c5255d4aa`](https://github.com/NixOS/nixpkgs/commit/add0aa9006efa2a037265a20b508b52c5255d4aa) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/add0aa9006efa2a037265a20b508b52c5255d4aa..pull/463627/head))
Merge: [`413ab28b61a1f31c661575022ee11f1b58396629`](https://github.com/NixOS/nixpkgs/commit/413ab28b61a1f31c661575022ee11f1b58396629)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/20630564824

Download packages from cache:

- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-463627-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/23r7nyxsalnh2jsxajs43mb5zlhiywd4-c-ascii-render-0-unstable-2025-11-18
```
---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- c-ascii-render
