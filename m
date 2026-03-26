From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nerdlog: init at 1.10.0
Date: Thu, 26 Mar 2026 05:15:55 +0000
Message-ID: <502829.c4131743191@nixpkgs.nixlore.dev>
In-Reply-To: <502829@nixpkgs.nixlore.dev>
References: <502829@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502829#issuecomment-4131743191
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 502829`
Commit: [`b56677f64b3d2e94e86e970650a987103309f013`](https://github.com/NixOS/nixpkgs/commit/b56677f64b3d2e94e86e970650a987103309f013) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/b56677f64b3d2e94e86e970650a987103309f013..pull/502829/head))
Merge: [`2f297e47bd257ae3ab320e85f8ff6eecb44d055d`](https://github.com/NixOS/nixpkgs/commit/2f297e47bd257ae3ab320e85f8ff6eecb44d055d)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/23578555794

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-502829-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/a12vw8r2w7yk64m8svxzjf5k8jykdmfh-nerdlog-1.10.0
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-502829-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/hgnqi251h1ibv6415j6vc18vpfac9b77-nerdlog-1.10.0
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-502829-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/cxmgy0ylqsi1vc1qshfqgglf9944r4hc-nerdlog-1.10.0
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-502829-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/zn2pxqa9zzzqn6jdzzgl3bhpas9d49px-nerdlog-1.10.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- nerdlog

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- nerdlog

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- nerdlog

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- nerdlog
