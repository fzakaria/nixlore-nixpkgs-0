From: "tbutter" <tbutter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mgmt: 1.0.1 -> 1.0.2
Date: Fri, 01 May 2026 19:21:39 +0000
Message-ID: <515384.c4361175491@nixpkgs.nixlore.dev>
In-Reply-To: <515384@nixpkgs.nixlore.dev>
References: <515384@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515384#issuecomment-4361175491
X-GitHub-Login: tbutter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 515384`
Commit: [`9e2cda8d87f5b278e164903b36f3271aa95d7dfe`](https://github.com/NixOS/nixpkgs/commit/9e2cda8d87f5b278e164903b36f3271aa95d7dfe) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/9e2cda8d87f5b278e164903b36f3271aa95d7dfe..pull/515384/head))
Merge: [`da62e20f8f4b4d46aa260de7378fa1098bf81533`](https://github.com/NixOS/nixpkgs/commit/da62e20f8f4b4d46aa260de7378fa1098bf81533)

Logs: https://github.com/tbutter/nixpkgs-review-gha/actions/runs/25229001582

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-515384-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/n2v301h4xzbsgwi6s3dkfxaiqh1h2vqn-mgmt-1.0.2
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-515384-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/mg57vr8ag0sjmhjmlvghwlq36dc6kxq1-mgmt-1.0.2
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- mgmt

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- mgmt

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
