From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] zipline: 4.2.0 -> 4.2.1, set git sha
Date: Wed, 30 Jul 2025 18:56:10 +0000
Message-ID: <429660.c3137488990@nixpkgs.nixlore.dev>
In-Reply-To: <429660@nixpkgs.nixlore.dev>
References: <429660@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429660#issuecomment-3137488990
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 429660`
Commit: [`6087625ade5740b32785d3467332a5d93a64de64`](https://github.com/NixOS/nixpkgs/commit/6087625ade5740b32785d3467332a5d93a64de64) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/6087625ade5740b32785d3467332a5d93a64de64..pull/429660/head))
Merge: [`a52a3c403512f18043fd5806eac40ed4a84b11d3`](https://github.com/NixOS/nixpkgs/commit/a52a3c403512f18043fd5806eac40ed4a84b11d3)

Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/16630956272

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-429660-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/18v9bpipnk5gcdfphb8sz5gqjwqm2a04-zipline-4.2.1
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-429660-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/b3cbbfz3s6sz8ng1l9ll7q9gfm523sm3-zipline-4.2.1
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- zipline

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- zipline

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
