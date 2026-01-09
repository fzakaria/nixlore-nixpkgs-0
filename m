From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dust: 1.2.3 -> 1.2.4
Date: Fri, 09 Jan 2026 11:26:51 +0000
Message-ID: <478291.c3728518161@nixpkgs.nixlore.dev>
In-Reply-To: <478291@nixpkgs.nixlore.dev>
References: <478291@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478291#issuecomment-3728518161
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 478291`
Commit: [`da2daa6b3954e986414f1c56142808ba8e5d592d`](https://github.com/NixOS/nixpkgs/commit/da2daa6b3954e986414f1c56142808ba8e5d592d) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/da2daa6b3954e986414f1c56142808ba8e5d592d..pull/478291/head))
Merge: [`e97239241ba317ed831785af5591fbdf6ddf1f58`](https://github.com/NixOS/nixpkgs/commit/e97239241ba317ed831785af5591fbdf6ddf1f58)

Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/20849936742

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-478291-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/y63q6zd312sgxhdmlv8mg7rsavpmvhmr-du-dust-1.2.4
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-478291-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/rnij2a68g299kixrq0ishizyqx892pfd-du-dust-1.2.4
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-478291-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/ycvm59qhh6vq7q7nn2d7f92vxdzbqb6m-du-dust-1.2.4
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-478291-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/i0hk1k15xfhk3jhcnf53hy24133cb8l3-du-dust-1.2.4
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- dust

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- dust

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- dust

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- dust
