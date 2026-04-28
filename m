From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_00/10]_[25.11]_talosctl:_1.11.5_=E2=86=92_1.12.6?=
Date: Tue, 28 Apr 2026 18:00:40 +0000
Message-ID: <514478.c4337875370@nixpkgs.nixlore.dev>
In-Reply-To: <514478@nixpkgs.nixlore.dev>
References: <514478@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514478#issuecomment-4337875370
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 514478`
Commit: [`dcf8e2f328801ead6213ee61db898a702ec2803e`](https://github.com/NixOS/nixpkgs/commit/dcf8e2f328801ead6213ee61db898a702ec2803e) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/dcf8e2f328801ead6213ee61db898a702ec2803e..pull/514478/head))
Merge: [`079c8cc07fbee9090aaeca7b92bbb2dac6d3fa47`](https://github.com/NixOS/nixpkgs/commit/079c8cc07fbee9090aaeca7b92bbb2dac6d3fa47)

Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/25069008764

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-514478-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/9b0qmmzp5ny7rricksfvm3fp5yi4mvyz-talosctl-1.12.6
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-514478-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/5rcc1srfz7b17rm57s6p5bj7nkv9rmbi-talosctl-1.12.6
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-514478-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/rlh3rdrywjfjqm5habjk8iqamx9zjdzm-talosctl-1.12.6
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- talosctl

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- talosctl

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- talosctl
