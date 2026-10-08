From: "caniko" <caniko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fcast-client: 0.1.0-unstable-2024-05-23 -> 0.1.0-unstable-2026-06-02
Date: Thu, 08 Oct 2026 23:21:24 +0000
Message-ID: <527060.c6070991276@nixpkgs.nixlore.dev>
In-Reply-To: <527060@nixpkgs.nixlore.dev>
References: <527060@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527060#issuecomment-6070991276
X-GitHub-Login: caniko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 527060 --eval github --additional-package fcast-client`
Commit: [`e96405abcd2a3bdc0691fa0bb0723eb187e0932f`](https://github.com/NixOS/nixpkgs/commit/e96405abcd2a3bdc0691fa0bb0723eb187e0932f) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/e96405abcd2a3bdc0691fa0bb0723eb187e0932f..pull/527060/head))
Merge: [`b54260c214c17e2b6f3b8f1963ce1d93c4bde8bf`](https://github.com/NixOS/nixpkgs/commit/b54260c214c17e2b6f3b8f1963ce1d93c4bde8bf)

Logs: https://github.com/caniko/nixpkgs-review-gha/actions/runs/37858188301

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-527060-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.candee.baby/nixpkgs-review-gha' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs-review-gha:0fg7mYWpk0A2L627XE3tdW56J8dvZ2Y/+ATNjkcMfIE=
  ' \
  /nix/store/psq834sh8va43smrkdmij3crv52sszdq-fcast-client-0.1.0-unstable-2026-06-02
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-527060-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.candee.baby/nixpkgs-review-gha' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs-review-gha:0fg7mYWpk0A2L627XE3tdW56J8dvZ2Y/+ATNjkcMfIE=
  ' \
  /nix/store/d29f41h7sccj8ckd7825ihfiibz5nj51-fcast-client-0.1.0-unstable-2026-06-02
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-527060-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.candee.baby/nixpkgs-review-gha' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs-review-gha:0fg7mYWpk0A2L627XE3tdW56J8dvZ2Y/+ATNjkcMfIE=
  ' \
  /nix/store/lshynj11r6xs7fcqvwpyvljxahg4v5cf-fcast-client-0.1.0-unstable-2026-06-02
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- fcast-client

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- fcast-client

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- fcast-client
