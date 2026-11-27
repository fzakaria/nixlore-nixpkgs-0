From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode-extensions.ms-python.mypy-type-checker: 2026.6.0 -> 2026.8.0
Date: Fri, 27 Nov 2026 04:48:18 +0000
Message-ID: <593756.c7210108027@nixpkgs.nixlore.dev>
In-Reply-To: <593756@nixpkgs.nixlore.dev>
References: <593756@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593756#issuecomment-7210108027
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 593756`
Commit: [`6494c3130764ca24bac646b961be0465ce015b90`](https://github.com/NixOS/nixpkgs/commit/6494c3130764ca24bac646b961be0465ce015b90) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/6494c3130764ca24bac646b961be0465ce015b90..pull/593756/head))
Merge: [`65c8e936453174aa1a34b42262ae963c77baaec4`](https://github.com/NixOS/nixpkgs/commit/65c8e936453174aa1a34b42262ae963c77baaec4)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/45940698583/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/l433yh85l6snpmyfzwhhm6imy0177707-vscode-extension-ms-python-mypy-type-checker-2026.8.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/4kd6l75h9mfz3vvs8dy7vaiicgz8jddq-vscode-extension-ms-python-mypy-type-checker-2026.8.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/5lbqjyfkaqfscvvgadclqwjkc6n5nvyr-vscode-extension-ms-python-mypy-type-checker-2026.8.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- vscode-extensions.ms-python.mypy-type-checker

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- vscode-extensions.ms-python.mypy-type-checker

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- vscode-extensions.ms-python.mypy-type-checker
