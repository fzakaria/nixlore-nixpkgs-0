From: "tbutterbot" <tbutterbot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git-team: 1.8.1 -> 2.0.0
Date: Fri, 15 May 2026 18:15:49 +0000
Message-ID: <520572.c4462160570@nixpkgs.nixlore.dev>
In-Reply-To: <520572@nixpkgs.nixlore.dev>
References: <520572@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520572#issuecomment-4462160570
X-GitHub-Login: tbutterbot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 520572`
Commit: [`88ee5a972b3c6a1ca8f87c0940d5116197a4e5b0`](https://github.com/NixOS/nixpkgs/commit/88ee5a972b3c6a1ca8f87c0940d5116197a4e5b0) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/88ee5a972b3c6a1ca8f87c0940d5116197a4e5b0..pull/520572/head))
Merge: [`4afd389f0afadbffde6e7b340d21678c0fc29de2`](https://github.com/NixOS/nixpkgs/commit/4afd389f0afadbffde6e7b340d21678c0fc29de2)

Logs: https://github.com/tbutter/nixpkgs-review-gha/actions/runs/25933682095

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-520572-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/x4ifyaza6d0j965qkc850xgh1f11nad4-git-team-2.0.0
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-520572-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/ypdgvcv7mxvjshbvc3m8fq05j9rnm44a-git-team-2.0.0
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-520572-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/gki2lvgmzyghv1dm3yi7w0xq5yrd1p98-git-team-2.0.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- git-team

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- git-team

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- git-team
