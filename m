From: "Misaka13514" <Misaka13514@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] freerouting: 2.2.3 -> 2.2.4
Date: Thu, 14 May 2026 22:07:22 +0000
Message-ID: <520167.c4455120057@nixpkgs.nixlore.dev>
In-Reply-To: <520167@nixpkgs.nixlore.dev>
References: <520167@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520167#issuecomment-4455120057
X-GitHub-Login: Misaka13514
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 520167`
Commit: [`b14790d418a8832e55ec65b3e14064958c0ced2b`](https://github.com/NixOS/nixpkgs/commit/b14790d418a8832e55ec65b3e14064958c0ced2b) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/b14790d418a8832e55ec65b3e14064958c0ced2b..pull/520167/head))
Merge: [`2fc24f32747cfcf49d09c281ceb96c1fd8d13c30`](https://github.com/NixOS/nixpkgs/commit/2fc24f32747cfcf49d09c281ceb96c1fd8d13c30)

Logs: https://github.com/Misaka13514/nixpkgs-review-gha/actions/runs/25888135739

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-520167-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://qwq.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  qwq.cachix.org-1:6oLjcmKAkh2QcM2eB4CU7daxcv4N7W28p0mAjZaqZOQ=
  ' \
  /nix/store/gng75jrja0l89zib7z4cah5vgl9m4a9b-freerouting-2.2.4
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-520167-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://qwq.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  qwq.cachix.org-1:6oLjcmKAkh2QcM2eB4CU7daxcv4N7W28p0mAjZaqZOQ=
  ' \
  /nix/store/8psyi386ildwbjxwjbjhsm27sb1g1671-freerouting-2.2.4
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-520167-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://qwq.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  qwq.cachix.org-1:6oLjcmKAkh2QcM2eB4CU7daxcv4N7W28p0mAjZaqZOQ=
  ' \
  /nix/store/cpwgvaqgdd2g0knii52bm365xip574ca-freerouting-2.2.4
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-520167-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://qwq.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  qwq.cachix.org-1:6oLjcmKAkh2QcM2eB4CU7daxcv4N7W28p0mAjZaqZOQ=
  ' \
  /nix/store/59amkm4nx78n5vk193znm050y0mnlvzk-freerouting-2.2.4
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- freerouting

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- freerouting

---
### `x86_64-darwin` (sandbox = false)

  :white_check_mark: 1 package built:

- freerouting

---
### `aarch64-darwin` (sandbox = false)

  :white_check_mark: 1 package built:

- freerouting
