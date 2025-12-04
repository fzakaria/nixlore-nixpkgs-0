From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ytdl-sub: 2025.11.27 -> 2025.11.28.post1
Date: Thu, 04 Dec 2025 08:13:26 +0000
Message-ID: <467755.c3610802261@nixpkgs.nixlore.dev>
In-Reply-To: <467755@nixpkgs.nixlore.dev>
References: <467755@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467755#issuecomment-3610802261
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 467755`
Commit: [`0af73f5df57e87fbb2d233b59612a79c95d1c420`](https://github.com/NixOS/nixpkgs/commit/0af73f5df57e87fbb2d233b59612a79c95d1c420) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/0af73f5df57e87fbb2d233b59612a79c95d1c420..pull/467755/head))
Merge: [`0379d38274cbeda38a3d31c9aeb6b83a9389b032`](https://github.com/NixOS/nixpkgs/commit/0379d38274cbeda38a3d31c9aeb6b83a9389b032)

Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/19921617654

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-467755-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/7nym7wng1yzv3ji0fgcnwqd718cmyaip-ytdl-sub-2025.11.28.post1 \
  /nix/store/rbpfyh4f63327m67mwvx6ifc8lf3v0dq-ytdl-sub-2025.11.28.post1-dist
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-467755-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/8d0gaq5r28slvqxkmfimiz9irxxrs1bd-ytdl-sub-2025.11.28.post1 \
  /nix/store/faxhm9qcqvkzgshygfqhidajpczpbnjr-ytdl-sub-2025.11.28.post1-dist
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-467755-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/m4f26ns79y014blyw1cd62ymj5r0qnxj-ytdl-sub-2025.11.28.post1 \
  /nix/store/ywwh8ihhlhxd2m3yzvrhjijd8q0kvrd7-ytdl-sub-2025.11.28.post1-dist
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-467755-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/s1ambr40nkrkh3m32iy8jdynwmnsyjz3-ytdl-sub-2025.11.28.post1 \
  /nix/store/ihl7c77z38y0sg04bdczlm1qqxr3s5l7-ytdl-sub-2025.11.28.post1-dist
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
