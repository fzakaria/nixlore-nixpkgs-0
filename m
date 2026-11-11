From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cockpit-podman: 132 -> 133
Date: Wed, 11 Nov 2026 10:40:16 +0000
Message-ID: <586477.c6793627941@nixpkgs.nixlore.dev>
In-Reply-To: <586477@nixpkgs.nixlore.dev>
References: <586477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586477#issuecomment-6793627941
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b235b9e`](https://github.com/Defelo/nixpkgs-review-gha/commit/b235b9e4da123d6dafc1fa91a2ff039ff900e49d))

Command: `nixpkgs-review pr 586477`
Commit: [`0b81da1224fa552b84cdebb28c9b6c11ac3a4b2e`](https://github.com/NixOS/nixpkgs/commit/0b81da1224fa552b84cdebb28c9b6c11ac3a4b2e) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/0b81da1224fa552b84cdebb28c9b6c11ac3a4b2e..pull/586477/head))
Merge: [`0aeecfdeb8e38fa08f08ad7c20da5545ddfceedc`](https://github.com/NixOS/nixpkgs/commit/0aeecfdeb8e38fa08f08ad7c20da5545ddfceedc)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/43005231989/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/338dka5zq8hnfs2b8hp78m3wnv0if591-cockpit-podman-133
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/zzazmv73kpjca575k38jzcp4crid7ci2-cockpit-podman-133
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- cockpit-podman

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- cockpit-podman
