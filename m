From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kata-runtime: 3.16.0 -> 3.21.0
Date: Mon, 29 Dec 2025 15:10:44 +0000
Message-ID: <450535.c3696780534@nixpkgs.nixlore.dev>
In-Reply-To: <450535@nixpkgs.nixlore.dev>
References: <450535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450535#issuecomment-3696780534
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 450535`
Commit: [`e7cfd87397ddaeedcce902b1bdbcb1e670035804`](https://github.com/NixOS/nixpkgs/commit/e7cfd87397ddaeedcce902b1bdbcb1e670035804) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/e7cfd87397ddaeedcce902b1bdbcb1e670035804..pull/450535/head))
Merge: [`9e7ad02c205cc8d385d94769b0937d133cbbe1b9`](https://github.com/NixOS/nixpkgs/commit/9e7ad02c205cc8d385d94769b0937d133cbbe1b9)

Logs: https://github.com/gepbird/nixpkgs-review-gha/actions/runs/20575868614

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-450535-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://gepbird-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  gepbird-nixpkgs-review-gha.cachix.org-1:DXx7aJqJyRfrgSacf/SSVzEaPbrH3lych7ti/zUBol4=
  ' \
  /nix/store/k0v5bv26p8ji38lk4b130m9hqxmyc79n-kata-runtime-3.21.0
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-450535-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://gepbird-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  gepbird-nixpkgs-review-gha.cachix.org-1:DXx7aJqJyRfrgSacf/SSVzEaPbrH3lych7ti/zUBol4=
  ' \
  /nix/store/pb084mj4npg4bk2bn9pxh1qnk345czr4-kata-runtime-3.21.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- kata-runtime

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- kata-runtime

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
