From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode-extensions.julialang.language-julia: 1.249.2 -> 1.250.2
Date: Sat, 24 Oct 2026 22:58:33 +0000
Message-ID: <578362.c6390609372@nixpkgs.nixlore.dev>
In-Reply-To: <578362@nixpkgs.nixlore.dev>
References: <578362@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578362#issuecomment-6390609372
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 578362`
Commit: [`47d842ce04e1bddd84fa64662e259798bc567e00`](https://github.com/NixOS/nixpkgs/commit/47d842ce04e1bddd84fa64662e259798bc567e00) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/47d842ce04e1bddd84fa64662e259798bc567e00..pull/578362/head))
Merge: [`fbc3389cecee422b5e94404f2df4748019fca4cf`](https://github.com/NixOS/nixpkgs/commit/fbc3389cecee422b5e94404f2df4748019fca4cf)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/40140586173/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/idy3bnbv8w2ykvnc4dbr5yg7fdyc1yzq-vscode-extension-julialang-language-julia-1.250.2
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/i61nz79xqk9afnvhwi1hf55acncydl2j-vscode-extension-julialang-language-julia-1.250.2
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/hdvhhzmf7cdqnvk2ywj598djr8pms5a4-vscode-extension-julialang-language-julia-1.250.2
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- vscode-extensions.julialang.language-julia

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- vscode-extensions.julialang.language-julia

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- vscode-extensions.julialang.language-julia
