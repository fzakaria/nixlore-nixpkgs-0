From: "tbutterbot" <tbutterbot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] apko: 1.2.4 -> 1.2.13
Date: Thu, 21 May 2026 20:20:44 +0000
Message-ID: <522778.c4512447018@nixpkgs.nixlore.dev>
In-Reply-To: <522778@nixpkgs.nixlore.dev>
References: <522778@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522778#issuecomment-4512447018
X-GitHub-Login: tbutterbot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 522778`
Commit: [`c944f4811d375bf524123c7d14c22d30a582b7b7`](https://github.com/NixOS/nixpkgs/commit/c944f4811d375bf524123c7d14c22d30a582b7b7) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/c944f4811d375bf524123c7d14c22d30a582b7b7..pull/522778/head))
Merge: [`22c9215a5c33ea59e1cc782a0da1b3baa7aafdc0`](https://github.com/NixOS/nixpkgs/commit/22c9215a5c33ea59e1cc782a0da1b3baa7aafdc0)

Logs: https://github.com/tbutter/nixpkgs-review-gha/actions/runs/26250339598

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-522778-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/f38rigz0djsfxfghfpn3709s7wm90i05-apko-1.2.13
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-522778-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/ghzgkp1hg2lbmfyf36rc0s1nk9xjglds-apko-1.2.13
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-522778-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/5r0kkjf12nl7lm786p1azqs92gk9gg0p-apko-1.2.13
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-522778-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/cpclq9y7ylj872pwny1nwb8c7pjv8x11-apko-1.2.13
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- apko

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- apko

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- apko

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- apko
