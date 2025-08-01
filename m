From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [25.05] dust: 1.2.2 -> 1.2.3
Date: Fri, 01 Aug 2025 13:53:16 +0000
Message-ID: <430123.c3144672307@nixpkgs.nixlore.dev>
In-Reply-To: <430123@nixpkgs.nixlore.dev>
References: <430123@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430123#issuecomment-3144672307
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 430123`
Commit: [`45f7b1605b23965483d8dd007393e5ebced516bb`](https://github.com/NixOS/nixpkgs/commit/45f7b1605b23965483d8dd007393e5ebced516bb) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/45f7b1605b23965483d8dd007393e5ebced516bb..pull/430123/head))
Merge: [`b3ca3c23560bec4c152511a13fe7057d913f71de`](https://github.com/NixOS/nixpkgs/commit/b3ca3c23560bec4c152511a13fe7057d913f71de)

Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/16676550506

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-430123-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/vbn4fwc5256s536ffdsn80gb12nzm1j9-du-dust-1.2.3
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-430123-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/vl55wgpd2ylcpbr50x3k654lf82krcc1-du-dust-1.2.3
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-430123-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/n7jn9si96ph22mmny5fhcnjzdkx398j0-du-dust-1.2.3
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
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- dust

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- dust
