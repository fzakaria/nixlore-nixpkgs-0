From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vue-language-server: 3.3.12 -> 3.3.13
Date: Thu, 22 Oct 2026 05:31:05 +0000
Message-ID: <573060.c6333523480@nixpkgs.nixlore.dev>
In-Reply-To: <573060@nixpkgs.nixlore.dev>
References: <573060@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573060#issuecomment-6333523480
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`549b733`](https://github.com/Defelo/nixpkgs-review-gha/commit/549b73320b214df7a1899e17a73e651bd3f003ef))

Command: `nixpkgs-review pr 573060`
Commit: [`db4074598c693afd3850a3277bfe57d1729fb89c`](https://github.com/NixOS/nixpkgs/commit/db4074598c693afd3850a3277bfe57d1729fb89c) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/db4074598c693afd3850a3277bfe57d1729fb89c..pull/573060/head))
Merge: [`f6cc086426af69f0ead854e2102b1d6ce8d291ad`](https://github.com/NixOS/nixpkgs/commit/f6cc086426af69f0ead854e2102b1d6ce8d291ad)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39441539792/attempts/2

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/632n6qrddlmc3gv5qvx4ix3j5v7ksf63-vue-language-server-3.3.13
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/fkvcs0cv02m0iaqkkyf0zbyswb47pdxf-vue-language-server-3.3.13
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/mlxr6ysannqxbv7gz4f45hj78pvbplqq-vue-language-server-3.3.13
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- vue-language-server

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- vue-language-server

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- vue-language-server
