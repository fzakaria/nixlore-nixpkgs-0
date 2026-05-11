From: "Misaka13514" <Misaka13514@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] freerouting: 2.2.2 -> 2.2.3
Date: Mon, 11 May 2026 01:34:49 +0000
Message-ID: <518902.c4416953997@nixpkgs.nixlore.dev>
In-Reply-To: <518902@nixpkgs.nixlore.dev>
References: <518902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518902#issuecomment-4416953997
X-GitHub-Login: Misaka13514
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 518902`
Commit: [`59c787b3416986726d0142a52771d744ca0a7f80`](https://github.com/NixOS/nixpkgs/commit/59c787b3416986726d0142a52771d744ca0a7f80) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/59c787b3416986726d0142a52771d744ca0a7f80..pull/518902/head))
Merge: [`dee154b91dea49efdb017b5aabc521e7d2725b69`](https://github.com/NixOS/nixpkgs/commit/dee154b91dea49efdb017b5aabc521e7d2725b69)

Logs: https://github.com/Misaka13514/nixpkgs-review-gha/actions/runs/25645446672

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-518902-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://qwq.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  qwq.cachix.org-1:6oLjcmKAkh2QcM2eB4CU7daxcv4N7W28p0mAjZaqZOQ=
  ' \
  /nix/store/nxw5l4hxpfj6py8jfi04yahm9d00y012-freerouting-2.2.3
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-518902-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://qwq.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  qwq.cachix.org-1:6oLjcmKAkh2QcM2eB4CU7daxcv4N7W28p0mAjZaqZOQ=
  ' \
  /nix/store/18y69m9gbxpk026rqnm6d8swjkznwh02-freerouting-2.2.3
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-518902-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://qwq.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  qwq.cachix.org-1:6oLjcmKAkh2QcM2eB4CU7daxcv4N7W28p0mAjZaqZOQ=
  ' \
  /nix/store/04cpga65ymgyz9mxl1y0k1m7gs8z5iwb-freerouting-2.2.3
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-518902-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://qwq.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  qwq.cachix.org-1:6oLjcmKAkh2QcM2eB4CU7daxcv4N7W28p0mAjZaqZOQ=
  ' \
  /nix/store/b1606kykh9d9j1sgq8krb8spw3r1ws7v-freerouting-2.2.3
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
