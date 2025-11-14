From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] zulu{23,24}: drop
Date: Fri, 14 Nov 2025 21:35:02 +0000
Message-ID: <461707.c3534669107@nixpkgs.nixlore.dev>
In-Reply-To: <461707@nixpkgs.nixlore.dev>
References: <461707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461707#issuecomment-3534669107
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 461707`
Commit: [`550d60aa8372534a95ba2cab967593ef0ca43bff`](https://github.com/NixOS/nixpkgs/commit/550d60aa8372534a95ba2cab967593ef0ca43bff) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/550d60aa8372534a95ba2cab967593ef0ca43bff..pull/461707/head))
Merge: [`c02a082b9fe53de45699151bbf9c95aa3674861f`](https://github.com/NixOS/nixpkgs/commit/c02a082b9fe53de45699151bbf9c95aa3674861f)

Logs: https://github.com/gepbird/nixpkgs-review-gha/actions/runs/19377989868

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-461707-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://gepbird-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  gepbird-nixpkgs-review-gha.cachix.org-1:DXx7aJqJyRfrgSacf/SSVzEaPbrH3lych7ti/zUBol4=
  ' \
  /nix/store/013sbm34f0p939zzlccgd2klynr08wb9-sparrow-2.2.3
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-461707-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://gepbird-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  gepbird-nixpkgs-review-gha.cachix.org-1:DXx7aJqJyRfrgSacf/SSVzEaPbrH3lych7ti/zUBol4=
  ' \
  /nix/store/8b275y40hyjbxgrhgh3si44wa2m1y5vf-sparrow-2.2.3
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- sparrow

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- sparrow

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
