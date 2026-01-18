From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] par-lang: 0-unstable-2025-12-04 -> 0-unstable-2026-01-18
Date: Sun, 18 Jan 2026 13:34:56 +0000
Message-ID: <481306.c3765298041@nixpkgs.nixlore.dev>
In-Reply-To: <481306@nixpkgs.nixlore.dev>
References: <481306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481306#issuecomment-3765298041
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 481306`
Commit: [`9f6dc305e5577989981b51eefe5922b040e47467`](https://github.com/NixOS/nixpkgs/commit/9f6dc305e5577989981b51eefe5922b040e47467) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/9f6dc305e5577989981b51eefe5922b040e47467..pull/481306/head))
Merge: [`4824282dbc4c94743a7c7d04bdbac89af89d4e28`](https://github.com/NixOS/nixpkgs/commit/4824282dbc4c94743a7c7d04bdbac89af89d4e28)

Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/21112437172

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-481306-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/cr0pv68p5sn8jhhqqhc0p0snyqas777k-par-lang-0-unstable-2026-01-18
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-481306-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/wak5q8lfmi7gyfsy1hc85qdgqzhq75zv-par-lang-0-unstable-2026-01-18
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-481306-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/ppl4ibgpra6bsc73580q0bd8qy2yvma4-par-lang-0-unstable-2026-01-18
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-481306-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/hal8gll4iysiq41lvmlvpimh86q2kjwi-par-lang-0-unstable-2026-01-18
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- par-lang

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- par-lang

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- par-lang

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- par-lang
