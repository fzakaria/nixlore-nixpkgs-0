From: "tbutterbot" <tbutterbot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] storj-uplink: 1.142.7 -> 1.153.2
Date: Sat, 16 May 2026 15:49:25 +0000
Message-ID: <520982.c4467321361@nixpkgs.nixlore.dev>
In-Reply-To: <520982@nixpkgs.nixlore.dev>
References: <520982@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520982#issuecomment-4467321361
X-GitHub-Login: tbutterbot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 520982`
Commit: [`05022529205cd0739899b619d3fb0f45a95d7670`](https://github.com/NixOS/nixpkgs/commit/05022529205cd0739899b619d3fb0f45a95d7670) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/05022529205cd0739899b619d3fb0f45a95d7670..pull/520982/head))
Merge: [`f2bf460d8e6eb00cd03726da280094bde9d3ce69`](https://github.com/NixOS/nixpkgs/commit/f2bf460d8e6eb00cd03726da280094bde9d3ce69)

Logs: https://github.com/tbutter/nixpkgs-review-gha/actions/runs/25965908305

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-520982-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/czbn7w8279wi06bvwjzyypq747wh83dl-storj-uplink-1.153.2
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-520982-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/j4643v5aq47qp9bx574svnl0xqq89d7f-storj-uplink-1.153.2
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-520982-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/wdzhrghskffd0v63qsh2qayyc1jjzxs7-storj-uplink-1.153.2
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-520982-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/03g2gmhma6yg3a4yipb9ag8bdfwq3j3a-storj-uplink-1.153.2
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- storj-uplink

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- storj-uplink

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- storj-uplink

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- storj-uplink
