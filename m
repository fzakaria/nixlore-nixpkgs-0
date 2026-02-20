From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dua: 2.33.0 -> 2.34.0
Date: Fri, 20 Feb 2026 16:13:17 +0000
Message-ID: <492441.c3935805582@nixpkgs.nixlore.dev>
In-Reply-To: <492441@nixpkgs.nixlore.dev>
References: <492441@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492441#issuecomment-3935805582
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 492441`
Commit: [`9613e37323e7f78261f01c936082af44a6490f5f`](https://github.com/NixOS/nixpkgs/commit/9613e37323e7f78261f01c936082af44a6490f5f) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/9613e37323e7f78261f01c936082af44a6490f5f..pull/492441/head))
Merge: [`b32e80aca3c4787ecc9e9293076f6721bc5e0b76`](https://github.com/NixOS/nixpkgs/commit/b32e80aca3c4787ecc9e9293076f6721bc5e0b76)

Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/22231265049

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-492441-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/91p6r408agvj6nfx94b8nwdyvkszcg4i-dua-2.34.0
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-492441-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/ngiayni1iqb5y7rj5l10fjr2vb1cfl0j-dua-2.34.0
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-492441-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/01s7vpvpc6gscj0jqfcv3d9a4cgknd23-dua-2.34.0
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
