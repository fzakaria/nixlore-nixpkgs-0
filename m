From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] source2viewer-cli: 21.1 -> 21.2
Date: Mon, 30 Nov 2026 19:46:19 +0000
Message-ID: <595659.c7289914476@nixpkgs.nixlore.dev>
In-Reply-To: <595659@nixpkgs.nixlore.dev>
References: <595659@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595659#issuecomment-7289914476
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 595659`
Commit: [`7dfefea937d4ee91d1acee131ba2aecf661ca7cd`](https://github.com/NixOS/nixpkgs/commit/7dfefea937d4ee91d1acee131ba2aecf661ca7cd) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/7dfefea937d4ee91d1acee131ba2aecf661ca7cd..pull/595659/head))
Merge: [`ed6beeca0dcc073a7f7971c43e7e1ecd985f67e6`](https://github.com/NixOS/nixpkgs/commit/ed6beeca0dcc073a7f7971c43e7e1ecd985f67e6)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/46498166662/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/a45c0v9ydbr0a051rgalgnq7bdlaw0dk-source2viewer-cli-21.2
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/hyszw70f6lz98k1c7s7dy6g15djfdfkd-source2viewer-cli-21.2
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- source2viewer-cli

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- source2viewer-cli
