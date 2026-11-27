From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] feishu: 7.66.11 -> 7.72.23
Date: Fri, 27 Nov 2026 14:33:55 +0000
Message-ID: <594038.c7220943742@nixpkgs.nixlore.dev>
In-Reply-To: <594038@nixpkgs.nixlore.dev>
References: <594038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594038#issuecomment-7220943742
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`272fbe1`](https://github.com/Defelo/nixpkgs-review-gha/commit/272fbe1ae308c5076fed59d02e08627e9e6fd39f))

Command: `nixpkgs-review pr 594038`
Commit: [`c00c700aba15705e7d457f183ee8ae02f9573c32`](https://github.com/NixOS/nixpkgs/commit/c00c700aba15705e7d457f183ee8ae02f9573c32) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/c00c700aba15705e7d457f183ee8ae02f9573c32..pull/594038/head))
Merge: [`bffda49c3fa2bcaa626ae3ae629091c00e0f3349`](https://github.com/NixOS/nixpkgs/commit/bffda49c3fa2bcaa626ae3ae629091c00e0f3349)

Triggered by @mtul0729 (52401682)
Logs: https://github.com/mtul0729/nixpkgs-review-gha/actions/runs/46016041313/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://mtul.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    mtul.cachix.org-1:WEuapLtfyNPLkcCbwQh3jLxVwEwQNcDXhru9lbuhDlo=
  ' \
  /nix/store/5w2mr1slhkm9lf8v12vy8a3lfkrk0bdg-feishu-7.72.23
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://mtul.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    mtul.cachix.org-1:WEuapLtfyNPLkcCbwQh3jLxVwEwQNcDXhru9lbuhDlo=
  ' \
  /nix/store/6k0f0gn1dq0wdhp222sqh982w0766bji-feishu-7.72.23
```
---
### `x86_64-linux`
:white_check_mark: 1 package built:

- feishu

---
### `aarch64-linux`
:white_check_mark: 1 package built:

- feishu
