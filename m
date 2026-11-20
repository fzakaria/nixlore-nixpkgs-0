From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] webex: 46.10.0.36042 -> 46.10.0.36183
Date: Fri, 20 Nov 2026 20:45:07 +0000
Message-ID: <590735.c7050199001@nixpkgs.nixlore.dev>
In-Reply-To: <590735@nixpkgs.nixlore.dev>
References: <590735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590735#issuecomment-7050199001
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`d1a8f12`](https://github.com/Defelo/nixpkgs-review-gha/commit/d1a8f12f19666c2a2eb24e4f45346b792673e3f0))

Command: `nixpkgs-review pr 590735`
Commit: [`3300cdce9a3f555eae718dec2478a1d3cfd9f050`](https://github.com/NixOS/nixpkgs/commit/3300cdce9a3f555eae718dec2478a1d3cfd9f050) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/3300cdce9a3f555eae718dec2478a1d3cfd9f050..pull/590735/head))
Merge: [`bc6019fc7af1a13608e03b5b19638ec1b82f8c9a`](https://github.com/NixOS/nixpkgs/commit/bc6019fc7af1a13608e03b5b19638ec1b82f8c9a)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/44813728640/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/4nzx8crcmsvl3fd743fpw2v0ikykybsi-webex-46.10.0.36183
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- webex
