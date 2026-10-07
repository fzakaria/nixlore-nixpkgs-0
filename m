From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] previewqt: 5.0 -> 6.0
Date: Wed, 07 Oct 2026 08:36:22 +0000
Message-ID: <570321.c6034195068@nixpkgs.nixlore.dev>
In-Reply-To: <570321@nixpkgs.nixlore.dev>
References: <570321@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570321#issuecomment-6034195068
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`a0a3a8d`](https://github.com/Defelo/nixpkgs-review-gha/commit/a0a3a8d4d39bb1d3194f269c61a9b7e3ef2e8bb9))

Command: `nixpkgs-review pr 570321`
Commit: [`8f89cbf5e607a5831cc1a3c75c42119dbf406c6a`](https://github.com/NixOS/nixpkgs/commit/8f89cbf5e607a5831cc1a3c75c42119dbf406c6a) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/8f89cbf5e607a5831cc1a3c75c42119dbf406c6a..pull/570321/head))
Merge: [`90c3bf378fb74932a7d4aa09716e1ae5d866b340`](https://github.com/NixOS/nixpkgs/commit/90c3bf378fb74932a7d4aa09716e1ae5d866b340)

Triggered by @wegank (9713184)
Logs: https://github.com/wegank/nixpkgs-review-gha/actions/runs/37594120420/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://wegank.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    wegank.cachix.org-1:xHignps7GtkPP/gYK5LvA/6UFyz98+sgaxBSy7qK0Vs=
  ' \
  /nix/store/21gr5avb5v6k58bgydv2clbkj9xm0bhp-previewqt-6.0
```
---
### `x86_64-linux`
:white_check_mark: 1 package built:

- previewqt
