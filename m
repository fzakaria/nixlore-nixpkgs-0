From: "tbutterbot" <tbutterbot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] isolate: 2.3 -> 2.5
Date: Wed, 03 Jun 2026 18:06:54 +0000
Message-ID: <527674.c4615363313@nixpkgs.nixlore.dev>
In-Reply-To: <527674@nixpkgs.nixlore.dev>
References: <527674@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527674#issuecomment-4615363313
X-GitHub-Login: tbutterbot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 527674`
Commit: [`91052f123336bfaca0afa2164c9ca6b55d310708`](https://github.com/NixOS/nixpkgs/commit/91052f123336bfaca0afa2164c9ca6b55d310708) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/91052f123336bfaca0afa2164c9ca6b55d310708..pull/527674/head))
Merge: [`47e8b9f3565eb54bcc0c04670c1dd384c1f8c86f`](https://github.com/NixOS/nixpkgs/commit/47e8b9f3565eb54bcc0c04670c1dd384c1f8c86f)

Logs: https://github.com/tbutter/nixpkgs-review-gha/actions/runs/26903384252

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-527674-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/skfrp4c23f8f5iykg9jd3d65vcy0244z-isolate-2.5
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-527674-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/k9lcfvbmqqkvlvy3w2v4mh5cq41qp5sw-isolate-2.5
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- isolate

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- isolate

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
