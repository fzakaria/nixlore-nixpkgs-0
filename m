From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] apacheHttpdPackages.mod_tile: 0.8.1 -> 0.9.1
Date: Tue, 24 Nov 2026 04:32:08 +0000
Message-ID: <592323.c7122107578@nixpkgs.nixlore.dev>
In-Reply-To: <592323@nixpkgs.nixlore.dev>
References: <592323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592323#issuecomment-7122107578
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 592323`
Commit: [`6b43ba6cd42b73a507689ee83867ec0076ec46c0`](https://github.com/NixOS/nixpkgs/commit/6b43ba6cd42b73a507689ee83867ec0076ec46c0) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/6b43ba6cd42b73a507689ee83867ec0076ec46c0..pull/592323/head))
Merge: [`b692da052cc52d9b0f184ea73f9b011a98bd1091`](https://github.com/NixOS/nixpkgs/commit/b692da052cc52d9b0f184ea73f9b011a98bd1091)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/45325910482/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/fzxbpyiagfvwka0l8yaib30phgrrraf0-mod_tile-0.9.1
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/s01rwfxpksl6z37p7f28cjn2ihjasil8-mod_tile-0.9.1
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- apacheHttpdPackages.mod_tile (apacheHttpdPackages_2_4.mod_tile)

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- apacheHttpdPackages.mod_tile (apacheHttpdPackages_2_4.mod_tile)
