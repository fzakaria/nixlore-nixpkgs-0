From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zlspectrumequalizer: 0.1.1 -> 0.1.2
Date: Fri, 20 Nov 2026 22:52:50 +0000
Message-ID: <590406.c7052579987@nixpkgs.nixlore.dev>
In-Reply-To: <590406@nixpkgs.nixlore.dev>
References: <590406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590406#issuecomment-7052579987
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`d1a8f12`](https://github.com/Defelo/nixpkgs-review-gha/commit/d1a8f12f19666c2a2eb24e4f45346b792673e3f0))

Command: `nixpkgs-review pr 590406`
Commit: [`cf31bea43a0c1bf7273581f66338272e95ca9d9a`](https://github.com/NixOS/nixpkgs/commit/cf31bea43a0c1bf7273581f66338272e95ca9d9a) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/cf31bea43a0c1bf7273581f66338272e95ca9d9a..pull/590406/head))
Merge: [`c6c3a737ac8e5f954a612fa28b46e161149101b8`](https://github.com/NixOS/nixpkgs/commit/c6c3a737ac8e5f954a612fa28b46e161149101b8)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/44830987170/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/b0w0sg2yfnwf236x66r2bw9ckzxpzrz6-zlspectrumequalizer-0.1.2
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/f05hpnm9nzj4hn53pgm9wnxia2lhcc5q-zlspectrumequalizer-0.1.2
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/11rrmdxayxa8qwh87pk1yh0nkhd50qny-zlspectrumequalizer-0.1.2
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- zlspectrumequalizer

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- zlspectrumequalizer

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- zlspectrumequalizer
