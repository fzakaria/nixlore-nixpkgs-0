From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mozillavpn: 2.40.0 -> 2.40.1
Date: Fri, 06 Nov 2026 01:20:43 +0000
Message-ID: <583694.c6674067038@nixpkgs.nixlore.dev>
In-Reply-To: <583694@nixpkgs.nixlore.dev>
References: <583694@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583694#issuecomment-6674067038
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`132f9ab`](https://github.com/Defelo/nixpkgs-review-gha/commit/132f9aba1c0dc4c94e1156cac124340e47bcbb86))

Command: `nixpkgs-review pr 583694`
Commit: [`58ba699f231fa495ace73f978717511ea0a17a70`](https://github.com/NixOS/nixpkgs/commit/58ba699f231fa495ace73f978717511ea0a17a70) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/58ba699f231fa495ace73f978717511ea0a17a70..pull/583694/head))
Merge: [`b6cc200543bcbcf3e880f37378c8c4bff9d57e42`](https://github.com/NixOS/nixpkgs/commit/b6cc200543bcbcf3e880f37378c8c4bff9d57e42)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/42141062000/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/q83vym4ij3z9k19pqmdf4bh3bvbqb5yb-mozillavpn-2.40.1
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/rw5jlvq11ddif35b6nbhb61b69s2dy33-mozillavpn-2.40.1
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- mozillavpn

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- mozillavpn
