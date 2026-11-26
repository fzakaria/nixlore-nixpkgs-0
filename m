From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stockpile: 0.5.1 -> 0.50
Date: Thu, 26 Nov 2026 01:30:16 +0000
Message-ID: <593195.c7179836254@nixpkgs.nixlore.dev>
In-Reply-To: <593195@nixpkgs.nixlore.dev>
References: <593195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593195#issuecomment-7179836254
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 593195`
Commit: [`e5701e82ba8dcbea9ab5ed8b06a7032d89d969cb`](https://github.com/NixOS/nixpkgs/commit/e5701e82ba8dcbea9ab5ed8b06a7032d89d969cb) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/e5701e82ba8dcbea9ab5ed8b06a7032d89d969cb..pull/593195/head))
Merge: [`05746da1699605380e88a69bab645b7cb80253ee`](https://github.com/NixOS/nixpkgs/commit/05746da1699605380e88a69bab645b7cb80253ee)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/45735940327/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/jl9x2cqpwdgg1xhr2pnbl1n93zdsslkj-stockpile-0.50
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/ji8nikqy402pgzvd3zvk45gssp3qy3a0-stockpile-0.50
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- stockpile

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- stockpile
