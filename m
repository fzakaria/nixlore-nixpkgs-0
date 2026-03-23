From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vimdoc-language-server: init at 0.1.2
Date: Mon, 23 Mar 2026 20:25:12 +0000
Message-ID: <502264.c4113482414@nixpkgs.nixlore.dev>
In-Reply-To: <502264@nixpkgs.nixlore.dev>
References: <502264@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502264#issuecomment-4113482414
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 502264`
Commit: [`4eab03dc9bef19d8986fe807426797a470eeb958`](https://github.com/NixOS/nixpkgs/commit/4eab03dc9bef19d8986fe807426797a470eeb958) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/4eab03dc9bef19d8986fe807426797a470eeb958..pull/502264/head))
Merge: [`607e7a0045a0fc2b2e2a4f91ed4af82e34e4fc75`](https://github.com/NixOS/nixpkgs/commit/607e7a0045a0fc2b2e2a4f91ed4af82e34e4fc75)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/23458097492

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-502264-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/wq03kqy8giwmxqag98i7r0vgbmv2vkmk-vimdoc-language-server-0.1.1
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-502264-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/949rq7kx3xawg0ly497zy3lzsa47gxqf-vimdoc-language-server-0.1.1
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-502264-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/v8apjrhy4ykl2lw29sz2k53ap8089mm2-vimdoc-language-server-0.1.1
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-502264-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/hif3as8hmfxmd4zcgaa2mybaihmfp53j-vimdoc-language-server-0.1.1
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- vimdoc-language-server

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- vimdoc-language-server

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- vimdoc-language-server

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- vimdoc-language-server
