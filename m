From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode-extensions.ionide.ionide-fsharp: 7.31.1 -> 8.1.0
Date: Sat, 07 Nov 2026 10:42:54 +0000
Message-ID: <578372.c6705762859@nixpkgs.nixlore.dev>
In-Reply-To: <578372@nixpkgs.nixlore.dev>
References: <578372@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578372#issuecomment-6705762859
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`fc5210b`](https://github.com/Defelo/nixpkgs-review-gha/commit/fc5210b67d9381cd3b3dd1e3adb34d9e758fd7e2))

Command: `nixpkgs-review pr 578372`
Commit: [`1474e19fa40a31ef108a62595075cb986ce7ba72`](https://github.com/NixOS/nixpkgs/commit/1474e19fa40a31ef108a62595075cb986ce7ba72) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/1474e19fa40a31ef108a62595075cb986ce7ba72..pull/578372/head))
Merge: [`0edc7f0f780256eb19c4b7d4025c464b60ab746c`](https://github.com/NixOS/nixpkgs/commit/0edc7f0f780256eb19c4b7d4025c464b60ab746c)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/42364846314/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/n6gnc8ify5z0k21qwz9fn0dqng0c38h0-vscode-extension-Ionide-Ionide-fsharp-8.1.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/l9pqm9k718vcapdsp2ipb363wqpg6j9v-vscode-extension-Ionide-Ionide-fsharp-8.1.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/h0kpcc9k5w957lwjpj8wyfq65brgn32c-vscode-extension-Ionide-Ionide-fsharp-8.1.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- vscode-extensions.ionide.ionide-fsharp

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- vscode-extensions.ionide.ionide-fsharp

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- vscode-extensions.ionide.ionide-fsharp
