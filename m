From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] highscore-mgba: 0-unstable-2026-06-19 -> 0-unstable-2026-08-09
Date: Sun, 25 Oct 2026 03:53:21 +0000
Message-ID: <536194.c6393155143@nixpkgs.nixlore.dev>
In-Reply-To: <536194@nixpkgs.nixlore.dev>
References: <536194@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536194#issuecomment-6393155143
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 536194`
Commit: [`f905541e5a29972e9f966449e046bc784ffd20ea`](https://github.com/NixOS/nixpkgs/commit/f905541e5a29972e9f966449e046bc784ffd20ea) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/f905541e5a29972e9f966449e046bc784ffd20ea..pull/536194/head))
Merge: [`bb3bec25a8ccb99f51571797041a423b17e530c8`](https://github.com/NixOS/nixpkgs/commit/bb3bec25a8ccb99f51571797041a423b17e530c8)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/40159697745/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/2b2c4690z140408wzmlqzp81ka7l2rib-highscore-mgba-0-unstable-2026-08-09-dev \
  /nix/store/1li7y4wm78ssf1v0am61bbgn9aamjdh1-highscore-mgba-0-unstable-2026-08-09-doc \
  /nix/store/b8bm2v2p3p2x3c1vv02lns9scpv9hjz5-highscore-0-unstable-2026-02-01 \
  /nix/store/lx79w9977mn3pbcp15nvg9ac19vlicwn-highscore-mgba-0-unstable-2026-08-09
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/w93kfd750zry5j077ql69399ylfllv54-highscore-mgba-0-unstable-2026-08-09-doc \
  /nix/store/n7mz4zwm3ypybbjacjmwaj6l5yqbig82-highscore-mgba-0-unstable-2026-08-09-dev \
  /nix/store/p6a910aspkj81z58xx5p7x6z6isjk0wq-highscore-mgba-0-unstable-2026-08-09 \
  /nix/store/ajdjnq5g3lrrygr2ky8xl8qgrz0ivqs2-highscore-0-unstable-2026-02-01
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- highscore-mgba
- highscore

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- highscore-mgba
- highscore
