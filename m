From: "tbutterbot" <tbutterbot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] inklecate: 1.1.1 -> 1.2.1
Date: Mon, 18 May 2026 19:19:26 +0000
Message-ID: <521674.c4481141014@nixpkgs.nixlore.dev>
In-Reply-To: <521674@nixpkgs.nixlore.dev>
References: <521674@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521674#issuecomment-4481141014
X-GitHub-Login: tbutterbot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 521674`
Commit: [`095d60d45261633e00f2c0828fbf61dba5ba5abe`](https://github.com/NixOS/nixpkgs/commit/095d60d45261633e00f2c0828fbf61dba5ba5abe) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/095d60d45261633e00f2c0828fbf61dba5ba5abe..pull/521674/head))
Merge: [`5893165c68f08fb306c01e66840fb55362417538`](https://github.com/NixOS/nixpkgs/commit/5893165c68f08fb306c01e66840fb55362417538)

Logs: https://github.com/tbutter/nixpkgs-review-gha/actions/runs/26054797790

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-521674-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/kcgn2cv6693ds49dakxvzc9n7ldgslsl-inklecate-1.2.1
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-521674-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/1dyjn46cmm81mpmbzxjxw0majgcnkayb-inklecate-1.2.1
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- inklecate

---
### `aarch64-linux`
:white_check_mark: *No rebuilds*

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- inklecate

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
