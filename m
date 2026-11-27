From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] antigravity-hub: 2.32.1 -> 2.36.0
Date: Fri, 27 Nov 2026 22:26:17 +0000
Message-ID: <594317.c7229327027@nixpkgs.nixlore.dev>
In-Reply-To: <594317@nixpkgs.nixlore.dev>
References: <594317@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594317#issuecomment-7229327027
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 594317`
Commit: [`4fa9f80d5554be8ab050986297a201232f21ee3a`](https://github.com/NixOS/nixpkgs/commit/4fa9f80d5554be8ab050986297a201232f21ee3a) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/4fa9f80d5554be8ab050986297a201232f21ee3a..pull/594317/head))
Merge: [`63569cc7be641b5711bb0e4668d44a17533989c0`](https://github.com/NixOS/nixpkgs/commit/63569cc7be641b5711bb0e4668d44a17533989c0)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/46076019602/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/z7is5glnkv0mpvj5sh9jyc4ih3vlhdfb-antigravity-hub-2.36.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/ikc7xqfyvih6yprrzx0gp6p1kz37l3b6-antigravity-hub-2.36.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/9a86yn5ind07x446gkrscsy9ccn9y226-antigravity-hub-2.36.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- antigravity-hub

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- antigravity-hub

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- antigravity-hub
