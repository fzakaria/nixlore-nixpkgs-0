From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] metaphlan: 4.2.4 -> 4.3
Date: Fri, 20 Nov 2026 20:53:10 +0000
Message-ID: <590622.c7050355881@nixpkgs.nixlore.dev>
In-Reply-To: <590622@nixpkgs.nixlore.dev>
References: <590622@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590622#issuecomment-7050355881
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`d1a8f12`](https://github.com/Defelo/nixpkgs-review-gha/commit/d1a8f12f19666c2a2eb24e4f45346b792673e3f0))

Command: `nixpkgs-review pr 590622`
Commit: [`b66890ff7d108ea36f183c2e14427f26aff08ef4`](https://github.com/NixOS/nixpkgs/commit/b66890ff7d108ea36f183c2e14427f26aff08ef4) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/b66890ff7d108ea36f183c2e14427f26aff08ef4..pull/590622/head))
Merge: [`a03d5f71e3518b6588e6eaea63b56901438028c6`](https://github.com/NixOS/nixpkgs/commit/a03d5f71e3518b6588e6eaea63b56901438028c6)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/44814907817/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/0jv10vxbf3fmilfr3r0qpzwz7sfrw78i-metaphlan-4.2.6 \
  /nix/store/kjp80pgw74wn6h653rh1zqg9985zc4fm-metaphlan-4.2.6-dist
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- metaphlan
