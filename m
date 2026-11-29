From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode-extensions.saoudrizwan.claude-dev: 4.1.26 -> 4.1.28
Date: Sun, 29 Nov 2026 10:02:32 +0000
Message-ID: <594928.c7254167080@nixpkgs.nixlore.dev>
In-Reply-To: <594928@nixpkgs.nixlore.dev>
References: <594928@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594928#issuecomment-7254167080
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 594928`
Commit: [`67e79ccfb052d490de2d563cfe7d884d939b44bd`](https://github.com/NixOS/nixpkgs/commit/67e79ccfb052d490de2d563cfe7d884d939b44bd) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/67e79ccfb052d490de2d563cfe7d884d939b44bd..pull/594928/head))
Merge: [`6486acf6bd0c20112ba8e42f3efb32b570e6c88e`](https://github.com/NixOS/nixpkgs/commit/6486acf6bd0c20112ba8e42f3efb32b570e6c88e)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/46249536609/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/szlsrchxjafwmhaqx1bx6vdy0wrkiyd2-vscode-extension-saoudrizwan-claude-dev-4.1.28
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/31jrgic7is5v51ar0s5kyifc5ia757qv-vscode-extension-saoudrizwan-claude-dev-4.1.28
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/6lb6kvbn3qq2agw8n9wfzzbzpmky4nlb-vscode-extension-saoudrizwan-claude-dev-4.1.28
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- vscode-extensions.saoudrizwan.claude-dev

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- vscode-extensions.saoudrizwan.claude-dev

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- vscode-extensions.saoudrizwan.claude-dev
