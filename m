From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode-extensions.ms-python.pylint: 2026.6.0 -> 2026.8.0
Date: Sun, 22 Nov 2026 21:07:35 +0000
Message-ID: <591634.c7085806202@nixpkgs.nixlore.dev>
In-Reply-To: <591634@nixpkgs.nixlore.dev>
References: <591634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591634#issuecomment-7085806202
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 591634`
Commit: [`3c67d80d216b73be900fadf9b2e6a0351dc59c43`](https://github.com/NixOS/nixpkgs/commit/3c67d80d216b73be900fadf9b2e6a0351dc59c43) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/3c67d80d216b73be900fadf9b2e6a0351dc59c43..pull/591634/head))
Merge: [`ed41d9e3df8d2a6b59aa5e65e36eb7b942c237e4`](https://github.com/NixOS/nixpkgs/commit/ed41d9e3df8d2a6b59aa5e65e36eb7b942c237e4)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/45070040072/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/i5k40f7q7k82apkasc35jk23hdgi7maa-vscode-extension-ms-python-pylint-2026.8.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/d6wag0p9ivfjxdpmf54vkvvh313jr46q-vscode-extension-ms-python-pylint-2026.8.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/ci07k8r0kvmxzh7r0hlkcy6va4xs8132-vscode-extension-ms-python-pylint-2026.8.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- vscode-extensions.ms-python.pylint

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- vscode-extensions.ms-python.pylint

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- vscode-extensions.ms-python.pylint
