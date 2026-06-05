From: "tbutterbot" <tbutterbot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] backblaze-b2: 4.6.0 -> 4.7.0
Date: Fri, 05 Jun 2026 20:28:16 +0000
Message-ID: <528559.c4635264601@nixpkgs.nixlore.dev>
In-Reply-To: <528559@nixpkgs.nixlore.dev>
References: <528559@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528559#issuecomment-4635264601
X-GitHub-Login: tbutterbot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 528559`
Commit: [`018fe67a343270038932d3b61ededbae02a4c863`](https://github.com/NixOS/nixpkgs/commit/018fe67a343270038932d3b61ededbae02a4c863) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/018fe67a343270038932d3b61ededbae02a4c863..pull/528559/head))
Merge: [`db228e064859e8b0a9879d6d85ae9242519b60e6`](https://github.com/NixOS/nixpkgs/commit/db228e064859e8b0a9879d6d85ae9242519b60e6)

Logs: https://github.com/tbutter/nixpkgs-review-gha/actions/runs/27038096629

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-528559-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/9gdkqg9dhzxiji0nxrd6zwv1siv5l974-backblaze-b2-4.7.0 \
  /nix/store/ccqq34pqyzn23mqnd8yksvlw593qjjvf-backblaze-b2-4.7.0-dist
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-528559-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/6akfx4y92f87gh5b223x8dqwavf4f15n-backblaze-b2-4.7.0 \
  /nix/store/fanma42x6f837a3f13vv0hysayh4zcvj-backblaze-b2-4.7.0-dist
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-528559-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/w2hks2irbkmym0agjx5c3pzis7vwpn99-backblaze-b2-4.7.0 \
  /nix/store/wzwcfzwgsm2v0a7hymrwhmr1rjba7kh8-backblaze-b2-4.7.0-dist
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-528559-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/sc9ilbp1s6cbnbrydpkcf3r2230rx99i-backblaze-b2-4.7.0 \
  /nix/store/r80z15j6m4zhr57sq3dz9x1yi79baqz2-backblaze-b2-4.7.0-dist
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- backblaze-b2

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- backblaze-b2

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- backblaze-b2

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- backblaze-b2
