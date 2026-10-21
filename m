From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] driftwm: init at 0.21.0,nixos/driftwm: init
Date: Wed, 21 Oct 2026 00:40:22 +0000
Message-ID: <501860.c6305082815@nixpkgs.nixlore.dev>
In-Reply-To: <501860@nixpkgs.nixlore.dev>
References: <501860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501860#issuecomment-6305082815
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`549b733`](https://github.com/Defelo/nixpkgs-review-gha/commit/549b73320b214df7a1899e17a73e651bd3f003ef))

Command: `nixpkgs-review pr 501860`
Commit: [`5dc2dbe74c81cf3f6c44df88140cb62e817c6a40`](https://github.com/NixOS/nixpkgs/commit/5dc2dbe74c81cf3f6c44df88140cb62e817c6a40) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/5dc2dbe74c81cf3f6c44df88140cb62e817c6a40..pull/501860/head))
Merge: [`3c6696cdb6a3c8a0058135c8a3b7bc7a463e64f5`](https://github.com/NixOS/nixpkgs/commit/3c6696cdb6a3c8a0058135c8a3b7bc7a463e64f5)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39520704778/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/9vzxiwkd8vzhmzwqwk2i0mzwvsfbm463-driftwm-0.19.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/px3danmmmgb8b6j4qrswgkwbc15risma-driftwm-0.19.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- driftwm

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- driftwm

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
