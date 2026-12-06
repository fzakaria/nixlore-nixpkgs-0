From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] responsively-app: init at 2.0.0
Date: Sun, 06 Dec 2026 12:36:06 +0000
Message-ID: <598297.c7457496833@nixpkgs.nixlore.dev>
In-Reply-To: <598297@nixpkgs.nixlore.dev>
References: <598297@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598297#issuecomment-7457496833
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b0cc51e`](https://github.com/Defelo/nixpkgs-review-gha/commit/b0cc51ee0f6c9184a573102f314ccaf77a8321a6))

Command: `nixpkgs-review pr 598297`
Commit: [`fa46f167f62f5f19802c454bb0ae970cffb78c8a`](https://github.com/NixOS/nixpkgs/commit/fa46f167f62f5f19802c454bb0ae970cffb78c8a) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/fa46f167f62f5f19802c454bb0ae970cffb78c8a..pull/598297/head))
Merge: [`67daa9305bc96d119e8e7e03635ad8926fe3b581`](https://github.com/NixOS/nixpkgs/commit/67daa9305bc96d119e8e7e03635ad8926fe3b581)

Triggered by @schembriaiden (81376423)
Logs: https://github.com/schembriaiden/nixpkgs-review-gha/actions/runs/47649306838/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://schembriaiden.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    schembriaiden.cachix.org-1:RZFUtz2M+lZMB92WeB1Sr7HuwEmE5AIKgswai7oG8is=
  ' \
  /nix/store/v1blyhqdx00dcb513vrmccqj8kqik8pd-responsively-app-2.0.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://schembriaiden.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    schembriaiden.cachix.org-1:RZFUtz2M+lZMB92WeB1Sr7HuwEmE5AIKgswai7oG8is=
  ' \
  /nix/store/n61f4ihh0msqm2r4gkcip5civa96a87d-responsively-app-2.0.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://schembriaiden.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    schembriaiden.cachix.org-1:RZFUtz2M+lZMB92WeB1Sr7HuwEmE5AIKgswai7oG8is=
  ' \
  /nix/store/j29bjk542axh6j9i03h4qxr5343ssisf-responsively-app-2.0.0
```
---
### `x86_64-linux`
:white_check_mark: 1 package built:

- responsively-app

---
### `aarch64-linux`
:white_check_mark: 1 package built:

- responsively-app

---
### `aarch64-darwin` (sandbox = relaxed)
:white_check_mark: 1 package built:

- responsively-app
