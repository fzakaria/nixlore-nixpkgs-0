From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sshwifty: 0.4.11-beta-release -> 0.4.12-beta-release
Date: Tue, 20 Oct 2026 04:45:19 +0000
Message-ID: <574918.c6283586747@nixpkgs.nixlore.dev>
In-Reply-To: <574918@nixpkgs.nixlore.dev>
References: <574918@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574918#issuecomment-6283586747
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`549b733`](https://github.com/Defelo/nixpkgs-review-gha/commit/549b73320b214df7a1899e17a73e651bd3f003ef))

Command: `nixpkgs-review pr 574918`
Commit: [`56143a69ecf36d619a4d7e791c4d2aed4b4dfdc9`](https://github.com/NixOS/nixpkgs/commit/56143a69ecf36d619a4d7e791c4d2aed4b4dfdc9) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/56143a69ecf36d619a4d7e791c4d2aed4b4dfdc9..pull/574918/head))
Merge: [`44a2e25f5791d5605f33d7fd1048d8518fe98223`](https://github.com/NixOS/nixpkgs/commit/44a2e25f5791d5605f33d7fd1048d8518fe98223)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39368860467/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/khzhs663l94a8nl4wb0fa57fqxbbwqfk-sshwifty-0.4.12-beta-release
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/csnmdyfl7jwc1rsc66lmfn4n47w8bssc-sshwifty-0.4.12-beta-release
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/1pgkqdhdy3yk4f35fa5f9civrvbk3k0c-sshwifty-0.4.12-beta-release
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- sshwifty

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- sshwifty

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- sshwifty
