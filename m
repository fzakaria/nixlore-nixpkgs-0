From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode-extensions.shd101wyy.markdown-preview-enhanced: 0.8.40 -> 0.8.41
Date: Sun, 29 Nov 2026 23:58:05 +0000
Message-ID: <595210.c7264861709@nixpkgs.nixlore.dev>
In-Reply-To: <595210@nixpkgs.nixlore.dev>
References: <595210@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595210#issuecomment-7264861709
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 595210`
Commit: [`928b2857f5171d472c8f63e7ff2b15eefa0cbf4e`](https://github.com/NixOS/nixpkgs/commit/928b2857f5171d472c8f63e7ff2b15eefa0cbf4e) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/928b2857f5171d472c8f63e7ff2b15eefa0cbf4e..pull/595210/head))
Merge: [`a4ec2dba1ee5ded20332505fd0f5c758bed570dd`](https://github.com/NixOS/nixpkgs/commit/a4ec2dba1ee5ded20332505fd0f5c758bed570dd)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/46325657333/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/8h8va5x9qk89aal631xkgiyf90d4vs8l-vscode-extension-shd101wyy-markdown-preview-enhanced-0.8.41
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/fqa552p2nvfakvq45ac89m0a3j71iqff-vscode-extension-shd101wyy-markdown-preview-enhanced-0.8.41
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/jcr3dxji1ngclf8wg4hm23zlq3g94j64-vscode-extension-shd101wyy-markdown-preview-enhanced-0.8.41
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- vscode-extensions.shd101wyy.markdown-preview-enhanced

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- vscode-extensions.shd101wyy.markdown-preview-enhanced

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- vscode-extensions.shd101wyy.markdown-preview-enhanced
