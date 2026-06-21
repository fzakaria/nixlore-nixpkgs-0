From: "tbutterbot" <tbutterbot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sonobuoy: 0.57.3 -> 0.57.4
Date: Sun, 21 Jun 2026 13:49:05 +0000
Message-ID: <533923.c4762181657@nixpkgs.nixlore.dev>
In-Reply-To: <533923@nixpkgs.nixlore.dev>
References: <533923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533923#issuecomment-4762181657
X-GitHub-Login: tbutterbot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 533923`
Commit: [`0d785bcb40cecbe34d55b9a223947b76eb8d6697`](https://github.com/NixOS/nixpkgs/commit/0d785bcb40cecbe34d55b9a223947b76eb8d6697) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/0d785bcb40cecbe34d55b9a223947b76eb8d6697..pull/533923/head))
Merge: [`f7b0ab9bb32be2c5fbe1271d960779b81d4e9df1`](https://github.com/NixOS/nixpkgs/commit/f7b0ab9bb32be2c5fbe1271d960779b81d4e9df1)

Logs: https://github.com/tbutter/nixpkgs-review-gha/actions/runs/27906167360

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-533923-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/izimgc29bzkm2jbr20b93wx0rl2j93x3-sonobuoy-0.57.4
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-533923-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/fpbx6mb4y7wimm9vggj5dm2j1kql1y1g-sonobuoy-0.57.4
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-533923-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/xqy27qn4m3hnxrf6wp231ysimx3x9rxy-sonobuoy-0.57.4
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-533923-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/ybk8hmjpqjjzqyizfrczdc7782vq9zk0-sonobuoy-0.57.4
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- sonobuoy

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- sonobuoy

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- sonobuoy

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- sonobuoy
