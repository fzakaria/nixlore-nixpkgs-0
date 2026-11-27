From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode-extensions.gitlab.gitlab-workflow: 7.3.5 -> 7.10.5
Date: Fri, 27 Nov 2026 04:21:59 +0000
Message-ID: <593814.c7209739297@nixpkgs.nixlore.dev>
In-Reply-To: <593814@nixpkgs.nixlore.dev>
References: <593814@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593814#issuecomment-7209739297
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 593814`
Commit: [`e09c68df9e06b879227f2d50e56d5cd377cfa91f`](https://github.com/NixOS/nixpkgs/commit/e09c68df9e06b879227f2d50e56d5cd377cfa91f) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/e09c68df9e06b879227f2d50e56d5cd377cfa91f..pull/593814/head))
Merge: [`eb354ae7bfb947a356a3c9f252b6cf0a74275001`](https://github.com/NixOS/nixpkgs/commit/eb354ae7bfb947a356a3c9f252b6cf0a74275001)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/45938713228/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/8cr7f6fc8r3lkk0rsy1nc9vk5g0k8bzx-vscode-extension-gitlab-gitlab-workflow-7.7.1
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/w6ydikmw0rsng35qn3plb6d0k9g8s4c1-vscode-extension-gitlab-gitlab-workflow-7.7.1
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/xr6ndm46xczyndsz4dankcpjqmrvlqgm-vscode-extension-gitlab-gitlab-workflow-7.7.1
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- vscode-extensions.gitlab.gitlab-workflow

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- vscode-extensions.gitlab.gitlab-workflow

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- vscode-extensions.gitlab.gitlab-workflow
