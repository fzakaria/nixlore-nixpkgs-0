From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] [25.05] xh: 0.24.1 -> 0.25.0
Date: Sat, 20 Sep 2025 16:45:20 +0000
Message-ID: <444685.c3315098114@nixpkgs.nixlore.dev>
In-Reply-To: <444685@nixpkgs.nixlore.dev>
References: <444685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444685#issuecomment-3315098114
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 444685`
Commit: [`32d5efb370227a1722d063464602f924c2fe65be`](https://github.com/NixOS/nixpkgs/commit/32d5efb370227a1722d063464602f924c2fe65be) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/32d5efb370227a1722d063464602f924c2fe65be..pull/444685/head))
Merge: [`ec2ced75d7ef479d7984e7a0f8d5b9e5d76998db`](https://github.com/NixOS/nixpkgs/commit/ec2ced75d7ef479d7984e7a0f8d5b9e5d76998db)

Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/17882185646

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-444685-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/v8hajfs6wyhdfxqwyvl6a1g96grfp9nv-xh-0.25.0
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-444685-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/pa7izmsgkxqi1h6fxbflqpj644f7mg8b-xh-0.25.0
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-444685-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/y5lflilfi57cxqsblj4bm5pnvgvbpyx9-xh-0.25.0
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-444685-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/rip3g0i9why89n12mw06vp4nfp39712b-xh-0.25.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- xh

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- xh

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- xh

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- xh
