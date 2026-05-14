From: "tbutterbot" <tbutterbot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildkite-cli: 3.40.0 -> 3.42.0
Date: Thu, 14 May 2026 18:57:03 +0000
Message-ID: <520170.c4453799335@nixpkgs.nixlore.dev>
In-Reply-To: <520170@nixpkgs.nixlore.dev>
References: <520170@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520170#issuecomment-4453799335
X-GitHub-Login: tbutterbot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 520170`
Commit: [`dee023930934283c31bdfb59a294934db96c1f19`](https://github.com/NixOS/nixpkgs/commit/dee023930934283c31bdfb59a294934db96c1f19) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/dee023930934283c31bdfb59a294934db96c1f19..pull/520170/head))
Merge: [`a53dfb1a5cf09e05569a18d512e098e1c3b0bd8c`](https://github.com/NixOS/nixpkgs/commit/a53dfb1a5cf09e05569a18d512e098e1c3b0bd8c)

Logs: https://github.com/tbutter/nixpkgs-review-gha/actions/runs/25878790059

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-520170-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/j9aqdp9gv1038klr3kfaswir0c707k00-buildkite-cli-3.42.0
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-520170-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/9nf99n4fpkjyh2iypvcdy3hj36k19g3x-buildkite-cli-3.42.0
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-520170-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/brgmkgmb1xq1wz6gg0qa5kx7185i4579-buildkite-cli-3.42.0
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-520170-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/n278j6r8yj2ca67kzxnfm8mv3i43x5h2-buildkite-cli-3.42.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- buildkite-cli

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- buildkite-cli

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- buildkite-cli

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- buildkite-cli
