From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pulumiPackages.pulumi-java: 1.39.0 -> 1.40.4
Date: Fri, 27 Nov 2026 10:47:27 +0000
Message-ID: <588671.c7216308591@nixpkgs.nixlore.dev>
In-Reply-To: <588671@nixpkgs.nixlore.dev>
References: <588671@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588671#issuecomment-7216308591
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 588671`
Commit: [`d0b4e50f0ad03516dc5c70bf3c1c8ef1b7bbaba8`](https://github.com/NixOS/nixpkgs/commit/d0b4e50f0ad03516dc5c70bf3c1c8ef1b7bbaba8) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/d0b4e50f0ad03516dc5c70bf3c1c8ef1b7bbaba8..pull/588671/head))
Merge: [`2bfc22fe32997db640abde3a260ce6e1ebf00abc`](https://github.com/NixOS/nixpkgs/commit/2bfc22fe32997db640abde3a260ce6e1ebf00abc)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/45982653637/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/bkcn5h4809552jv1lg1iy9nk8pqh21vp-pulumi-java-1.40.4
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/bray721g42nhgd0y06v1azszzr65krfy-pulumi-java-1.40.4
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/i1zw7nwh0ynlkhbhx67hbqx7a3z86035-pulumi-java-1.40.4
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- pulumiPackages.pulumi-java

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- pulumiPackages.pulumi-java

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- pulumiPackages.pulumi-java
