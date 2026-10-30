From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] webex: 46.8.0.35631 -> 46.10.0.36042
Date: Fri, 30 Oct 2026 06:10:12 +0000
Message-ID: <579558.c6516258950@nixpkgs.nixlore.dev>
In-Reply-To: <579558@nixpkgs.nixlore.dev>
References: <579558@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579558#issuecomment-6516258950
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 579558`
Commit: [`db7b5ee7d5758eb9e58abc0bbbc1ebebab128693`](https://github.com/NixOS/nixpkgs/commit/db7b5ee7d5758eb9e58abc0bbbc1ebebab128693) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/db7b5ee7d5758eb9e58abc0bbbc1ebebab128693..pull/579558/head))
Merge: [`287a675d1a8e43d71ca032d9c102eb5b33e96426`](https://github.com/NixOS/nixpkgs/commit/287a675d1a8e43d71ca032d9c102eb5b33e96426)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41012206617/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/iryn1v608ax541k23k2v4g1nxri5xx4h-webex-46.10.0.36042
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- webex

---
### `aarch64-linux`
:white_check_mark: *No rebuilds*
