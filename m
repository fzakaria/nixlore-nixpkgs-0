From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode-extensions.james-yu.latex-workshop: 10.20.0 -> 10.20.1
Date: Mon, 30 Nov 2026 06:14:47 +0000
Message-ID: <595289.c7270450889@nixpkgs.nixlore.dev>
In-Reply-To: <595289@nixpkgs.nixlore.dev>
References: <595289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595289#issuecomment-7270450889
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 595289`
Commit: [`a0dafa1768bd9c85138579f90ede17590daee1a2`](https://github.com/NixOS/nixpkgs/commit/a0dafa1768bd9c85138579f90ede17590daee1a2) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/a0dafa1768bd9c85138579f90ede17590daee1a2..pull/595289/head))
Merge: [`1fc256d2736d7a9a34bf4b305b6ada99db850764`](https://github.com/NixOS/nixpkgs/commit/1fc256d2736d7a9a34bf4b305b6ada99db850764)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/46360551738/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/fgfjjw56y0lpwlamrmjay60kj28rfh43-vscode-extension-James-Yu-latex-workshop-10.20.1
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/01k7bs8gd6gx96i5imsf2ni5azz71ibs-vscode-extension-James-Yu-latex-workshop-10.20.1
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/0zd8kmkgppfx9sa81lgji17h2ls7fna5-vscode-extension-James-Yu-latex-workshop-10.20.1
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- vscode-extensions.james-yu.latex-workshop

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- vscode-extensions.james-yu.latex-workshop

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- vscode-extensions.james-yu.latex-workshop
