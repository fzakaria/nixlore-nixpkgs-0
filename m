From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lomiri.lomiri-gallery-app: 3.2.1 -> 3.2.2
Date: Wed, 11 Nov 2026 11:42:12 +0000
Message-ID: <585675.c6794866645@nixpkgs.nixlore.dev>
In-Reply-To: <585675@nixpkgs.nixlore.dev>
References: <585675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585675#issuecomment-6794866645
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b235b9e`](https://github.com/Defelo/nixpkgs-review-gha/commit/b235b9e4da123d6dafc1fa91a2ff039ff900e49d))

Command: `nixpkgs-review pr 585675`
Commit: [`5daad66be49f3b5a0fd33efed72af9163f945bc6`](https://github.com/NixOS/nixpkgs/commit/5daad66be49f3b5a0fd33efed72af9163f945bc6) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/5daad66be49f3b5a0fd33efed72af9163f945bc6..pull/585675/head))
Merge: [`ec0b7d392d9d10d74f8afac197901ed00668ca5c`](https://github.com/NixOS/nixpkgs/commit/ec0b7d392d9d10d74f8afac197901ed00668ca5c)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/43009835780/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/k9bvv1gg9i0p4hsyvgz6rxak159ri3x8-lomiri-gallery-app-3.2.2
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/j4b2v3a95x9vxwzs3rhqizvkm3dr0yd7-lomiri-gallery-app-3.2.2
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- lomiri.lomiri-gallery-app

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- lomiri.lomiri-gallery-app
