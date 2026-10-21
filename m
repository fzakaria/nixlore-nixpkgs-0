From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] core: init at 0-unstable-2026-10-16
Date: Wed, 21 Oct 2026 19:52:01 +0000
Message-ID: <431137.c6325123804@nixpkgs.nixlore.dev>
In-Reply-To: <431137@nixpkgs.nixlore.dev>
References: <431137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431137#issuecomment-6325123804
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`93f858e`](https://github.com/Defelo/nixpkgs-review-gha/commit/93f858e2278ab923d9f715ea7bca9cd2f5ec0cac))

Command: `nixpkgs-review pr 431137`
Commit: [`b231753218fd7c03be7b5b9f36164f143c8ad98b`](https://github.com/NixOS/nixpkgs/commit/b231753218fd7c03be7b5b9f36164f143c8ad98b) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/b231753218fd7c03be7b5b9f36164f143c8ad98b..pull/431137/head))
Merge: [`11d2eccbf8f932d315706842f89dd5007cecb5f1`](https://github.com/NixOS/nixpkgs/commit/11d2eccbf8f932d315706842f89dd5007cecb5f1)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39663130077/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/x79m4ap1vdai6zrzn90ds3zs3lxkwirl-core-0-unstable-2026-10-16
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- core

---
### `aarch64-linux`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
