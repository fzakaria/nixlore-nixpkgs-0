From: "aciceri" <aciceri@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] simpledbus: 0.11.0 -> 1.0.0
Date: Mon, 20 Jul 2026 16:01:13 +0000
Message-ID: <519003.c5024324813@nixpkgs.nixlore.dev>
In-Reply-To: <519003@nixpkgs.nixlore.dev>
References: <519003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519003#issuecomment-5024324813
X-GitHub-Login: aciceri
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`25f82fc`](https://github.com/Defelo/nixpkgs-review-gha/commit/25f82fc95ba922d5f59e31796567a510b87d7682))

Command: `nixpkgs-review pr 519003`
Commit: [`748331f357f4f1db21aef71fb62d9754d5b5ed2e`](https://github.com/NixOS/nixpkgs/commit/748331f357f4f1db21aef71fb62d9754d5b5ed2e) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/748331f357f4f1db21aef71fb62d9754d5b5ed2e..pull/519003/head))
Merge: [`d2d65f8bbd65c082d4a629ab7e9ea595c63470c9`](https://github.com/NixOS/nixpkgs/commit/d2d65f8bbd65c082d4a629ab7e9ea595c63470c9)

Logs: https://github.com/aciceri/nixpkgs-review-gha/actions/runs/29757564764/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-aciceri.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-aciceri.cachix.org-1:CqoyFuw7rx1E7hyeRE/lZCtBw4DnZxCylwz0LtTqa4o=
  ' \
  /nix/store/wf2i37czb4m9ijnqwxgl4a63d90jhf30-zmkbatx-1.0.1 \
  /nix/store/6hhl1pilr64xgpycihibmqqz4pj9i4gc-simpledbus-1.0.0-dev \
  /nix/store/17rvnc16vxcnsqqn24ibpc9n8xm7y7q2-simpledbus-1.0.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-aciceri.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-aciceri.cachix.org-1:CqoyFuw7rx1E7hyeRE/lZCtBw4DnZxCylwz0LtTqa4o=
  ' \
  /nix/store/zlj1zj2v1lpiz5gza8dd0zv6f2nq18rs-simpledbus-1.0.0-dev \
  /nix/store/07230zbaynf7q0fbx2lc5j90ngralm96-zmkbatx-1.0.1 \
  /nix/store/dpss78rfjn4y2y0bbr1dfwm1w99ph23s-simpledbus-1.0.0
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- simpledbus
- zmkbatx

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- simpledbus
- zmkbatx
