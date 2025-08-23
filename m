From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] radicle-desktop: init at 0.8.0
Date: Sat, 23 Aug 2025 19:05:53 +0000
Message-ID: <436255.c3217262914@nixpkgs.nixlore.dev>
In-Reply-To: <436255@nixpkgs.nixlore.dev>
References: <436255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436255#issuecomment-3217262914
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 436255`
Commit: [`bb3de83cd68854b78218f0498819e4b92d15fe60`](https://github.com/NixOS/nixpkgs/commit/bb3de83cd68854b78218f0498819e4b92d15fe60) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/bb3de83cd68854b78218f0498819e4b92d15fe60..pull/436255/head))
Merge: [`bcd7b62e62cce1fb701a119ce808c93acdb5cbdd`](https://github.com/NixOS/nixpkgs/commit/bcd7b62e62cce1fb701a119ce808c93acdb5cbdd)

Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/17178634840

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-436255-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/5jay3kvi38s70fxpgcanyyalk9iknv6h-radicle-desktop-0.8.0
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-436255-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/f2n608r66kd67cr6xpxvkg998kax2ypz-radicle-desktop-0.8.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- radicle-desktop

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- radicle-desktop
