From: "tbutter" <tbutter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gavl: init at 2.0.1
Date: Mon, 11 May 2026 05:41:31 +0000
Message-ID: <518832.c4417871043@nixpkgs.nixlore.dev>
In-Reply-To: <518832@nixpkgs.nixlore.dev>
References: <518832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518832#issuecomment-4417871043
X-GitHub-Login: tbutter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 518832`
Commit: [`05f5cb5851a4aaded42e60c9dc4d8ac753a67e81`](https://github.com/NixOS/nixpkgs/commit/05f5cb5851a4aaded42e60c9dc4d8ac753a67e81) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/05f5cb5851a4aaded42e60c9dc4d8ac753a67e81..pull/518832/head))
Merge: [`9b8e348e1bc6afed40a21fd00ad2784d934c44b0`](https://github.com/NixOS/nixpkgs/commit/9b8e348e1bc6afed40a21fd00ad2784d934c44b0)

Logs: https://github.com/tbutter/nixpkgs-review-gha/actions/runs/25652272869

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-518832-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/kmaghqvm1xi2c490qbpr923m1yaid2rl-gavl-2.0.1
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-518832-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/mfq8za9cwnpl3fsn0ak2gqg79q18yw82-gavl-2.0.1
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- gavl

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- gavl

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
