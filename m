From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] terraform-providers.digitalocean_digitalocean: 2.108.0 -> 2.109.0
Date: Mon, 30 Nov 2026 19:50:31 +0000
Message-ID: <595719.c7290016315@nixpkgs.nixlore.dev>
In-Reply-To: <595719@nixpkgs.nixlore.dev>
References: <595719@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595719#issuecomment-7290016315
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 595719`
Commit: [`b3e7c6759faebe124212903fc2c95a84d890b37c`](https://github.com/NixOS/nixpkgs/commit/b3e7c6759faebe124212903fc2c95a84d890b37c) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/b3e7c6759faebe124212903fc2c95a84d890b37c..pull/595719/head))
Merge: [`9b7d2c3689b963707186583ff242e1f6aa1ee411`](https://github.com/NixOS/nixpkgs/commit/9b7d2c3689b963707186583ff242e1f6aa1ee411)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/46496791471/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/5y0qvcfiqlv6ygxrp0hr1k45djnlxwi6-terraform-provider-digitalocean-2.109.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/cnfw1h0kqhcfpxn3c0r9acgpjq2bnb78-terraform-provider-digitalocean-2.109.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/20l3a2rnhwyiyn2s0jx1k12djxfv2jv4-terraform-provider-digitalocean-2.109.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- terraform-providers.digitalocean_digitalocean

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- terraform-providers.digitalocean_digitalocean

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- terraform-providers.digitalocean_digitalocean
