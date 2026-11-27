From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] inputplumber: 0.84.0 -> 0.85.0
Date: Fri, 27 Nov 2026 03:50:25 +0000
Message-ID: <593937.c7209312794@nixpkgs.nixlore.dev>
In-Reply-To: <593937@nixpkgs.nixlore.dev>
References: <593937@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593937#issuecomment-7209312794
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 593937`
Commit: [`9a4cf96e425f750af2c6e40f965377814563e1b2`](https://github.com/NixOS/nixpkgs/commit/9a4cf96e425f750af2c6e40f965377814563e1b2) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/9a4cf96e425f750af2c6e40f965377814563e1b2..pull/593937/head))
Merge: [`1ac9d164cc72266e14600a448b62f7a5e26db748`](https://github.com/NixOS/nixpkgs/commit/1ac9d164cc72266e14600a448b62f7a5e26db748)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/45935427021/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/0arzhzj23bf134lvash5pvr0bg77gxfc-inputplumber-0.85.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/9ylr7w925m5kfxrh0srm3r7nz4p2rf8p-inputplumber-0.85.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- inputplumber

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- inputplumber
