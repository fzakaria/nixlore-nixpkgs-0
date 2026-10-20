From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] arcdps-log-manager: 1.17 -> 1.17.1
Date: Tue, 20 Oct 2026 06:04:26 +0000
Message-ID: <574560.c6284548551@nixpkgs.nixlore.dev>
In-Reply-To: <574560@nixpkgs.nixlore.dev>
References: <574560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574560#issuecomment-6284548551
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`549b733`](https://github.com/Defelo/nixpkgs-review-gha/commit/549b73320b214df7a1899e17a73e651bd3f003ef))

Command: `nixpkgs-review pr 574560`
Commit: [`f82208404f2c2b6bdcbbe47fb440224873cb8284`](https://github.com/NixOS/nixpkgs/commit/f82208404f2c2b6bdcbbe47fb440224873cb8284) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/f82208404f2c2b6bdcbbe47fb440224873cb8284..pull/574560/head))
Merge: [`02e0db4e282aa6e0753db2af2da70d4ab33c0436`](https://github.com/NixOS/nixpkgs/commit/02e0db4e282aa6e0753db2af2da70d4ab33c0436)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39377321677/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/73i36v2z74mpxpg9403xba9zcb8yqkvn-arcdps-log-manager-1.17.1
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- arcdps-log-manager

---
### `aarch64-linux`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
