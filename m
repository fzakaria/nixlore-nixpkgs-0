From: "tbutterbot" <tbutterbot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] copywrite: 0.25.1 -> 0.25.3
Date: Tue, 26 May 2026 10:19:26 +0000
Message-ID: <524399.c4543310007@nixpkgs.nixlore.dev>
In-Reply-To: <524399@nixpkgs.nixlore.dev>
References: <524399@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524399#issuecomment-4543310007
X-GitHub-Login: tbutterbot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 524399`
Commit: [`f8c7f671aeb3ea672afcd88d33b3522de477872f`](https://github.com/NixOS/nixpkgs/commit/f8c7f671aeb3ea672afcd88d33b3522de477872f) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/f8c7f671aeb3ea672afcd88d33b3522de477872f..pull/524399/head))
Merge: [`2747119e1a14b95376116250ba99946ec60679da`](https://github.com/NixOS/nixpkgs/commit/2747119e1a14b95376116250ba99946ec60679da)

Logs: https://github.com/tbutter/nixpkgs-review-gha/actions/runs/26446096042

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-524399-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/bbmd7frdvdib33di6k486dy5dnfy59h0-copywrite-0.25.3
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-524399-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/31z7salfaskcw63yj802lzhn9qw026f1-copywrite-0.25.3
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-524399-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/j8cbw36dl6w61fqh21pj0inb5bbq3qlv-copywrite-0.25.3
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-524399-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/dxzh9jma5gq2ymybdfr28ksax7jbriyx-copywrite-0.25.3
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- copywrite

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- copywrite

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- copywrite

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- copywrite
