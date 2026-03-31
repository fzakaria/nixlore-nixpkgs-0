From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] flow5: init at 7.55
Date: Tue, 31 Mar 2026 09:03:49 +0000
Message-ID: <504152.c4161056723@nixpkgs.nixlore.dev>
In-Reply-To: <504152@nixpkgs.nixlore.dev>
References: <504152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504152#issuecomment-4161056723
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 504152`
Commit: [`7290fcd08157dd83cb3aa66a4f1a62b90889d141`](https://github.com/NixOS/nixpkgs/commit/7290fcd08157dd83cb3aa66a4f1a62b90889d141) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/7290fcd08157dd83cb3aa66a4f1a62b90889d141..pull/504152/head))
Merge: [`be0a19f13843b6d4b2abdb21b89e9239f71d6b62`](https://github.com/NixOS/nixpkgs/commit/be0a19f13843b6d4b2abdb21b89e9239f71d6b62)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/23788443271

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-504152-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/vhirk4axawqp0bq012qcl1lvmfs2xr6j-flow5-7.55
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-504152-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/x08snw48fc9d9328s3ajxspaw7ivw9nx-flow5-7.55
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- flow5

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- flow5

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
