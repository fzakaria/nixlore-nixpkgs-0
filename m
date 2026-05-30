From: "tbutterbot" <tbutterbot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] goldendict-ng: 26.3.0 -> 26.5.6
Date: Sat, 30 May 2026 20:38:49 +0000
Message-ID: <526114.c4584585844@nixpkgs.nixlore.dev>
In-Reply-To: <526114@nixpkgs.nixlore.dev>
References: <526114@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526114#issuecomment-4584585844
X-GitHub-Login: tbutterbot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 526114`
Commit: [`2544f1053703fe66e880cd1f69f82cdced1153c9`](https://github.com/NixOS/nixpkgs/commit/2544f1053703fe66e880cd1f69f82cdced1153c9) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/2544f1053703fe66e880cd1f69f82cdced1153c9..pull/526114/head))
Merge: [`7914041027be526ccde64c55fe8918455f71c12d`](https://github.com/NixOS/nixpkgs/commit/7914041027be526ccde64c55fe8918455f71c12d)

Logs: https://github.com/tbutter/nixpkgs-review-gha/actions/runs/26694149190

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-526114-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/fn5napa3np7hnfps64pcfr91ikfpvl0g-goldendict-ng-26.5.6
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-526114-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/izsf2c86b1zjkbajlp3vgb2difa8zmqq-goldendict-ng-26.5.6
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- goldendict-ng

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- goldendict-ng

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
