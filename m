From: "tbutter" <tbutter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ruri: 3.9.1 -> 3.9.3
Date: Mon, 11 May 2026 05:35:22 +0000
Message-ID: <518933.c4417847331@nixpkgs.nixlore.dev>
In-Reply-To: <518933@nixpkgs.nixlore.dev>
References: <518933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518933#issuecomment-4417847331
X-GitHub-Login: tbutter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 518933`
Commit: [`d82f4a3992f680d42b40211fed1f04efd0da0f4f`](https://github.com/NixOS/nixpkgs/commit/d82f4a3992f680d42b40211fed1f04efd0da0f4f) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/d82f4a3992f680d42b40211fed1f04efd0da0f4f..pull/518933/head))
Merge: [`3097e00586fed0c69425db887ce208568a433767`](https://github.com/NixOS/nixpkgs/commit/3097e00586fed0c69425db887ce208568a433767)

Logs: https://github.com/tbutter/nixpkgs-review-gha/actions/runs/25652145569

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-518933-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/hgjry4byyrfw46kcry9ckgw794lyzisv-ruri-3.9.3
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-518933-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/llc56b2av3cinm3s5xqia9v19szd0bp3-ruri-3.9.3
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- ruri

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- ruri

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
