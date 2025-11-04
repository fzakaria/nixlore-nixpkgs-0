From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bit-logo: init at 0.1.0
Date: Tue, 04 Nov 2025 08:05:28 +0000
Message-ID: <458374.c3484424462@nixpkgs.nixlore.dev>
In-Reply-To: <458374@nixpkgs.nixlore.dev>
References: <458374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458374#issuecomment-3484424462
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 458374`
Commit: [`8be927c14a3d3f2d9349f5358d316b7089dd32eb`](https://github.com/NixOS/nixpkgs/commit/8be927c14a3d3f2d9349f5358d316b7089dd32eb) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/8be927c14a3d3f2d9349f5358d316b7089dd32eb..pull/458374/head))
Merge: [`39c17cfa27520328a7896beb82a8acb78997edcb`](https://github.com/NixOS/nixpkgs/commit/39c17cfa27520328a7896beb82a8acb78997edcb)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/19061676803

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-458374-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/8fkiza7h00qvk3jmn2gd7zbhbzg7x80k-bit-logo-0.1.0
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-458374-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/s1n7mi4piqxfax3rjxzd6mvkhimqbsw1-bit-logo-0.1.0
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-458374-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/dgi962q2wrc5j90qn6gqwirv4c3fwdn3-bit-logo-0.1.0
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-458374-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/glznmlvl23h1wddzxwiij3531j5qw09p-bit-logo-0.1.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- bit-logo

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- bit-logo

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- bit-logo

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- bit-logo
