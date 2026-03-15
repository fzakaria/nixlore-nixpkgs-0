From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-25.11] synapse-admin-etkecc: 0.11.1-etke53 -> 0.11.4-etke54
Date: Sun, 15 Mar 2026 11:55:27 +0000
Message-ID: <500046.c4062846658@nixpkgs.nixlore.dev>
In-Reply-To: <500046@nixpkgs.nixlore.dev>
References: <500046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500046#issuecomment-4062846658
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 500046`
Commit: [`76ab0ddf7c0d51ddf9930f87c645ce20bcfbea2b`](https://github.com/NixOS/nixpkgs/commit/76ab0ddf7c0d51ddf9930f87c645ce20bcfbea2b) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/76ab0ddf7c0d51ddf9930f87c645ce20bcfbea2b..pull/500046/head))
Merge: [`13679b8c9ee1d29e62839778f26878bacda206c7`](https://github.com/NixOS/nixpkgs/commit/13679b8c9ee1d29e62839778f26878bacda206c7)

Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/23109761790

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-500046-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/4d0rg3mv2jqwy7kav473rxcs241yhzw4-synapse-admin-etkecc-0.11.4-etke54
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-500046-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/vbs8kkl074lrygx1lpq087b4ig953lww-synapse-admin-etkecc-0.11.4-etke54
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- synapse-admin-etkecc

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- synapse-admin-etkecc
