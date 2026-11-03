From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mixing-station: 3.1.3 -> 3.2.1
Date: Tue, 03 Nov 2026 06:36:16 +0000
Message-ID: <580680.c6597151871@nixpkgs.nixlore.dev>
In-Reply-To: <580680@nixpkgs.nixlore.dev>
References: <580680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580680#issuecomment-6597151871
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 580680`
Commit: [`0ec7dd2d3d94cbd8319138872924323ae43e4113`](https://github.com/NixOS/nixpkgs/commit/0ec7dd2d3d94cbd8319138872924323ae43e4113) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/0ec7dd2d3d94cbd8319138872924323ae43e4113..pull/580680/head))
Merge: [`e80253aec127278c27cfe1c82daf0e5ebbfad2ad`](https://github.com/NixOS/nixpkgs/commit/e80253aec127278c27cfe1c82daf0e5ebbfad2ad)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41590664492/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/qbphazn25qa8v0lq3dswfj6ln33iz0bn-mixing-station-3.2.1
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/9da79ap2a771q2rzywcdss9n6px544sw-mixing-station-3.2.1
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- mixing-station

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- mixing-station
