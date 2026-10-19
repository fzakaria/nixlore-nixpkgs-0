From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] capacities: 1.71.19 -> 1.71.32
Date: Mon, 19 Oct 2026 11:47:44 +0000
Message-ID: <575587.c6266481215@nixpkgs.nixlore.dev>
In-Reply-To: <575587@nixpkgs.nixlore.dev>
References: <575587@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575587#issuecomment-6266481215
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`44e9141`](https://github.com/Defelo/nixpkgs-review-gha/commit/44e9141401fc5b2a28c73f9478bc574f96e4efc8))

Command: `nixpkgs-review pr 575587`
Commit: [`fa5b4f8d9fb55f8ca9e051364ad43d6196cccd57`](https://github.com/NixOS/nixpkgs/commit/fa5b4f8d9fb55f8ca9e051364ad43d6196cccd57) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/fa5b4f8d9fb55f8ca9e051364ad43d6196cccd57..pull/575587/head))
Merge: [`7e09e899b1b4bbb6fc6b9e09823efbf49aec9768`](https://github.com/NixOS/nixpkgs/commit/7e09e899b1b4bbb6fc6b9e09823efbf49aec9768)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39246735538/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/0s7p96y3zv30jia3bygskc7l9vgdaq35-capacities-1.71.32
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- capacities

---
### `aarch64-linux`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
