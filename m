From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] intel-cmt-cat: 26.06 -> 26.11
Date: Fri, 27 Nov 2026 22:23:20 +0000
Message-ID: <594292.c7229286363@nixpkgs.nixlore.dev>
In-Reply-To: <594292@nixpkgs.nixlore.dev>
References: <594292@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594292#issuecomment-7229286363
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 594292`
Commit: [`ee7aa2f8a638a162cfc2b82e73b1b20b8b5ccc2f`](https://github.com/NixOS/nixpkgs/commit/ee7aa2f8a638a162cfc2b82e73b1b20b8b5ccc2f) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/ee7aa2f8a638a162cfc2b82e73b1b20b8b5ccc2f..pull/594292/head))
Merge: [`be30c2b93553dd766e8b0664b237ddb82e8a6c11`](https://github.com/NixOS/nixpkgs/commit/be30c2b93553dd766e8b0664b237ddb82e8a6c11)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/46076133950/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/dal7lsifvbmznfa6jcyn5bv3zzz40w39-intel-cmt-cat-26.11
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- intel-cmt-cat
