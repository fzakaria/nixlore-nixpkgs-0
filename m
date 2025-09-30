From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] smtp4dev: 3.10.2 -> 3.10.3
Date: Tue, 30 Sep 2025 06:24:04 +0000
Message-ID: <447386.c3350148959@nixpkgs.nixlore.dev>
In-Reply-To: <447386@nixpkgs.nixlore.dev>
References: <447386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447386#issuecomment-3350148959
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 447386`
Commit: [`0460e43b1e2ec542cb8213eec488eecb96458746`](https://github.com/NixOS/nixpkgs/commit/0460e43b1e2ec542cb8213eec488eecb96458746) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/0460e43b1e2ec542cb8213eec488eecb96458746..pull/447386/head))
Merge: [`8dea33c17fec074f1587f29b627e5ed442667b7c`](https://github.com/NixOS/nixpkgs/commit/8dea33c17fec074f1587f29b627e5ed442667b7c)

Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/18120498654

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-447386-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/l5hprssyfkwpfsxr9ncl8wgfhws37mx4-smtp4dev-3.10.3
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-447386-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/kxnsq96kywabn7bdch151yr4nls57d0i-smtp4dev-3.10.3
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-447386-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/a6ya820rdgh2jxa6ysrj1531im3gmznz-smtp4dev-3.10.3
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-447386-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/h9c0fl1m7yd4df5b58j1nigf3wxsq612-smtp4dev-3.10.3
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- smtp4dev

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- smtp4dev

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- smtp4dev

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- smtp4dev
