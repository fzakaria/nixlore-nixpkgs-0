From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] reqable: 3.3.11 -> 3.3.14
Date: Sat, 21 Nov 2026 21:54:48 +0000
Message-ID: <591254.c7069807625@nixpkgs.nixlore.dev>
In-Reply-To: <591254@nixpkgs.nixlore.dev>
References: <591254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591254#issuecomment-7069807625
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`d1a8f12`](https://github.com/Defelo/nixpkgs-review-gha/commit/d1a8f12f19666c2a2eb24e4f45346b792673e3f0))

Command: `nixpkgs-review pr 591254`
Commit: [`9aedbd83bf1b00b8f7103712fdf660e6b2b968f4`](https://github.com/NixOS/nixpkgs/commit/9aedbd83bf1b00b8f7103712fdf660e6b2b968f4) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/9aedbd83bf1b00b8f7103712fdf660e6b2b968f4..pull/591254/head))
Merge: [`8cf908274c81bac536cef3ab55718eac42d7a316`](https://github.com/NixOS/nixpkgs/commit/8cf908274c81bac536cef3ab55718eac42d7a316)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/44953777473/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/f7742x0xsyk6dmdjlk8i75pmq8bhj442-reqable-3.3.14
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- reqable
