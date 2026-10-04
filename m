From: "caniko" <caniko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] retoc: init at 0.1.5
Date: Sun, 04 Oct 2026 07:37:54 +0000
Message-ID: <513969.c5977766634@nixpkgs.nixlore.dev>
In-Reply-To: <513969@nixpkgs.nixlore.dev>
References: <513969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513969#issuecomment-5977766634
X-GitHub-Login: caniko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 513969 --eval local -p retoc`
Commit: [`6e014416b461d4ca2bfc0355cb6df56a38fa7f62`](https://github.com/NixOS/nixpkgs/commit/6e014416b461d4ca2bfc0355cb6df56a38fa7f62) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/6e014416b461d4ca2bfc0355cb6df56a38fa7f62..pull/513969/head))
Merge: [`303bb9cf93a6b33d45bc482d8702b86e7ce4dec4`](https://github.com/NixOS/nixpkgs/commit/303bb9cf93a6b33d45bc482d8702b86e7ce4dec4)

Logs: https://github.com/caniko/nixpkgs-review-gha/actions/runs/37175833460

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-513969-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.candee.baby/nixpkgs-review-gha' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs-review-gha:0fg7mYWpk0A2L627XE3tdW56J8dvZ2Y/+ATNjkcMfIE=
  ' \
  /nix/store/5h9d49ga9i82ch6ds2yfrzl56fzvbv10-retoc-0.1.5
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- retoc
