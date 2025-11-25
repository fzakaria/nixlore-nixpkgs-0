From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tokei: 13.0.0-alpha.9 -> 13.0.0
Date: Tue, 25 Nov 2025 16:32:14 +0000
Message-ID: <464975.c3576523523@nixpkgs.nixlore.dev>
In-Reply-To: <464975@nixpkgs.nixlore.dev>
References: <464975@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464975#issuecomment-3576523523
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 464975`
Commit: [`e36057a72f45564abf3aab6d09e76dfac9aa1d19`](https://github.com/NixOS/nixpkgs/commit/e36057a72f45564abf3aab6d09e76dfac9aa1d19) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/e36057a72f45564abf3aab6d09e76dfac9aa1d19..pull/464975/head))
Merge: [`9e5f34eed792fea3540b8999a2cf91496cd943a9`](https://github.com/NixOS/nixpkgs/commit/9e5f34eed792fea3540b8999a2cf91496cd943a9)

Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/19676139843

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-464975-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/wgdrvwj5lqicc7fci669p26l3z18m049-tokei-13.0.0
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-464975-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/rbifd1c4rsx0d055ngh92802nrvyfhas-tokei-13.0.0
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-464975-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/dqwg9kqw7lkgaks429hci4maiw5ifqpx-tokei-13.0.0
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-464975-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/d40w5vspiqwbk19lkm4dvnc7xrhja4b5-tokei-13.0.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- tokei

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- tokei

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- tokei

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- tokei
