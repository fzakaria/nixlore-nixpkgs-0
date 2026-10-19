From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode-extensions.streetsidesoftware.code-spell-checker: 4.9.3 -> 4.10.0
Date: Mon, 19 Oct 2026 11:18:46 +0000
Message-ID: <575718.c6265975672@nixpkgs.nixlore.dev>
In-Reply-To: <575718@nixpkgs.nixlore.dev>
References: <575718@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575718#issuecomment-6265975672
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`44e9141`](https://github.com/Defelo/nixpkgs-review-gha/commit/44e9141401fc5b2a28c73f9478bc574f96e4efc8))

Command: `nixpkgs-review pr 575718`
Commit: [`19a009e94c7e60001c1342956c520753c3591e0a`](https://github.com/NixOS/nixpkgs/commit/19a009e94c7e60001c1342956c520753c3591e0a) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/19a009e94c7e60001c1342956c520753c3591e0a..pull/575718/head))
Merge: [`5b3e6fbd2e140d8e1c33860e7e78f39f96b23aa0`](https://github.com/NixOS/nixpkgs/commit/5b3e6fbd2e140d8e1c33860e7e78f39f96b23aa0)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39242561398/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/mpcsdy6rsl3pzkm8g5lfqwr3qh9006mw-vscode-extension-streetsidesoftware-code-spell-checker-4.10.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/zd6sdjjgwzfzs8zrni0rh1yf547sk6vj-vscode-extension-streetsidesoftware-code-spell-checker-4.10.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/6bc1wbqy70l90cjp9nlivfrzqk6n7bvd-vscode-extension-streetsidesoftware-code-spell-checker-4.10.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- vscode-extensions.streetsidesoftware.code-spell-checker

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- vscode-extensions.streetsidesoftware.code-spell-checker

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- vscode-extensions.streetsidesoftware.code-spell-checker
