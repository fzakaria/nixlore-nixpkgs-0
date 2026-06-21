From: "tbutterbot" <tbutterbot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] realm: 2.8.0 -> 2.9.4
Date: Sun, 21 Jun 2026 13:41:44 +0000
Message-ID: <533920.c4762163904@nixpkgs.nixlore.dev>
In-Reply-To: <533920@nixpkgs.nixlore.dev>
References: <533920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533920#issuecomment-4762163904
X-GitHub-Login: tbutterbot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 533920`
Commit: [`e81f2612d32d56c3e9258c033baa5735151667c2`](https://github.com/NixOS/nixpkgs/commit/e81f2612d32d56c3e9258c033baa5735151667c2) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/e81f2612d32d56c3e9258c033baa5735151667c2..pull/533920/head))
Merge: [`6b7c06dd837951e13da636a5c0587bef6da1c870`](https://github.com/NixOS/nixpkgs/commit/6b7c06dd837951e13da636a5c0587bef6da1c870)

Logs: https://github.com/tbutter/nixpkgs-review-gha/actions/runs/27905851101

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-533920-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/8hxq4bj18wbspc41qajxnxh59jbyc39b-realm-2.9.4
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-533920-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/v7nl09qa0hfd2v40rbj2z84bsglabjij-realm-2.9.4
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-533920-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/rlcras5v247np7yhc2jibp02wlj4ycbn-realm-2.9.4
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-533920-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/n5qwc550k6pz13jn9lr7v0l5fanhckyh-realm-2.9.4
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- realm

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- realm

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- realm

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- realm
