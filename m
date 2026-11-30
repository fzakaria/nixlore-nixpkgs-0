From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yarnspinner-console: 3.3.0 -> 3.3.4
Date: Mon, 30 Nov 2026 00:03:03 +0000
Message-ID: <595100.c7264926329@nixpkgs.nixlore.dev>
In-Reply-To: <595100@nixpkgs.nixlore.dev>
References: <595100@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595100#issuecomment-7264926329
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 595100`
Commit: [`5db272852d9fca0a04273df8aa5cc9c0091d70fa`](https://github.com/NixOS/nixpkgs/commit/5db272852d9fca0a04273df8aa5cc9c0091d70fa) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/5db272852d9fca0a04273df8aa5cc9c0091d70fa..pull/595100/head))
Merge: [`b49ed59ddcb855e03ec5beeb96329682fd36a6c5`](https://github.com/NixOS/nixpkgs/commit/b49ed59ddcb855e03ec5beeb96329682fd36a6c5)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/46326273764/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/zjcb0g6khwvh20pp2kmm2swffcl5k4a1-yarnspinner-console-3.3.4
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/7dqqh2d843dm92s0biyv9xng2kryx73l-yarnspinner-console-3.3.4
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- yarnspinner-console

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- yarnspinner-console
