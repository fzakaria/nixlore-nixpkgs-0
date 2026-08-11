From: "Misaka13514" <Misaka13514@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ayugram-desktop: 6.7.8 -> 7.0.9
Date: Tue, 11 Aug 2026 03:33:29 +0000
Message-ID: <550776.c5248673773@nixpkgs.nixlore.dev>
In-Reply-To: <550776@nixpkgs.nixlore.dev>
References: <550776@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550776#issuecomment-5248673773
X-GitHub-Login: Misaka13514
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`0d7e614`](https://github.com/Defelo/nixpkgs-review-gha/commit/0d7e614b5286627eae0066a4f4e6a4a3bd2555f3))

Command: `nixpkgs-review pr 550776`
Commit: [`55bde77ad55e06606504b9098f6aa28c2507ddd1`](https://github.com/NixOS/nixpkgs/commit/55bde77ad55e06606504b9098f6aa28c2507ddd1) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/55bde77ad55e06606504b9098f6aa28c2507ddd1..pull/550776/head))
Merge: [`08d2ce172cbce5d4938c9f3cb48f610fe03f5687`](https://github.com/NixOS/nixpkgs/commit/08d2ce172cbce5d4938c9f3cb48f610fe03f5687)

Logs: https://github.com/Misaka13514/nixpkgs-review-gha/actions/runs/31451332223/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://qwq.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    qwq.cachix.org-1:6oLjcmKAkh2QcM2eB4CU7daxcv4N7W28p0mAjZaqZOQ=
  ' \
  /nix/store/qj5vxv5jfpk34q4vm0a52m3xl0b52fsw-ayugram-desktop-7.0.9
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://qwq.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    qwq.cachix.org-1:6oLjcmKAkh2QcM2eB4CU7daxcv4N7W28p0mAjZaqZOQ=
  ' \
  /nix/store/5xa2llh3gly6w005rpwb8189fiyckkrg-ayugram-desktop-7.0.9
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://qwq.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    qwq.cachix.org-1:6oLjcmKAkh2QcM2eB4CU7daxcv4N7W28p0mAjZaqZOQ=
  ' \
  /nix/store/f0fsqs2p9l8yy8spgilqv8gsmhjbfzms-ayugram-desktop-7.0.9
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- ayugram-desktop

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- ayugram-desktop

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- ayugram-desktop
