From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ytdl-sub: 2025.09.09 -> 2025.09.13
Date: Sun, 21 Sep 2025 11:26:20 +0000
Message-ID: <444926.c3315932987@nixpkgs.nixlore.dev>
In-Reply-To: <444926@nixpkgs.nixlore.dev>
References: <444926@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444926#issuecomment-3315932987
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 444926`
Commit: [`df361a1b5a911d4ad5ae8592f4ba772fa0a9b3e8`](https://github.com/NixOS/nixpkgs/commit/df361a1b5a911d4ad5ae8592f4ba772fa0a9b3e8) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/df361a1b5a911d4ad5ae8592f4ba772fa0a9b3e8..pull/444926/head))
Merge: [`4ec5c8be05b9e33227d070739e9489502606fc28`](https://github.com/NixOS/nixpkgs/commit/4ec5c8be05b9e33227d070739e9489502606fc28)

Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/17892821274

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-444926-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/f2zsdpg274gnmsx25ahi8s240n5zs3s9-ytdl-sub-2025.09.13 \
  /nix/store/fc2jy3jqyhvrhh7w2m87mzk2nxlvx5gr-ytdl-sub-2025.09.13-dist
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-444926-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/vlnrzwqz027zbzx0ijvy6k3mhnskpnd9-ytdl-sub-2025.09.13 \
  /nix/store/ppixzn8idilypfyl4356vcnbmxsswcpj-ytdl-sub-2025.09.13-dist
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-444926-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/828fxqgwdnxlmp36grfgl1510m1vymh8-ytdl-sub-2025.09.13 \
  /nix/store/3p4g30p28afy0xnbfz2h33nirfrc45al-ytdl-sub-2025.09.13-dist
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-444926-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/ckv2qy6702nlsijcksi3szb5y3yfnanc-ytdl-sub-2025.09.13 \
  /nix/store/h40vi6gax1zm9izh2b8is8vz28xc8q8k-ytdl-sub-2025.09.13-dist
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
