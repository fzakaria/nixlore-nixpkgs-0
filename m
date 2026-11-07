From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kchat: 3.5.2 -> 3.5.3
Date: Sat, 07 Nov 2026 06:55:31 +0000
Message-ID: <584229.c6703617158@nixpkgs.nixlore.dev>
In-Reply-To: <584229@nixpkgs.nixlore.dev>
References: <584229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584229#issuecomment-6703617158
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`fc5210b`](https://github.com/Defelo/nixpkgs-review-gha/commit/fc5210b67d9381cd3b3dd1e3adb34d9e758fd7e2))

Command: `nixpkgs-review pr 584229`
Commit: [`1de15b7e8bcb11b40ccf6a44918115442a734124`](https://github.com/NixOS/nixpkgs/commit/1de15b7e8bcb11b40ccf6a44918115442a734124) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/1de15b7e8bcb11b40ccf6a44918115442a734124..pull/584229/head))
Merge: [`d12fd992343fc892f132c18ccdf777059128ce36`](https://github.com/NixOS/nixpkgs/commit/d12fd992343fc892f132c18ccdf777059128ce36)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/42348917860/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/987hba8lrcfs0qy8yxds69m9bnmyinmv-kchat-3.5.3
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- kchat

---
### `aarch64-linux`
:white_check_mark: *No rebuilds*
