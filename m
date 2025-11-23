From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jjui: 0.9.5 -> 0.9.6
Date: Sun, 23 Nov 2025 18:13:53 +0000
Message-ID: <464339.c3568210971@nixpkgs.nixlore.dev>
In-Reply-To: <464339@nixpkgs.nixlore.dev>
References: <464339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464339#issuecomment-3568210971
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 464339`
Commit: [`75df936d2bb2e05e23fed3a21d3314d1f14d55d6`](https://github.com/NixOS/nixpkgs/commit/75df936d2bb2e05e23fed3a21d3314d1f14d55d6) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/75df936d2bb2e05e23fed3a21d3314d1f14d55d6..pull/464339/head))
Merge: [`4005d76629783d175b503114322e94c37ce2f68a`](https://github.com/NixOS/nixpkgs/commit/4005d76629783d175b503114322e94c37ce2f68a)

Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/19615153861

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-464339-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/ly92y25kpwcnwqx9pm8a0chipjm6y9rx-jjui-0.9.6
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-464339-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/qwcgkkpllbkyxqfjgxa376xb3wfyzfc1-jjui-0.9.6
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-464339-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/yh1avzdjcky33m8mpcaai9rjmnnkvpj0-jjui-0.9.6
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-464339-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/i426hwr5xgaw1hkg1607dnawbzwijkdj-jjui-0.9.6
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- jjui

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- jjui

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- jjui

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- jjui
