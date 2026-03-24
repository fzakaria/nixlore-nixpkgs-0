From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] radicle-desktop: 0.8.0 -> 0.9.0, add updateScript
Date: Tue, 24 Mar 2026 09:05:38 +0000
Message-ID: <502966.c4116525496@nixpkgs.nixlore.dev>
In-Reply-To: <502966@nixpkgs.nixlore.dev>
References: <502966@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502966#issuecomment-4116525496
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 502966`
Commit: [`c12723e54a107c52491b76988ee9a070eaf0067a`](https://github.com/NixOS/nixpkgs/commit/c12723e54a107c52491b76988ee9a070eaf0067a) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/c12723e54a107c52491b76988ee9a070eaf0067a..pull/502966/head))
Merge: [`90a5f9a1494dfbdd819551eabd350c6373fb90be`](https://github.com/NixOS/nixpkgs/commit/90a5f9a1494dfbdd819551eabd350c6373fb90be)

Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/23480352049

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-502966-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/c6g2z3nr4bxjkrhc7h2abk83km575a0z-radicle-desktop-0.9.0
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-502966-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/zajnspadn94x8r3wcyfqiqw8b3g1py8m-radicle-desktop-0.9.0
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-502966-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/yr6jq2yw7nriff4am2q005ddzsb0n660-radicle-desktop-0.9.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- radicle-desktop

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- radicle-desktop

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- radicle-desktop
