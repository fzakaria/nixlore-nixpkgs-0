From: "cameronraysmith" <cameronraysmith@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] atuin: 18.13.6 -> 18.15.2
Date: Mon, 20 Apr 2026 15:08:24 +0000
Message-ID: <510726.c4281986780@nixpkgs.nixlore.dev>
In-Reply-To: <510726@nixpkgs.nixlore.dev>
References: <510726@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510726#issuecomment-4281986780
X-GitHub-Login: cameronraysmith
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 510726`
Commit: [`bd2c78805c1439d2a0b2be35c828b6fca7dfb279`](https://github.com/NixOS/nixpkgs/commit/bd2c78805c1439d2a0b2be35c828b6fca7dfb279) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/bd2c78805c1439d2a0b2be35c828b6fca7dfb279..pull/510726/head))
Merge: [`84088a8c61fbcf6d987001c3bff3e214f3283984`](https://github.com/NixOS/nixpkgs/commit/84088a8c61fbcf6d987001c3bff3e214f3283984)

Logs: https://github.com/cameronraysmith/nixpkgs-review-gha/actions/runs/24673969114

Download packages from cache:

- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-510726-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://cameronraysmith.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  cameronraysmith.cachix.org-1:aC8ZcRCVcQql77Qn//Q1jrKkiDGir+pIUjhUunN6aio=
  ' \
  /nix/store/ld833h6dklx3mmffxvvmh6jc7qxykbla-atuin-18.15.2
```
---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- atuin
