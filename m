From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ceph-csi: 3.18.1 -> 3.18.2
Date: Tue, 03 Nov 2026 06:28:08 +0000
Message-ID: <582336.c6597036725@nixpkgs.nixlore.dev>
In-Reply-To: <582336@nixpkgs.nixlore.dev>
References: <582336@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582336#issuecomment-6597036725
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 582336`
Commit: [`633607fa007d72e66245259572f1a8f0d08d1eac`](https://github.com/NixOS/nixpkgs/commit/633607fa007d72e66245259572f1a8f0d08d1eac) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/633607fa007d72e66245259572f1a8f0d08d1eac..pull/582336/head))
Merge: [`0b494f9457c4f55dee3e495a0b823dadf4271934`](https://github.com/NixOS/nixpkgs/commit/0b494f9457c4f55dee3e495a0b823dadf4271934)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41577873575/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/k01yj6zv4hbgfnj0zlq0zxjf98micf91-ceph-csi-3.18.2
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/qpz3kg9j9v9lw7kibk78mbizgp0clgkj-ceph-csi-3.18.2
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- ceph-csi

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- ceph-csi
