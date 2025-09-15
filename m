From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dua: 2.31.0 -> 2.32.0
Date: Mon, 15 Sep 2025 18:46:48 +0000
Message-ID: <443075.c3293479154@nixpkgs.nixlore.dev>
In-Reply-To: <443075@nixpkgs.nixlore.dev>
References: <443075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443075#issuecomment-3293479154
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 443075`
Commit: [`a6d796f56dc1ab0aa1a1504f92291f417a49929e`](https://github.com/NixOS/nixpkgs/commit/a6d796f56dc1ab0aa1a1504f92291f417a49929e) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/a6d796f56dc1ab0aa1a1504f92291f417a49929e..pull/443075/head))
Merge: [`34dfb7bee8ba5a708e3df9d23cfb429413878c18`](https://github.com/NixOS/nixpkgs/commit/34dfb7bee8ba5a708e3df9d23cfb429413878c18)

Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/17742948744

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-443075-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/jslgxpwxfh6wxip61j9ajavi80v2h0g9-dua-2.32.0
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-443075-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/z1n868r51affwf9ysy937aa1i5rx3m7i-dua-2.32.0
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-443075-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/8c0d2cjc1vc36phd9m7gnwf06w8l6r7p-dua-2.32.0
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-443075-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/fxp7n5p6dwiinll0pyicn9wyq867gmi0-dua-2.32.0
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
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- dua

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- dua
