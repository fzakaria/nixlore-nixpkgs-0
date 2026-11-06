From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] google-lighthouse: 13.5.0 -> 13.6.0
Date: Fri, 06 Nov 2026 01:45:27 +0000
Message-ID: <582832.c6674608477@nixpkgs.nixlore.dev>
In-Reply-To: <582832@nixpkgs.nixlore.dev>
References: <582832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582832#issuecomment-6674608477
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`132f9ab`](https://github.com/Defelo/nixpkgs-review-gha/commit/132f9aba1c0dc4c94e1156cac124340e47bcbb86))

Command: `nixpkgs-review pr 582832`
Commit: [`cf77a57238780db2e3160fc50828296208437d88`](https://github.com/NixOS/nixpkgs/commit/cf77a57238780db2e3160fc50828296208437d88) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/cf77a57238780db2e3160fc50828296208437d88..pull/582832/head))
Merge: [`ffe509f351326d0e459a3f6b47906dc31909f605`](https://github.com/NixOS/nixpkgs/commit/ffe509f351326d0e459a3f6b47906dc31909f605)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/42145559831/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/838d5bn3z0hs444jpccxwrbbzr2i09rf-google-lighthouse-13.6.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/njgwd78iqpb8dc58bg5x8pd83nk2n0vp-google-lighthouse-13.6.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- google-lighthouse

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- google-lighthouse
