From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] zipline: 4.2.0 -> 4.2.1, set git sha
Date: Thu, 31 Jul 2025 12:16:16 +0000
Message-ID: <429660.c3139732270@nixpkgs.nixlore.dev>
In-Reply-To: <429660@nixpkgs.nixlore.dev>
References: <429660@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429660#issuecomment-3139732270
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 429660`
Commit: [`ec82ddc977dc3121e7fc601af1b90838375f6e14`](https://github.com/NixOS/nixpkgs/commit/ec82ddc977dc3121e7fc601af1b90838375f6e14) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/ec82ddc977dc3121e7fc601af1b90838375f6e14..pull/429660/head))
Merge: [`cb8a5609cc0dc8a321e8ce1747990c620e6ffcdd`](https://github.com/NixOS/nixpkgs/commit/cb8a5609cc0dc8a321e8ce1747990c620e6ffcdd)

Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/16647842992

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-429660-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/j0rx8wc2l61qqv0bdym2xsabvkrmlbvp-zipline-4.2.1
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-429660-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/p4dcm6jzsx2zajicz77d1sawbibshm2j-zipline-4.2.1
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- zipline

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- zipline
