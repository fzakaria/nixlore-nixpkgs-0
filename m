From: "jchv" <jchv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ruffle: 0.2.0-nightly-2026-03-20 -> 0.2.0-nightly-2026-03-29
Date: Tue, 31 Mar 2026 00:21:53 +0000
Message-ID: <504651.c4158973675@nixpkgs.nixlore.dev>
In-Reply-To: <504651@nixpkgs.nixlore.dev>
References: <504651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504651#issuecomment-4158973675
X-GitHub-Login: jchv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 504651`
Commit: [`d7028fff144fe34325bdb2b573da2270c0a93174`](https://github.com/NixOS/nixpkgs/commit/d7028fff144fe34325bdb2b573da2270c0a93174) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/d7028fff144fe34325bdb2b573da2270c0a93174..pull/504651/head))
Merge: [`3262baa2dc190e5666d82183bea45343ab7f93c9`](https://github.com/NixOS/nixpkgs/commit/3262baa2dc190e5666d82183bea45343ab7f93c9)

Logs: https://github.com/jchw-forks/nixpkgs-review-gha/actions/runs/23773533568

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-504651-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-jchw.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs-review-gha-jchw.cachix.org-1:byUGMejZX29xJwAi/bE1KTC0CQs6QVGAMb4g/kFGsYk=
  ' \
  /nix/store/vjgvx6v15hrgyx5q5vd6c5kmllkpkq5f-ruffle-0.2.0-nightly-2026-03-29
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-504651-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-jchw.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs-review-gha-jchw.cachix.org-1:byUGMejZX29xJwAi/bE1KTC0CQs6QVGAMb4g/kFGsYk=
  ' \
  /nix/store/cbxymphpw8zf0hbhhj16yslkhs7v5gcn-ruffle-0.2.0-nightly-2026-03-29
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-504651-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-jchw.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs-review-gha-jchw.cachix.org-1:byUGMejZX29xJwAi/bE1KTC0CQs6QVGAMb4g/kFGsYk=
  ' \
  /nix/store/20245vzf3hi1rkvg9ys0qsc9x4qf9a0y-ruffle-0.2.0-nightly-2026-03-29
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-504651-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-jchw.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs-review-gha-jchw.cachix.org-1:byUGMejZX29xJwAi/bE1KTC0CQs6QVGAMb4g/kFGsYk=
  ' \
  /nix/store/asfgy1iv3imdxwmqxg3qy1z1d708szkw-ruffle-0.2.0-nightly-2026-03-29
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- ruffle

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- ruffle

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- ruffle

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- ruffle
