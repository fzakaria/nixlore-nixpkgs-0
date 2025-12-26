From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] orbstack: 2.0.4-19887 -> 2.0.5-19905
Date: Fri, 26 Dec 2025 13:06:34 +0000
Message-ID: <464998.c3692842970@nixpkgs.nixlore.dev>
In-Reply-To: <464998@nixpkgs.nixlore.dev>
References: <464998@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464998#issuecomment-3692842970
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 464998`
Commit: [`0a5d5090fb6795d944b91f7d788234fa1c26bcf4`](https://github.com/NixOS/nixpkgs/commit/0a5d5090fb6795d944b91f7d788234fa1c26bcf4) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/0a5d5090fb6795d944b91f7d788234fa1c26bcf4..pull/464998/head))
Merge: [`a5ffdc0eb4e3ea731aadec152ab7a1388f3651ba`](https://github.com/NixOS/nixpkgs/commit/a5ffdc0eb4e3ea731aadec152ab7a1388f3651ba)

Logs: https://github.com/gepbird/nixpkgs-review-gha/actions/runs/20522806327

Download packages from cache:

- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-464998-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://gepbird-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  gepbird-nixpkgs-review-gha.cachix.org-1:DXx7aJqJyRfrgSacf/SSVzEaPbrH3lych7ti/zUBol4=
  ' \
  /nix/store/pxm73caabpway49fyq56pzkpjnpnn9y5-orbstack-2.0.5-19905
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-464998-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://gepbird-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  gepbird-nixpkgs-review-gha.cachix.org-1:DXx7aJqJyRfrgSacf/SSVzEaPbrH3lych7ti/zUBol4=
  ' \
  /nix/store/bg1myg77gfczgla9lgmdn6ylvqmhnzfj-orbstack-2.0.5-19905
```
---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- orbstack

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- orbstack
