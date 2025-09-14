From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] radicle-job: init at 0.3.0
Date: Sun, 14 Sep 2025 22:54:04 +0000
Message-ID: <438378.c3289996914@nixpkgs.nixlore.dev>
In-Reply-To: <438378@nixpkgs.nixlore.dev>
References: <438378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438378#issuecomment-3289996914
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 438378`
Commit: [`96c041100901a7760d2c2d037adea101aa09c68e`](https://github.com/NixOS/nixpkgs/commit/96c041100901a7760d2c2d037adea101aa09c68e) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/96c041100901a7760d2c2d037adea101aa09c68e..pull/438378/head))
Merge: [`5ea0a882e45f0557becefd0158399ba55de69915`](https://github.com/NixOS/nixpkgs/commit/5ea0a882e45f0557becefd0158399ba55de69915)

Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/17717568246

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-438378-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/gf5zkabdi2anx6nvjsbfhywfmvpwcbix-radicle-job-0.3.0
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-438378-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/l5g7l3m4s31sljzwnds2gfapyvs6i7d6-radicle-job-0.3.0
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-438378-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/pqwcmgxm11pbs9xx8h5ia1vr0zdx6qm1-radicle-job-0.3.0
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-438378-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/3sb0hp1k06pql3flqavr6gii18rbdrhn-radicle-job-0.3.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- radicle-job

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- radicle-job

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- radicle-job

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- radicle-job
