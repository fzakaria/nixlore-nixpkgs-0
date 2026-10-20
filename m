From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode-extensions.ufo5260987423.magic-scheme: 0.0.16 -> 0.0.17
Date: Tue, 20 Oct 2026 14:22:20 +0000
Message-ID: <573145.c6293101483@nixpkgs.nixlore.dev>
In-Reply-To: <573145@nixpkgs.nixlore.dev>
References: <573145@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573145#issuecomment-6293101483
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`549b733`](https://github.com/Defelo/nixpkgs-review-gha/commit/549b73320b214df7a1899e17a73e651bd3f003ef))

Command: `nixpkgs-review pr 573145`
Commit: [`29cb427077e269de1163df5f606343dd957a3872`](https://github.com/NixOS/nixpkgs/commit/29cb427077e269de1163df5f606343dd957a3872) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/29cb427077e269de1163df5f606343dd957a3872..pull/573145/head))
Merge: [`2a52bf6b0a215b3f35643b2716668b3ba169de89`](https://github.com/NixOS/nixpkgs/commit/2a52bf6b0a215b3f35643b2716668b3ba169de89)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39437972052/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/kly9xnqninbjpmynf0ldz1kbrppblyk0-vscode-extension-ufo5260987423-magic-scheme-0.0.17
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/66r1dfxdnjna31vi30cjil7xfyhhmnvm-vscode-extension-ufo5260987423-magic-scheme-0.0.17
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- vscode-extensions.ufo5260987423.magic-scheme

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- vscode-extensions.ufo5260987423.magic-scheme

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
