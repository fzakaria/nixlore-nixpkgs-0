From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] corectrl: 1.5.2 -> 1.5.3
Date: Mon, 30 Nov 2026 00:12:43 +0000
Message-ID: <595020.c7265065541@nixpkgs.nixlore.dev>
In-Reply-To: <595020@nixpkgs.nixlore.dev>
References: <595020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595020#issuecomment-7265065541
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 595020`
Commit: [`62b1385d2d22efb42148d683f8ee3da73f1f8c07`](https://github.com/NixOS/nixpkgs/commit/62b1385d2d22efb42148d683f8ee3da73f1f8c07) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/62b1385d2d22efb42148d683f8ee3da73f1f8c07..pull/595020/head))
Merge: [`37217c0574859a6e32bbccc5c2cb82c441385577`](https://github.com/NixOS/nixpkgs/commit/37217c0574859a6e32bbccc5c2cb82c441385577)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/46326765114/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/0qysjz0dwmah4yrsjk3qc1xh8na9r170-corectrl-1.5.3
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/s65ms0bzdysrgwsaa7k83xf3yrkicqnj-corectrl-1.5.3
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- corectrl

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- corectrl
