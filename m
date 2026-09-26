From: "caniko" <caniko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/51] paperclip: init at 0.3.1, nixos/paperclip: init
Date: Sat, 26 Sep 2026 23:41:11 +0000
Message-ID: <567242.c5850982343@nixpkgs.nixlore.dev>
In-Reply-To: <567242@nixpkgs.nixlore.dev>
References: <567242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567242#issuecomment-5850982343
X-GitHub-Login: caniko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 567242 --package paperclip --additional-package nixosTests.paperclip`
Commit: [`b5ed274eb69fe455d2a9d1a44f45f736b0be8b6f`](https://github.com/NixOS/nixpkgs/commit/b5ed274eb69fe455d2a9d1a44f45f736b0be8b6f) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/b5ed274eb69fe455d2a9d1a44f45f736b0be8b6f..pull/567242/head))
Merge: [`83f9bf197891513bf200e74659dd321eb3f72758`](https://github.com/NixOS/nixpkgs/commit/83f9bf197891513bf200e74659dd321eb3f72758)

Logs: https://github.com/caniko/nixpkgs-review-gha/actions/runs/36278876041

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-567242-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.candee.baby/nixpkgs-review-gha' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs-review-gha:0fg7mYWpk0A2L627XE3tdW56J8dvZ2Y/+ATNjkcMfIE=
  ' \
  /nix/store/9faalirvh023zfjbnfn7l3z60148nxz8-vm-test-run-paperclip \
  /nix/store/k78g5fqcz8b1cpwindsm5y1k698drc77-paperclip-0.3.1-unstable-2026-09-26
```
---
### `x86_64-linux`

  :white_check_mark: 1 test built:

- nixosTests.paperclip

  :white_check_mark: 1 package built:

- paperclip
