From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bazecor: 1.11.0 -> 1.13.0
Date: Fri, 27 Nov 2026 03:46:09 +0000
Message-ID: <593916.c7209256318@nixpkgs.nixlore.dev>
In-Reply-To: <593916@nixpkgs.nixlore.dev>
References: <593916@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593916#issuecomment-7209256318
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 593916`
Commit: [`9e44b02c3be7f58549f70c79a77840c2887049a9`](https://github.com/NixOS/nixpkgs/commit/9e44b02c3be7f58549f70c79a77840c2887049a9) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/9e44b02c3be7f58549f70c79a77840c2887049a9..pull/593916/head))
Merge: [`fce55494a751caf07eea3cb12058b75217677a5a`](https://github.com/NixOS/nixpkgs/commit/fce55494a751caf07eea3cb12058b75217677a5a)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/45935829133/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/f1i1if836mkskivd378szv06zcv5qjrm-bazecor-1.13.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- bazecor
