From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chhoto-url: 6.2.10 -> 6.2.11
Date: Thu, 24 Jul 2025 11:17:39 +0000
Message-ID: <428019.c3113069786@nixpkgs.nixlore.dev>
In-Reply-To: <428019@nixpkgs.nixlore.dev>
References: <428019@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428019#issuecomment-3113069786
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 428019`
Commit: [`b0b3180c0ce6396a41c6010ee25c9985e13f46a7`](https://github.com/NixOS/nixpkgs/commit/b0b3180c0ce6396a41c6010ee25c9985e13f46a7) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/b0b3180c0ce6396a41c6010ee25c9985e13f46a7..pull/428019/head))
Merge: [`ea51d2481adcca314869f5bfa6b0ebbf262dd150`](https://github.com/NixOS/nixpkgs/commit/ea51d2481adcca314869f5bfa6b0ebbf262dd150)

Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/16495043488

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-428019-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/csn4c8qhvm84d3009981y3dn1390lq4p-chhoto-url-6.2.11
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-428019-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/yq8siik85kqz6dqf8l2g7xzbvpjx4lwq-chhoto-url-6.2.11
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-428019-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/z4d4gk1784m3gk9x27rzkpnjz92j7295-chhoto-url-6.2.11
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- chhoto-url

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- chhoto-url

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- chhoto-url

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- chhoto-url
