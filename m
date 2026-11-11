From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] apidog: 2.8.52 -> 2.8.56
Date: Wed, 11 Nov 2026 10:53:39 +0000
Message-ID: <586081.c6793894157@nixpkgs.nixlore.dev>
In-Reply-To: <586081@nixpkgs.nixlore.dev>
References: <586081@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586081#issuecomment-6793894157
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b235b9e`](https://github.com/Defelo/nixpkgs-review-gha/commit/b235b9e4da123d6dafc1fa91a2ff039ff900e49d))

Command: `nixpkgs-review pr 586081`
Commit: [`4390f5f62f46adad3298c557daabf75e55b687b1`](https://github.com/NixOS/nixpkgs/commit/4390f5f62f46adad3298c557daabf75e55b687b1) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/4390f5f62f46adad3298c557daabf75e55b687b1..pull/586081/head))
Merge: [`55e6d11e6717ae6a05a6abb150a3eab87ea4a1a5`](https://github.com/NixOS/nixpkgs/commit/55e6d11e6717ae6a05a6abb150a3eab87ea4a1a5)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/43007058059/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/3f88gxs8mbhcyx0vvml7fg02ls2v7lad-apidog-2.8.54
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- apidog
