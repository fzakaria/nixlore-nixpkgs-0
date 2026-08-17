From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dua: 2.41.1 -> 2.42.1
Date: Mon, 17 Aug 2026 13:01:14 +0000
Message-ID: <553530.c5316395374@nixpkgs.nixlore.dev>
In-Reply-To: <553530@nixpkgs.nixlore.dev>
References: <553530@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553530#issuecomment-5316395374
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`137d82d`](https://github.com/Defelo/nixpkgs-review-gha/commit/137d82d448d414471076136a1b023117b7330f17))

Command: `nixpkgs-review pr 553530`
Commit: [`ed8def4845c5a0fa0a5f4ee76b6ef2cdc052e0e4`](https://github.com/NixOS/nixpkgs/commit/ed8def4845c5a0fa0a5f4ee76b6ef2cdc052e0e4) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/ed8def4845c5a0fa0a5f4ee76b6ef2cdc052e0e4..pull/553530/head))
Merge: [`49d7cbbf2cf957f779615a5939bbd0318f4ec955`](https://github.com/NixOS/nixpkgs/commit/49d7cbbf2cf957f779615a5939bbd0318f4ec955)

Triggered by @Defelo (41747605)
Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/32032048332/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/pgvrbwcbfwcw5g9b4vjhw6gpfx3g8j2f-dua-2.42.1
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/fr1986sw3z83pgn5978yv6kjvxkfy6d2-dua-2.42.1
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/nmpb7si89bmsjkwpgr8b6fy7mrb8j18c-dua-2.42.1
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
### `aarch64-darwin` (sandbox = relaxed)
:white_check_mark: 1 package built:

- dua
