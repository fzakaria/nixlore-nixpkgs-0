From: "pineapplehunter" <pineapplehunter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitify: 6.8.0 -> 6.9.1
Date: Sun, 05 Oct 2025 07:41:53 +0000
Message-ID: <448615.c3368833894@nixpkgs.nixlore.dev>
In-Reply-To: <448615@nixpkgs.nixlore.dev>
References: <448615@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448615#issuecomment-3368833894
X-GitHub-Login: pineapplehunter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 448615`
Commit: [`1e60af0ecc8a8a440be13703d5ad1ff04fdf6410`](https://github.com/NixOS/nixpkgs/commit/1e60af0ecc8a8a440be13703d5ad1ff04fdf6410) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/1e60af0ecc8a8a440be13703d5ad1ff04fdf6410..pull/448615/head))
Merge: [`5cc2161bedbff4b9484d31711ce9ffa921c22714`](https://github.com/NixOS/nixpkgs/commit/5cc2161bedbff4b9484d31711ce9ffa921c22714)

Logs: https://github.com/pineapplehunter/nixpkgs-review-gha/actions/runs/18255487994

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-448615-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.s.ihavenojob.work/shogo' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  shogo:j1RjLY92tqW6OqeoLukgFEsxO8Vnd9N8ZpmQhy/rXcQ=
  ' \
  /nix/store/sn37fsjr8r9xqi4ng6h4pbj005gg3085-gitify-6.9.1
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-448615-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.s.ihavenojob.work/shogo' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  shogo:j1RjLY92tqW6OqeoLukgFEsxO8Vnd9N8ZpmQhy/rXcQ=
  ' \
  /nix/store/0mdgrji7r1w90kfdnqqlj1cihl8wkx36-gitify-6.9.1
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-448615-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.s.ihavenojob.work/shogo' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  shogo:j1RjLY92tqW6OqeoLukgFEsxO8Vnd9N8ZpmQhy/rXcQ=
  ' \
  /nix/store/5j9h3z5lxa4hxzmb08lcxi1x782hwgs4-gitify-6.9.1
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-448615-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.s.ihavenojob.work/shogo' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  shogo:j1RjLY92tqW6OqeoLukgFEsxO8Vnd9N8ZpmQhy/rXcQ=
  ' \
  /nix/store/djwjbbag2nirvbsa4dzpkn86vf9ckk88-gitify-6.9.1
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- gitify

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- gitify

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- gitify

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- gitify
