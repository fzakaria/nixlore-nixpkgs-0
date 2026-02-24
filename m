From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mpvScripts.mpv-cheatsheet-ng: init at 0.1.0
Date: Tue, 24 Feb 2026 21:15:57 +0000
Message-ID: <490264.c3954771045@nixpkgs.nixlore.dev>
In-Reply-To: <490264@nixpkgs.nixlore.dev>
References: <490264@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490264#issuecomment-3954771045
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 490264`
Commit: [`ed0a5a637c8424fec648c60bf4b6cbbef2df1c20`](https://github.com/NixOS/nixpkgs/commit/ed0a5a637c8424fec648c60bf4b6cbbef2df1c20) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/ed0a5a637c8424fec648c60bf4b6cbbef2df1c20..pull/490264/head))
Merge: [`b7ad27bd7f75f29da3e03e77bb5e8998886ea9d9`](https://github.com/NixOS/nixpkgs/commit/b7ad27bd7f75f29da3e03e77bb5e8998886ea9d9)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/22370204476

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-490264-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/hy2zxg58c892c7g0kjszrzchfvhrhrk1-mpv-cheatsheet-ng-0.1.0
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-490264-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/cz00qj97spik3qgjfmkk47hs6l36pfnf-mpv-cheatsheet-ng-0.1.0
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-490264-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/l2pmlzms5xhgdixg90fmmzrbby1q74yy-mpv-cheatsheet-ng-0.1.0
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-490264-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/6idxism68f4ajvv79z64w90y67bpizs6-mpv-cheatsheet-ng-0.1.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- mpvScripts.mpv-cheatsheet-ng

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- mpvScripts.mpv-cheatsheet-ng

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- mpvScripts.mpv-cheatsheet-ng

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- mpvScripts.mpv-cheatsheet-ng
