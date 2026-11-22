From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] velocity: 4.3.2-unstable-2026-11-03 -> 4.3.2-unstable-2026-11-29
Date: Sun, 22 Nov 2026 08:14:47 +0000
Message-ID: <591500.c7076400193@nixpkgs.nixlore.dev>
In-Reply-To: <591500@nixpkgs.nixlore.dev>
References: <591500@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591500#issuecomment-7076400193
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 591500`
Commit: [`5a8da382eb6c14819dcca17f5785184f277bea6d`](https://github.com/NixOS/nixpkgs/commit/5a8da382eb6c14819dcca17f5785184f277bea6d) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/5a8da382eb6c14819dcca17f5785184f277bea6d..pull/591500/head))
Merge: [`f2742fbae654f438783e9bdd0900fd6d1b8490ed`](https://github.com/NixOS/nixpkgs/commit/f2742fbae654f438783e9bdd0900fd6d1b8490ed)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/45001545938/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/l3mjk6nb816ais07gb6k1vj1vrq50gav-velocity-4.3.2-unstable-2026-11-17
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/zk4j1hwy94flnwp96hl3xw7aasphzy95-velocity-4.3.2-unstable-2026-11-17
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- velocity

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- velocity
