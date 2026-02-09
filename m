From: "Misaka13514" <Misaka13514@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hmcl: 3.9.2 -> 3.10.2
Date: Mon, 09 Feb 2026 05:41:15 +0000
Message-ID: <486845.c3869467564@nixpkgs.nixlore.dev>
In-Reply-To: <486845@nixpkgs.nixlore.dev>
References: <486845@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486845#issuecomment-3869467564
X-GitHub-Login: Misaka13514
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 486845`
Commit: [`279a22c6d1296c33b5b38657e3c53359edae9074`](https://github.com/NixOS/nixpkgs/commit/279a22c6d1296c33b5b38657e3c53359edae9074) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/279a22c6d1296c33b5b38657e3c53359edae9074..pull/486845/head))
Merge: [`47c2b32193699b71b80e27bc9a7ef7387a5b55f7`](https://github.com/NixOS/nixpkgs/commit/47c2b32193699b71b80e27bc9a7ef7387a5b55f7)

Logs: https://github.com/Misaka13514/nixpkgs-review-gha/actions/runs/21813472152

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-486845-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://qwq.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  qwq.cachix.org-1:6oLjcmKAkh2QcM2eB4CU7daxcv4N7W28p0mAjZaqZOQ=
  ' \
  /nix/store/9sl39bcf059d3ds1w1z4ygizvj3vvgxl-hmcl-3.10.2
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-486845-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://qwq.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  qwq.cachix.org-1:6oLjcmKAkh2QcM2eB4CU7daxcv4N7W28p0mAjZaqZOQ=
  ' \
  /nix/store/pdl3gfvcj3wn7xkjjh43id4cyis2fpb9-hmcl-3.10.2
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-486845-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://qwq.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  qwq.cachix.org-1:6oLjcmKAkh2QcM2eB4CU7daxcv4N7W28p0mAjZaqZOQ=
  ' \
  /nix/store/r02zkvdkm3vjm4vp3gm8bw5idwn4rjml-hmcl-3.10.2
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-486845-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://qwq.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  qwq.cachix.org-1:6oLjcmKAkh2QcM2eB4CU7daxcv4N7W28p0mAjZaqZOQ=
  ' \
  /nix/store/sq7ywdp8cwzi230dnh4hn64cwbvm8y07-hmcl-3.10.2
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- hmcl

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- hmcl

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- hmcl

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- hmcl
