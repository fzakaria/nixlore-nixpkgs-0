From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hyprshutdown: init at 0-unstable-2026-01-11
Date: Tue, 27 Jan 2026 18:35:57 +0000
Message-ID: <471442.c3806839669@nixpkgs.nixlore.dev>
In-Reply-To: <471442@nixpkgs.nixlore.dev>
References: <471442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471442#issuecomment-3806839669
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 471442 -p hyprshutdown.tests`
Commit: [`daf2f4b9b885c264cec87cc2bef0e4920dd2bfcb`](https://github.com/NixOS/nixpkgs/commit/daf2f4b9b885c264cec87cc2bef0e4920dd2bfcb) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/daf2f4b9b885c264cec87cc2bef0e4920dd2bfcb..pull/471442/head))
Merge: [`d79c4914ff1b946a5e5d7060ad91124fa5e1e4cf`](https://github.com/NixOS/nixpkgs/commit/d79c4914ff1b946a5e5d7060ad91124fa5e1e4cf)

Logs: https://github.com/gepbird/nixpkgs-review-gha/actions/runs/21409353097

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-471442-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://gepbird-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  gepbird-nixpkgs-review-gha.cachix.org-1:DXx7aJqJyRfrgSacf/SSVzEaPbrH3lych7ti/zUBol4=
  ' \
  /nix/store/zxd0bdcm1i90djj29v98g4mzvxlfw0sv-hyprshutdown-help-test-salted-mb0ylzcvi31z
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-471442-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://gepbird-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  gepbird-nixpkgs-review-gha.cachix.org-1:DXx7aJqJyRfrgSacf/SSVzEaPbrH3lych7ti/zUBol4=
  ' \
  /nix/store/a4f0qlw2p1fmik9vc7z0151rhzxdqy9k-hyprshutdown-help-test-salted-pxhvqpf03cfh
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- hyprshutdown.tests.help

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- hyprshutdown.tests.help
