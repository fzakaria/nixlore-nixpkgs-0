From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] par-lang: 0-unstable-2026-03-03 -> 0-unstable-2026-05-04
Date: Tue, 05 May 2026 16:50:20 +0000
Message-ID: <516938.c4381282065@nixpkgs.nixlore.dev>
In-Reply-To: <516938@nixpkgs.nixlore.dev>
References: <516938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516938#issuecomment-4381282065
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 516938`
Commit: [`6525b94be5531dbf821d3d5ca049912f7308046c`](https://github.com/NixOS/nixpkgs/commit/6525b94be5531dbf821d3d5ca049912f7308046c) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/6525b94be5531dbf821d3d5ca049912f7308046c..pull/516938/head))
Merge: [`e3beed890d1c39b6c11096cbab14bfc0f4d964fc`](https://github.com/NixOS/nixpkgs/commit/e3beed890d1c39b6c11096cbab14bfc0f4d964fc)

Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/25389174170

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-516938-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/g99awijycsyx3alsslvrjav4alwciqgf-par-lang-0-unstable-2026-05-04
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-516938-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/58xwc41rs4z5xyfraqikhxpz52qdcfwm-par-lang-0-unstable-2026-05-04
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-516938-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/55wkm5dkp6gq7w2glfn7n3764baskzjs-par-lang-0-unstable-2026-05-04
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
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- par-lang
