From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ytdl-sub: 2025.11.18 -> 2025.11.27
Date: Thu, 27 Nov 2025 22:49:52 +0000
Message-ID: <465755.c3587449862@nixpkgs.nixlore.dev>
In-Reply-To: <465755@nixpkgs.nixlore.dev>
References: <465755@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465755#issuecomment-3587449862
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 465755`
Commit: [`d350a8fa5a443d26756a708ae9da7609b8fc74ae`](https://github.com/NixOS/nixpkgs/commit/d350a8fa5a443d26756a708ae9da7609b8fc74ae) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/d350a8fa5a443d26756a708ae9da7609b8fc74ae..pull/465755/head))
Merge: [`c76e5ba300edb347c4c0fb46e50d6853d4b48b76`](https://github.com/NixOS/nixpkgs/commit/c76e5ba300edb347c4c0fb46e50d6853d4b48b76)

Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/19749089177

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-465755-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/1w0abd2id48yai7h7m3fnpagkkbs1zlp-ytdl-sub-2025.11.27 \
  /nix/store/5nxnhgzmar3z6f5s41yskbpxc6d52ahf-ytdl-sub-2025.11.27-dist
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-465755-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/2qmmj7m25d57nny0x28sky932klwmid9-ytdl-sub-2025.11.27 \
  /nix/store/rj4bxm73p1qqa11ski0qg152nfcbr81d-ytdl-sub-2025.11.27-dist
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-465755-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/smjhv6c3kn30jir1zhdv371l7sm51459-ytdl-sub-2025.11.27 \
  /nix/store/kh2iadnr8y1i7nlhimyv36kv2hqxldac-ytdl-sub-2025.11.27-dist
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-465755-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/78g591y045knm54qzjbphi5cvqvcx3rd-ytdl-sub-2025.11.27 \
  /nix/store/0afizwg15dk499x3mnpq0lgnwjlff3b7-ytdl-sub-2025.11.27-dist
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
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 2 packages built:

- ytdl-sub
- ytdl-sub.dist

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 2 packages built:

- ytdl-sub
- ytdl-sub.dist
