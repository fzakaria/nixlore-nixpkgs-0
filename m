From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] metalang99: init at 1.13.5, datatype99: init at 1.6.5, slice99: init at 0.7.8, interface99: init at 1.0.2
Date: Wed, 21 Jan 2026 20:27:25 +0000
Message-ID: <482412.c3781017640@nixpkgs.nixlore.dev>
In-Reply-To: <482412@nixpkgs.nixlore.dev>
References: <482412@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482412#issuecomment-3781017640
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 482412`
Commit: [`54e4da5b109f5b003a7dfaf77cf295f8eac395ce`](https://github.com/NixOS/nixpkgs/commit/54e4da5b109f5b003a7dfaf77cf295f8eac395ce) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/54e4da5b109f5b003a7dfaf77cf295f8eac395ce..pull/482412/head))
Merge: [`8da8d7cad3c4340feb5dbe925751634917358833`](https://github.com/NixOS/nixpkgs/commit/8da8d7cad3c4340feb5dbe925751634917358833)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/21224482416

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-482412-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/ynajzxabpkz0kgwgq7120y7a854dacn8-datatype99-1.6.5 \
  /nix/store/2wmx0sa7xn1xy2hjmnszhqxsp5xcg11n-metalang99-1.13.5
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-482412-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/9wd8iflwvwprkgb5w992l46z860rlx28-datatype99-1.6.5 \
  /nix/store/f2nk92w6dsabdsa0bnhpabhd1hp7rb6s-metalang99-1.13.5
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- datatype99
- metalang99

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- datatype99
- metalang99
