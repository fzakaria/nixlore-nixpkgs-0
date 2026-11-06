From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] icingaweb2-ipl: 0.17.0 -> 1.2.2
Date: Fri, 06 Nov 2026 10:19:34 +0000
Message-ID: <462989.c6682560060@nixpkgs.nixlore.dev>
In-Reply-To: <462989@nixpkgs.nixlore.dev>
References: <462989@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462989#issuecomment-6682560060
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`fc5210b`](https://github.com/Defelo/nixpkgs-review-gha/commit/fc5210b67d9381cd3b3dd1e3adb34d9e758fd7e2))

Command: `nixpkgs-review pr 462989`
Commit: [`2c3e1c6b9d82c48d918e4146ad94bb94a34351e6`](https://github.com/NixOS/nixpkgs/commit/2c3e1c6b9d82c48d918e4146ad94bb94a34351e6) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/2c3e1c6b9d82c48d918e4146ad94bb94a34351e6..pull/462989/head))
Merge: [`47f14ab3345ff50c984091e1b8b4670dc1014449`](https://github.com/NixOS/nixpkgs/commit/47f14ab3345ff50c984091e1b8b4670dc1014449)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/42193274208/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/jhgcq9lnwnxjhig79m7mxamci5jxyj88-icingaweb2-ipl-1.2.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/56isn2nndbldnr33djgxbfvqhbq9z61d-icingaweb2-ipl-1.2.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/bqz7p0xbds91vgpza40ya1bwvqr7j678-icingaweb2-ipl-1.2.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- icingaweb2-ipl

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- icingaweb2-ipl

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- icingaweb2-ipl
