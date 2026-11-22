From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode-extensions.batisteo.vscode-django: 1.15.0 -> 1.19.0
Date: Sun, 22 Nov 2026 09:43:25 +0000
Message-ID: <591504.c7077328892@nixpkgs.nixlore.dev>
In-Reply-To: <591504@nixpkgs.nixlore.dev>
References: <591504@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591504#issuecomment-7077328892
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 591504`
Commit: [`a5f1e19336d5dab13794a806475a399f7c8a0a4f`](https://github.com/NixOS/nixpkgs/commit/a5f1e19336d5dab13794a806475a399f7c8a0a4f) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/a5f1e19336d5dab13794a806475a399f7c8a0a4f..pull/591504/head))
Merge: [`17885b350d24effd1872800aa0a798b7ed95ae9f`](https://github.com/NixOS/nixpkgs/commit/17885b350d24effd1872800aa0a798b7ed95ae9f)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/45007741355/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/vr4n66ii9458g77x2f73p6x912nwfrcn-vscode-extension-batisteo-vscode-django-1.19.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/0c9sgcni82cqrk9330zvhi3yy6yviry6-vscode-extension-batisteo-vscode-django-1.19.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/105xdzwq33cc9vnhnf541436rp9g901h-vscode-extension-batisteo-vscode-django-1.19.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- vscode-extensions.batisteo.vscode-django

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- vscode-extensions.batisteo.vscode-django

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- vscode-extensions.batisteo.vscode-django
