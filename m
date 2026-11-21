From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ptcpdump: 0.37.1 -> 0.37.2
Date: Sat, 21 Nov 2026 22:14:05 +0000
Message-ID: <591078.c7070035065@nixpkgs.nixlore.dev>
In-Reply-To: <591078@nixpkgs.nixlore.dev>
References: <591078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591078#issuecomment-7070035065
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`d1a8f12`](https://github.com/Defelo/nixpkgs-review-gha/commit/d1a8f12f19666c2a2eb24e4f45346b792673e3f0))

Command: `nixpkgs-review pr 591078`
Commit: [`b8a92fab9abf074baa16e01310b476f4cbe8466d`](https://github.com/NixOS/nixpkgs/commit/b8a92fab9abf074baa16e01310b476f4cbe8466d) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/b8a92fab9abf074baa16e01310b476f4cbe8466d..pull/591078/head))
Merge: [`94c2c7869eba4e01718a7bb688a72cf6e48495fd`](https://github.com/NixOS/nixpkgs/commit/94c2c7869eba4e01718a7bb688a72cf6e48495fd)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/44955353423/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/gvwm7al9hzcn758q60pd6vx4s1jbaqzm-ptcpdump-0.37.2
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/klyzf8p0sg9is8hs7ygibpmyjx5arksb-ptcpdump-0.37.2
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- ptcpdump

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- ptcpdump
