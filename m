From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dua: 2.32.2 -> 2.33.0
Date: Mon, 05 Jan 2026 20:11:15 +0000
Message-ID: <477253.c3711932048@nixpkgs.nixlore.dev>
In-Reply-To: <477253@nixpkgs.nixlore.dev>
References: <477253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477253#issuecomment-3711932048
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 477253`
Commit: [`17a8505f27e3422de06320348c5e9ef87840686c`](https://github.com/NixOS/nixpkgs/commit/17a8505f27e3422de06320348c5e9ef87840686c) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/17a8505f27e3422de06320348c5e9ef87840686c..pull/477253/head))
Merge: [`c74396145a9bfeba1caf847286957ff4e80118a2`](https://github.com/NixOS/nixpkgs/commit/c74396145a9bfeba1caf847286957ff4e80118a2)

Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/20727350595

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-477253-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/jvpsk3w2km1fzjxnwbk62lbbxy3wl2gl-dua-2.33.0
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-477253-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/fc7wf271yyg8vidh0z2m501r3axs7ji7-dua-2.33.0
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-477253-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/slicnzsniylaafs4a4q0a4pdmkjmdcgn-dua-2.33.0
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-477253-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/agq35473lyzqgd0wz33ymgglr1hmav4h-dua-2.33.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- dua

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- dua

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- dua

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- dua
