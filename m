From: "tbutterbot" <tbutterbot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] seaweedfs: 4.19 -> 4.24
Date: Mon, 18 May 2026 17:23:35 +0000
Message-ID: <520007.c4480138612@nixpkgs.nixlore.dev>
In-Reply-To: <520007@nixpkgs.nixlore.dev>
References: <520007@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520007#issuecomment-4480138612
X-GitHub-Login: tbutterbot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 520007`
Commit: [`484dbb043aae00b076f1ce45c756ad4b8d9d9507`](https://github.com/NixOS/nixpkgs/commit/484dbb043aae00b076f1ce45c756ad4b8d9d9507) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/484dbb043aae00b076f1ce45c756ad4b8d9d9507..pull/520007/head))
Merge: [`90149fa3811a63a803620260ad7276b03213b509`](https://github.com/NixOS/nixpkgs/commit/90149fa3811a63a803620260ad7276b03213b509)

Logs: https://github.com/tbutter/nixpkgs-review-gha/actions/runs/26047208714

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-520007-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/55445xs5cwc4aq4mli33az59bxp2krk2-seaweedfs-4.24
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-520007-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/rqagz5sf3ri2hq84k6i6pn5hlaplj8kh-seaweedfs-4.24
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- seaweedfs

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- seaweedfs

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
