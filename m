From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode-extensions.ms-dotnettools.vscode-dotnet-runtime: 3.1.0 -> 3.2.0
Date: Wed, 21 Oct 2026 12:14:35 +0000
Message-ID: <569424.c6315641898@nixpkgs.nixlore.dev>
In-Reply-To: <569424@nixpkgs.nixlore.dev>
References: <569424@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569424#issuecomment-6315641898
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`93f858e`](https://github.com/Defelo/nixpkgs-review-gha/commit/93f858e2278ab923d9f715ea7bca9cd2f5ec0cac))

Command: `nixpkgs-review pr 569424`
Commit: [`767aa465844cfc8bc9010786d539ea5ec3c9f785`](https://github.com/NixOS/nixpkgs/commit/767aa465844cfc8bc9010786d539ea5ec3c9f785) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/767aa465844cfc8bc9010786d539ea5ec3c9f785..pull/569424/head))
Merge: [`8765293a7b2b62b8b8bb6bf125aa054b673f7614`](https://github.com/NixOS/nixpkgs/commit/8765293a7b2b62b8b8bb6bf125aa054b673f7614)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39597526520/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/ih76lziw6v66c0rmbnpgqsv3h2f9ivr3-vscode-extension-ms-dotnettools-vscode-dotnet-runtime-3.2.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/1qpbsg273r9246x62a6zkm23j30jp4d3-vscode-extension-ms-dotnettools-vscode-dotnet-runtime-3.2.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/6ic2qcq0w47lizr2f6z0b5272hfbsvli-vscode-extension-ms-dotnettools-vscode-dotnet-runtime-3.2.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- vscode-extensions.ms-dotnettools.vscode-dotnet-runtime

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- vscode-extensions.ms-dotnettools.vscode-dotnet-runtime

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- vscode-extensions.ms-dotnettools.vscode-dotnet-runtime
