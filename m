From: "tbutterbot" <tbutterbot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gzrt: 0.8 -> 0.9.1
Date: Mon, 15 Jun 2026 07:23:29 +0000
Message-ID: <531911.c4705526338@nixpkgs.nixlore.dev>
In-Reply-To: <531911@nixpkgs.nixlore.dev>
References: <531911@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531911#issuecomment-4705526338
X-GitHub-Login: tbutterbot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 531911`
Commit: [`17f3d5cd17c3266788bd109df10b01669454f60b`](https://github.com/NixOS/nixpkgs/commit/17f3d5cd17c3266788bd109df10b01669454f60b) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/17f3d5cd17c3266788bd109df10b01669454f60b..pull/531911/head))
Merge: [`923344bae7e53b9c1330c434a0ae6ff87d1fcb38`](https://github.com/NixOS/nixpkgs/commit/923344bae7e53b9c1330c434a0ae6ff87d1fcb38)

Logs: https://github.com/tbutter/nixpkgs-review-gha/actions/runs/27530312952

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-531911-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/283vz8dcr9kqh07p0cphl3sgbr82pyw0-gzrt-0.9.1
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-531911-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/6hfln4ilvwn3awx22psi4l093rlk2qw9-gzrt-0.9.1
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-531911-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/b8xrd84df950fdwjjrqggq74njvkmshd-gzrt-0.9.1
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-531911-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/19kpzla1imqsp9myqwpwa10ds0kq3gji-gzrt-0.9.1
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- gzrt

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- gzrt

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- gzrt

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- gzrt
