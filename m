From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bitchat-tui: init at 0.1.0
Date: Mon, 19 Oct 2026 23:39:09 +0000
Message-ID: <429235.c6279760768@nixpkgs.nixlore.dev>
In-Reply-To: <429235@nixpkgs.nixlore.dev>
References: <429235@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429235#issuecomment-6279760768
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`549b733`](https://github.com/Defelo/nixpkgs-review-gha/commit/549b73320b214df7a1899e17a73e651bd3f003ef))

Command: `nixpkgs-review pr 429235`
Commit: [`cf09556cb329763e4909ff3bd0b30e5101dada0c`](https://github.com/NixOS/nixpkgs/commit/cf09556cb329763e4909ff3bd0b30e5101dada0c) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/cf09556cb329763e4909ff3bd0b30e5101dada0c..pull/429235/head))
Merge: [`717505490e4a544c52d26ca9ef227e845cca1ca9`](https://github.com/NixOS/nixpkgs/commit/717505490e4a544c52d26ca9ef227e845cca1ca9)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39341862504/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/z364rsy67l22371nkh6jcj9479acwxsl-bitchat-tui-0.1.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/7rgabpi40044szpjrrzskpp2b5hvfb10-bitchat-tui-0.1.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/wazbd5r2xqrva1n3lh3a29s71jqrmabw-bitchat-tui-0.1.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- bitchat-tui

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- bitchat-tui

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- bitchat-tui
