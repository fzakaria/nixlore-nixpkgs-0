From: "aciceri" <aciceri@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] simplebluez: 1.2.0 -> 1.3.0
Date: Wed, 28 Oct 2026 08:42:24 +0000
Message-ID: <579904.c6464541124@nixpkgs.nixlore.dev>
In-Reply-To: <579904@nixpkgs.nixlore.dev>
References: <579904@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579904#issuecomment-6464541124
X-GitHub-Login: aciceri
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`bfa707b`](https://github.com/Defelo/nixpkgs-review-gha/commit/bfa707b6886559a5de1a37f382be1963e1d22ad8))

Command: `nixpkgs-review pr 579904`
Commit: [`ca108c016388f5d693e6f59f11f2aed14ac647c0`](https://github.com/NixOS/nixpkgs/commit/ca108c016388f5d693e6f59f11f2aed14ac647c0) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/ca108c016388f5d693e6f59f11f2aed14ac647c0..pull/579904/head))
Merge: [`8b5039f42c88eeceb4937d8b5491fe0cd8e30080`](https://github.com/NixOS/nixpkgs/commit/8b5039f42c88eeceb4937d8b5491fe0cd8e30080)

Logs: https://github.com/aciceri/nixpkgs-review-gha/actions/runs/40658397484/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-aciceri.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-aciceri.cachix.org-1:CqoyFuw7rx1E7hyeRE/lZCtBw4DnZxCylwz0LtTqa4o=
  ' \
  /nix/store/y1a47wm0ff1jakajvl2mpyr3zi2bk815-simplebluez-1.3.0-dev \
  /nix/store/dmq8wylfkyw1x7kbsz476jcybm7d6li5-simplebluez-1.3.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-aciceri.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-aciceri.cachix.org-1:CqoyFuw7rx1E7hyeRE/lZCtBw4DnZxCylwz0LtTqa4o=
  ' \
  /nix/store/1cdansmpj5sndhyp1khnhip7yawbz94s-simplebluez-1.3.0-dev \
  /nix/store/lb58a6ndckr4jcz2162ay5hcysk9xfs4-simplebluez-1.3.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- simplebluez

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- simplebluez
