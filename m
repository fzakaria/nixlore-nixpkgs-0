From: "XYenon" <XYenon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] noctalia-shell: 4.7.1 -> 4.7.5
Date: Fri, 03 Apr 2026 14:50:00 +0000
Message-ID: <505468.c4183791092@nixpkgs.nixlore.dev>
In-Reply-To: <505468@nixpkgs.nixlore.dev>
References: <505468@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505468#issuecomment-4183791092
X-GitHub-Login: XYenon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 505468`
Commit: [`81ac017424770e41077ee181425b5936c19036cc`](https://github.com/NixOS/nixpkgs/commit/81ac017424770e41077ee181425b5936c19036cc) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/81ac017424770e41077ee181425b5936c19036cc..pull/505468/head))
Merge: [`cf7ebe92c9047ffbaaac0e37498d89bbdc0d1329`](https://github.com/NixOS/nixpkgs/commit/cf7ebe92c9047ffbaaac0e37498d89bbdc0d1329)

Logs: https://github.com/XYenon/nixpkgs-review-gha/actions/runs/23950297809

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-505468-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://xyenon.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  xyenon.cachix.org-1:gH84PRzrUvoIv9Pl472D95LRzFN7E/kXoExqAm2c6Dk=
  ' \
  /nix/store/7j4a02nkk4ilda585jbjgg9f9i9b4ibb-noctalia-shell-4.7.5
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-505468-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://xyenon.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  xyenon.cachix.org-1:gH84PRzrUvoIv9Pl472D95LRzFN7E/kXoExqAm2c6Dk=
  ' \
  /nix/store/576zs27ckyxh3zjw4s161jrzggksbk2l-noctalia-shell-4.7.5
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- noctalia-shell

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- noctalia-shell
