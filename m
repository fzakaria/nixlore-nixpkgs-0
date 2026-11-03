From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] foxglove-studio: 3.4.0 -> 3.5.0
Date: Tue, 03 Nov 2026 04:12:44 +0000
Message-ID: <582381.c6595261453@nixpkgs.nixlore.dev>
In-Reply-To: <582381@nixpkgs.nixlore.dev>
References: <582381@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582381#issuecomment-6595261453
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 582381`
Commit: [`468648900212f749912833c3437ca3b9935c091d`](https://github.com/NixOS/nixpkgs/commit/468648900212f749912833c3437ca3b9935c091d) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/468648900212f749912833c3437ca3b9935c091d..pull/582381/head))
Merge: [`f48cb7bc3b32da1ccf76ce2aed1ab49057ed60bb`](https://github.com/NixOS/nixpkgs/commit/f48cb7bc3b32da1ccf76ce2aed1ab49057ed60bb)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41576538362/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/nd9mh1cmzbzvanrr8klhzam1yr7c2n4n-foxglove-studio-3.5.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- foxglove-studio

---
### `aarch64-linux`
:white_check_mark: *No rebuilds*
