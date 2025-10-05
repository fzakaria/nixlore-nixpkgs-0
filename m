From: "pineapplehunter" <pineapplehunter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] super-productivity: 15.0.0 -> 15.0.3
Date: Sun, 05 Oct 2025 07:41:29 +0000
Message-ID: <448684.c3368833697@nixpkgs.nixlore.dev>
In-Reply-To: <448684@nixpkgs.nixlore.dev>
References: <448684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448684#issuecomment-3368833697
X-GitHub-Login: pineapplehunter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 448684`
Commit: [`d6c53aedacfddeada5a1f348ad7ce6b257757878`](https://github.com/NixOS/nixpkgs/commit/d6c53aedacfddeada5a1f348ad7ce6b257757878) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/d6c53aedacfddeada5a1f348ad7ce6b257757878..pull/448684/head))
Merge: [`2a6f764cc921caf0b9ca720e5c8aa3a381b3ba7f`](https://github.com/NixOS/nixpkgs/commit/2a6f764cc921caf0b9ca720e5c8aa3a381b3ba7f)

Logs: https://github.com/pineapplehunter/nixpkgs-review-gha/actions/runs/18255471880

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-448684-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.s.ihavenojob.work/shogo' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  shogo:j1RjLY92tqW6OqeoLukgFEsxO8Vnd9N8ZpmQhy/rXcQ=
  ' \
  /nix/store/i549p2cpyawdlm0ca67y1iw46ask0bm5-super-productivity-15.0.3
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-448684-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.s.ihavenojob.work/shogo' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  shogo:j1RjLY92tqW6OqeoLukgFEsxO8Vnd9N8ZpmQhy/rXcQ=
  ' \
  /nix/store/gmb9j0v41f3hc82nfxh1pwrizqks9wws-super-productivity-15.0.3
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-448684-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.s.ihavenojob.work/shogo' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  shogo:j1RjLY92tqW6OqeoLukgFEsxO8Vnd9N8ZpmQhy/rXcQ=
  ' \
  /nix/store/hjzyxbjwavfwl4bxlqf9ildw19cq3bqf-super-productivity-15.0.3
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-448684-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.s.ihavenojob.work/shogo' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  shogo:j1RjLY92tqW6OqeoLukgFEsxO8Vnd9N8ZpmQhy/rXcQ=
  ' \
  /nix/store/8mzd20s8cad62r04qbqn9i2qsfndh3rj-super-productivity-15.0.3
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- super-productivity

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- super-productivity

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- super-productivity

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- super-productivity
