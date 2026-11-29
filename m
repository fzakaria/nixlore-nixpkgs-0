From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] roon-server: 2.74.1719 -> 2.75.1727
Date: Sun, 29 Nov 2026 07:36:09 +0000
Message-ID: <594903.c7252574177@nixpkgs.nixlore.dev>
In-Reply-To: <594903@nixpkgs.nixlore.dev>
References: <594903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594903#issuecomment-7252574177
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 594903`
Commit: [`3221046fd59a7ccb3b94b7b438dde81c527ee05d`](https://github.com/NixOS/nixpkgs/commit/3221046fd59a7ccb3b94b7b438dde81c527ee05d) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/3221046fd59a7ccb3b94b7b438dde81c527ee05d..pull/594903/head))
Merge: [`357d24ebafdf7297bfd83b57f640f18e65cbf6ce`](https://github.com/NixOS/nixpkgs/commit/357d24ebafdf7297bfd83b57f640f18e65cbf6ce)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/46238555082/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/56xhl5qmrnm7v29j6arakm9laa2qvqsj-roon-server-2.75.1727
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- roon-server
