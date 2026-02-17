From: "Adda0" <Adda0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] anytype: 0.53.1 -> 0.54.2
Date: Tue, 17 Feb 2026 08:50:53 +0000
Message-ID: <491128.c3913147729@nixpkgs.nixlore.dev>
In-Reply-To: <491128@nixpkgs.nixlore.dev>
References: <491128@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491128#issuecomment-3913147729
X-GitHub-Login: Adda0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 491128`
Commit: [`b590a7283074127cd71c2420527bd94eccfe76ee`](https://github.com/NixOS/nixpkgs/commit/b590a7283074127cd71c2420527bd94eccfe76ee) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/b590a7283074127cd71c2420527bd94eccfe76ee..pull/491128/head))
Merge: [`3e1af748685991231985b2fc91661ba5fbd461b7`](https://github.com/NixOS/nixpkgs/commit/3e1af748685991231985b2fc91661ba5fbd461b7)

Logs: https://github.com/Adda0/nixpkgs-review-gha/actions/runs/22091530260

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-491128-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://adda-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  adda-nixpkgs-review-gha.cachix.org-1:Su6AY0Jzes6OsLLrBT/YWh+5fCCn4rfpaUrACh+e9AE=
  ' \
  /nix/store/1va6yd1hlgnmw4mw53ckza7b9mx5jada-anytype-heart-0.48.1 \
  /nix/store/cdp8m9wmn8ggizr879kcf0gicpjb4r1w-anytype-0.54.1
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-491128-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://adda-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  adda-nixpkgs-review-gha.cachix.org-1:Su6AY0Jzes6OsLLrBT/YWh+5fCCn4rfpaUrACh+e9AE=
  ' \
  /nix/store/fnii7yc2d19mkffkm6vqqb2vhz29x3sm-anytype-0.54.1 \
  /nix/store/rfjwkayrh99lgxcvaryczbwwjrckqvja-anytype-heart-0.48.1
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- anytype
- anytype-heart

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- anytype
- anytype-heart

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
