From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] aerc: improve filters' wrapping
Date: Thu, 30 Oct 2025 08:25:13 +0000
Message-ID: <456559.c3466627282@nixpkgs.nixlore.dev>
In-Reply-To: <456559@nixpkgs.nixlore.dev>
References: <456559@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456559#issuecomment-3466627282
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 456559`
Commit: [`3018c0f8e0178c923f0470417cc2685913298150`](https://github.com/NixOS/nixpkgs/commit/3018c0f8e0178c923f0470417cc2685913298150) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/3018c0f8e0178c923f0470417cc2685913298150..pull/456559/head))
Merge: [`af4988d8ee6067b1f8d0cef313334a9d2d1b47d8`](https://github.com/NixOS/nixpkgs/commit/af4988d8ee6067b1f8d0cef313334a9d2d1b47d8)

Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/18934047853

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-456559-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/0yl0ckz58zg6cjkihzx2nc6b4skp1b87-aerc-0.21.0
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-456559-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/njl25ljaldq491a2raqk8kza18w30mhg-aerc-0.21.0
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-456559-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/pw6zqr9ps90cmkbj9v1d9y3jksszmcbv-aerc-0.21.0
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-456559-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/xsqgmqzpwsl9zkzjn5lsqqhk376q06c5-aerc-0.21.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- aerc

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- aerc

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- aerc

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- aerc
