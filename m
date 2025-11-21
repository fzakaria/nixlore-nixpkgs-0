From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ytdl-sub: 2025.11.07.post1 -> 2025.11.18
Date: Fri, 21 Nov 2025 17:38:38 +0000
Message-ID: <463713.c3564020507@nixpkgs.nixlore.dev>
In-Reply-To: <463713@nixpkgs.nixlore.dev>
References: <463713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463713#issuecomment-3564020507
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 463713`
Commit: [`1a4fadf9d7980c090ea207427a923d6da957f992`](https://github.com/NixOS/nixpkgs/commit/1a4fadf9d7980c090ea207427a923d6da957f992) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/1a4fadf9d7980c090ea207427a923d6da957f992..pull/463713/head))
Merge: [`13c36baf69a1a8b22b2744a1c63b7afb2b552c31`](https://github.com/NixOS/nixpkgs/commit/13c36baf69a1a8b22b2744a1c63b7afb2b552c31)

Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/19578012153

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-463713-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/mn9qa67h2hfxy9fr33skjg6qdzdiy6yw-ytdl-sub-2025.11.18 \
  /nix/store/j6bwzx96j16p30jn6qc4z3bm57kxqq3d-ytdl-sub-2025.11.18-dist
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-463713-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/6003j91dnhrd4y0y76gamw5iyngfdmr3-ytdl-sub-2025.11.18 \
  /nix/store/l8qmc49ll4sap6cnnwhknwvd8f9gpxw6-ytdl-sub-2025.11.18-dist
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-463713-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/5xky0rxwdkg2wlgiw2k32c33qd092kl5-ytdl-sub-2025.11.18 \
  /nix/store/zvxyq6qk6y4swj04f3s6pz9ysi57xrmi-ytdl-sub-2025.11.18-dist
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-463713-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/sj9xvnqdkqqaz8jz8gx8pjr0wl94512b-ytdl-sub-2025.11.18 \
  /nix/store/w36597zvqxgf9fkdxzji2l5vxwcrznnr-ytdl-sub-2025.11.18-dist
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- ytdl-sub
- ytdl-sub.dist

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- ytdl-sub
- ytdl-sub.dist

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 2 packages built:

- ytdl-sub
- ytdl-sub.dist

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 2 packages built:

- ytdl-sub
- ytdl-sub.dist
