From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mergiraf: 0.12.1 -> 0.13.0
Date: Thu, 24 Jul 2025 11:17:09 +0000
Message-ID: <428020.c3113068532@nixpkgs.nixlore.dev>
In-Reply-To: <428020@nixpkgs.nixlore.dev>
References: <428020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428020#issuecomment-3113068532
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 428020`
Commit: [`1226417d36b9927f44063af04a0c689313ff2b9b`](https://github.com/NixOS/nixpkgs/commit/1226417d36b9927f44063af04a0c689313ff2b9b) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/1226417d36b9927f44063af04a0c689313ff2b9b..pull/428020/head))
Merge: [`2131c7d574a5da5f148d52bb2aa43d50195759a3`](https://github.com/NixOS/nixpkgs/commit/2131c7d574a5da5f148d52bb2aa43d50195759a3)

Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/16495045117

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-428020-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/y070i2wzs4lxhgr5ipyi6kxqvm2kmvz4-mergiraf-0.13.0
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-428020-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/g5qc5sbyws7xk5m39laqyjjz222xjp58-mergiraf-0.13.0
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-428020-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/iz613p11lhjhfkp18ljqcq1vlgkabpx4-mergiraf-0.13.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- mergiraf

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- mergiraf

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- mergiraf

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- mergiraf
