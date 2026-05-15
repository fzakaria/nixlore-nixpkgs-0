From: "tbutterbot" <tbutterbot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dcrd: 1.8.1 -> 2.1.5
Date: Fri, 15 May 2026 18:10:19 +0000
Message-ID: <520574.c4462127340@nixpkgs.nixlore.dev>
In-Reply-To: <520574@nixpkgs.nixlore.dev>
References: <520574@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520574#issuecomment-4462127340
X-GitHub-Login: tbutterbot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 520574`
Commit: [`511070488891ef689212aef4b4c62ffcd808e2e0`](https://github.com/NixOS/nixpkgs/commit/511070488891ef689212aef4b4c62ffcd808e2e0) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/511070488891ef689212aef4b4c62ffcd808e2e0..pull/520574/head))
Merge: [`a1e9b4442513de0aafe57f413b6474e2f700d4f4`](https://github.com/NixOS/nixpkgs/commit/a1e9b4442513de0aafe57f413b6474e2f700d4f4)

Logs: https://github.com/tbutter/nixpkgs-review-gha/actions/runs/25933404923

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-520574-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/1628hxrmlm5l65lzr93jvpy6pc7nyra3-dcrd-2.1.5
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-520574-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/h88yf6rxv597lfjyra053g0h8vwsfc96-dcrd-2.1.5
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-520574-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/ga4h42dc23z728jlvf36x5c5mjm7iq4p-dcrd-2.1.5
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-520574-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/dqq5dmsblp88gcaznrd15f2qs60p1blb-dcrd-2.1.5
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- dcrd

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- dcrd

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- dcrd

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- dcrd
