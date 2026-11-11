From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gbsplay: 0.0.103 -> 0.0.104
Date: Wed, 11 Nov 2026 11:36:10 +0000
Message-ID: <584786.c6794750474@nixpkgs.nixlore.dev>
In-Reply-To: <584786@nixpkgs.nixlore.dev>
References: <584786@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584786#issuecomment-6794750474
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b235b9e`](https://github.com/Defelo/nixpkgs-review-gha/commit/b235b9e4da123d6dafc1fa91a2ff039ff900e49d))

Command: `nixpkgs-review pr 584786`
Commit: [`ae536c776c86f77f513db08f9735ddfd6c1ecf98`](https://github.com/NixOS/nixpkgs/commit/ae536c776c86f77f513db08f9735ddfd6c1ecf98) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/ae536c776c86f77f513db08f9735ddfd6c1ecf98..pull/584786/head))
Merge: [`ea39f5a696818b985f2ebdbb180db6e9c7fe7f0b`](https://github.com/NixOS/nixpkgs/commit/ea39f5a696818b985f2ebdbb180db6e9c7fe7f0b)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/43013040523/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/lpsc7b7i0k07yg0mf1nnqvp7xq38pddl-gbsplay-0.0.104
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/jagxcr4m925zgf7m338i689n5yy16r8f-gbsplay-0.0.104
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- gbsplay

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- gbsplay
