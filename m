From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hash-slinger: 3.4 -> 3.6
Date: Fri, 30 Oct 2026 19:19:27 +0000
Message-ID: <484136.c6531567232@nixpkgs.nixlore.dev>
In-Reply-To: <484136@nixpkgs.nixlore.dev>
References: <484136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484136#issuecomment-6531567232
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 484136 --eval local`
Commit: [`4b5e3acd4b21c15b880e2b553afbb2ec2d835ab8`](https://github.com/NixOS/nixpkgs/commit/4b5e3acd4b21c15b880e2b553afbb2ec2d835ab8) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/4b5e3acd4b21c15b880e2b553afbb2ec2d835ab8..pull/484136/head))
Merge: [`72e8781ec6133bd1cb22cd2d94c2d69f0a80edd3`](https://github.com/NixOS/nixpkgs/commit/72e8781ec6133bd1cb22cd2d94c2d69f0a80edd3)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41112939915/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/jvriizhl7qp57flf93aip39kjcq5w6gd-hash-slinger-3.6
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/ksg5lmkj1w3nv0nrm5ph6jmfzhp2fvhn-hash-slinger-3.6
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- hash-slinger

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- hash-slinger
