From: "Misaka13514" <Misaka13514@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] freerouting: 2.1.0 -> 2.2.1
Date: Thu, 30 Apr 2026 06:39:55 +0000
Message-ID: <514956.c4350226082@nixpkgs.nixlore.dev>
In-Reply-To: <514956@nixpkgs.nixlore.dev>
References: <514956@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514956#issuecomment-4350226082
X-GitHub-Login: Misaka13514
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 514956`
Commit: [`a082ced3f15015908e1b117079c316e5df0508a1`](https://github.com/NixOS/nixpkgs/commit/a082ced3f15015908e1b117079c316e5df0508a1) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/a082ced3f15015908e1b117079c316e5df0508a1..pull/514956/head))
Merge: [`78d6a7d0c4f0eee46723d9d9bc355eab84df6e7c`](https://github.com/NixOS/nixpkgs/commit/78d6a7d0c4f0eee46723d9d9bc355eab84df6e7c)

Logs: https://github.com/Misaka13514/nixpkgs-review-gha/actions/runs/25150936216

Download packages from cache:

- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-514956-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://qwq.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  qwq.cachix.org-1:6oLjcmKAkh2QcM2eB4CU7daxcv4N7W28p0mAjZaqZOQ=
  ' \
  /nix/store/yvpzmixjk4z27yp37gkgcbwc60n208r6-freerouting-2.2.1
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-514956-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://qwq.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  qwq.cachix.org-1:6oLjcmKAkh2QcM2eB4CU7daxcv4N7W28p0mAjZaqZOQ=
  ' \
  /nix/store/4pd6janqahc1h6y7ws6inw5mkw2amv0i-freerouting-2.2.1
```
---
### `x86_64-darwin` (sandbox = false)

  :white_check_mark: 1 package built:

- freerouting

---
### `aarch64-darwin` (sandbox = false)

  :white_check_mark: 1 package built:

- freerouting
