From: "Adda0" <Adda0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] atuin-desktop: 0.1.3 -> 0.1.11
Date: Fri, 14 Nov 2025 07:54:40 +0000
Message-ID: <461304.c3531413627@nixpkgs.nixlore.dev>
In-Reply-To: <461304@nixpkgs.nixlore.dev>
References: <461304@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461304#issuecomment-3531413627
X-GitHub-Login: Adda0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 461304`
Commit: [`8737e855b89b3d78f9744806e22ef3a02c339853`](https://github.com/NixOS/nixpkgs/commit/8737e855b89b3d78f9744806e22ef3a02c339853) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/8737e855b89b3d78f9744806e22ef3a02c339853..pull/461304/head))
Merge: [`bd73236a08f48f75750b2a3000a0ccd89aa6d312`](https://github.com/NixOS/nixpkgs/commit/bd73236a08f48f75750b2a3000a0ccd89aa6d312)

Logs: https://github.com/Adda0/nixpkgs-review-gha/actions/runs/19357083734

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-461304-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://adda-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  adda-nixpkgs-review-gha.cachix.org-1:Su6AY0Jzes6OsLLrBT/YWh+5fCCn4rfpaUrACh+e9AE=
  ' \
  /nix/store/27hmq073bf7y3f8fd8dsvk4dfgfzg24l-atuin-desktop-0.1.11
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-461304-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://adda-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  adda-nixpkgs-review-gha.cachix.org-1:Su6AY0Jzes6OsLLrBT/YWh+5fCCn4rfpaUrACh+e9AE=
  ' \
  /nix/store/xmp2n401nx2kr7yh37dbg1cnrswim51z-atuin-desktop-0.1.11
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-461304-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://adda-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  adda-nixpkgs-review-gha.cachix.org-1:Su6AY0Jzes6OsLLrBT/YWh+5fCCn4rfpaUrACh+e9AE=
  ' \
  /nix/store/j3pshbdb8gqkc25z635isrlng171jh7d-atuin-desktop-0.1.11
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-461304-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://adda-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  adda-nixpkgs-review-gha.cachix.org-1:Su6AY0Jzes6OsLLrBT/YWh+5fCCn4rfpaUrACh+e9AE=
  ' \
  /nix/store/3gsrhjg44yv5hj0swaqq2gbm5qhrmrsd-atuin-desktop-0.1.11
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- atuin-desktop

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- atuin-desktop

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- atuin-desktop

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- atuin-desktop
