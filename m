From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aws-ofi-nccl: 1.22.0 -> 1.23.0
Date: Fri, 27 Nov 2026 03:53:42 +0000
Message-ID: <593838.c7209355318@nixpkgs.nixlore.dev>
In-Reply-To: <593838@nixpkgs.nixlore.dev>
References: <593838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593838#issuecomment-7209355318
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 593838`
Commit: [`764965e9735ef33007a55bbc0ad3feb1c16f7f02`](https://github.com/NixOS/nixpkgs/commit/764965e9735ef33007a55bbc0ad3feb1c16f7f02) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/764965e9735ef33007a55bbc0ad3feb1c16f7f02..pull/593838/head))
Merge: [`e24a9e922f219867c44a6da5c47692ee7f185f99`](https://github.com/NixOS/nixpkgs/commit/e24a9e922f219867c44a6da5c47692ee7f185f99)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/45936375023/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/29bk8qv33a1l2ds5v73j0mdjwy5z6agc-aws-ofi-nccl-1.23.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/h5sai47gxpp9lblb0w8nzp5v1i1cvvzm-aws-ofi-nccl-1.23.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- aws-ofi-nccl

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- aws-ofi-nccl
