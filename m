From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sigsum: 0.13.1 -> 0.14.0
Date: Sun, 18 Jan 2026 10:14:49 +0000
Message-ID: <481270.c3765135486@nixpkgs.nixlore.dev>
In-Reply-To: <481270@nixpkgs.nixlore.dev>
References: <481270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481270#issuecomment-3765135486
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 481270`
Commit: [`c7c12c18d7adf514232f6adb7f460f4dfe021c90`](https://github.com/NixOS/nixpkgs/commit/c7c12c18d7adf514232f6adb7f460f4dfe021c90) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/c7c12c18d7adf514232f6adb7f460f4dfe021c90..pull/481270/head))
Merge: [`ec5b459359276ddaeda2b50524a6361816602e12`](https://github.com/NixOS/nixpkgs/commit/ec5b459359276ddaeda2b50524a6361816602e12)

Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/21109957070

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-481270-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/yb27g9qcx0kl90plrhym46v6sdd32va1-sigsum-0.14.0
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-481270-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/ikpgxcmzj0lijp2spv2sbkc2l4cz63qv-sigsum-0.14.0
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-481270-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/cwhzxxf6dl8y3kp5gazrkccv3rgd726f-sigsum-0.14.0
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-481270-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/8f5g2lzj6p0nphhs3brsrya9gxhw0kg9-sigsum-0.14.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- sigsum

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- sigsum

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- sigsum

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- sigsum
