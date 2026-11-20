From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fluent-reader: 1.3.1 -> 1.3.2
Date: Fri, 20 Nov 2026 20:23:34 +0000
Message-ID: <590969.c7049773861@nixpkgs.nixlore.dev>
In-Reply-To: <590969@nixpkgs.nixlore.dev>
References: <590969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590969#issuecomment-7049773861
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`d1a8f12`](https://github.com/Defelo/nixpkgs-review-gha/commit/d1a8f12f19666c2a2eb24e4f45346b792673e3f0))

Command: `nixpkgs-review pr 590969`
Commit: [`c6524e92b7314ac41565248638852dfa6b18a242`](https://github.com/NixOS/nixpkgs/commit/c6524e92b7314ac41565248638852dfa6b18a242) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/c6524e92b7314ac41565248638852dfa6b18a242..pull/590969/head))
Merge: [`675e568f045b52adef3d5666353c440f1b2d4b83`](https://github.com/NixOS/nixpkgs/commit/675e568f045b52adef3d5666353c440f1b2d4b83)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/44810466381/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/m6rfgssdg4lg4hyvk3ikmxpyxqyg0vca-fluent-reader-1.3.2
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- fluent-reader
