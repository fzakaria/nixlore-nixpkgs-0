From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lutris: update mbedtls version
Date: Fri, 10 Oct 2025 22:51:17 +0000
Message-ID: <450824.c3392519598@nixpkgs.nixlore.dev>
In-Reply-To: <450824@nixpkgs.nixlore.dev>
References: <450824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450824#issuecomment-3392519598
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 450824`
Commit: [`6dfd73bd03c7e5a3e64249ee9f960b738eefd125`](https://github.com/NixOS/nixpkgs/commit/6dfd73bd03c7e5a3e64249ee9f960b738eefd125) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/6dfd73bd03c7e5a3e64249ee9f960b738eefd125..pull/450824/head))
Merge: [`75bb5dbed90aa7b4f952ad37d343c079fb9c2f3d`](https://github.com/NixOS/nixpkgs/commit/75bb5dbed90aa7b4f952ad37d343c079fb9c2f3d)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/18420143560

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-450824-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/c5x3vqpcf58hv530rzxjypbls1l1fkgh-lutris-0.5.19 \
  /nix/store/diqq65l92s70s980ii9h61i2yxi71dl9-lutris-0.5.19
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- lutris
- lutris-free

---
### `aarch64-linux`
:white_check_mark: *No rebuilds*
