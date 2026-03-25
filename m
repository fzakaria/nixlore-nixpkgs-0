From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] readest: add glib-networking
Date: Wed, 25 Mar 2026 06:26:50 +0000
Message-ID: <502940.c4124119011@nixpkgs.nixlore.dev>
In-Reply-To: <502940@nixpkgs.nixlore.dev>
References: <502940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502940#issuecomment-4124119011
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 502940`
Commit: [`ec5fa03f61ca59de55543ea8a33db7b9e4d73e60`](https://github.com/NixOS/nixpkgs/commit/ec5fa03f61ca59de55543ea8a33db7b9e4d73e60) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/ec5fa03f61ca59de55543ea8a33db7b9e4d73e60..pull/502940/head))
Merge: [`3228213872f5e038460f5246f1fc288925fda27c`](https://github.com/NixOS/nixpkgs/commit/3228213872f5e038460f5246f1fc288925fda27c)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/23527420511

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-502940-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/kxihbydhxql08wdpfjpmfappr6x78f6d-readest-0.9.100
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-502940-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/a8xpvfblr6h64v4n1mj1hmsgg38353mk-readest-0.9.100
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- readest

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- readest

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
