From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ketesa: 0.11.4-etke54 -> 1.1.0
Date: Fri, 03 Apr 2026 11:10:38 +0000
Message-ID: <506270.c4183036573@nixpkgs.nixlore.dev>
In-Reply-To: <506270@nixpkgs.nixlore.dev>
References: <506270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506270#issuecomment-4183036573
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 506270`
Commit: [`c65fd34f3b76a9e2b089352fcf4e03a4f53032ec`](https://github.com/NixOS/nixpkgs/commit/c65fd34f3b76a9e2b089352fcf4e03a4f53032ec) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/c65fd34f3b76a9e2b089352fcf4e03a4f53032ec..pull/506270/head))
Merge: [`0a68d21d23e8b07679397e354ee1aaef514ec309`](https://github.com/NixOS/nixpkgs/commit/0a68d21d23e8b07679397e354ee1aaef514ec309)

Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/23944051292

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-506270-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/5q3gnbxv6m319bc233rcaad4anrj7siz-ketesa-1.0.0
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-506270-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/kag1map5nz9dixhqj94wq39cmzx25n8x-ketesa-1.0.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- ketesa

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- ketesa

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- ketesa
