From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gpu-screen-recorder-notification: 1.3.8 -> 1.3.9
Date: Wed, 11 Nov 2026 10:23:49 +0000
Message-ID: <586612.c6793306913@nixpkgs.nixlore.dev>
In-Reply-To: <586612@nixpkgs.nixlore.dev>
References: <586612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586612#issuecomment-6793306913
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b235b9e`](https://github.com/Defelo/nixpkgs-review-gha/commit/b235b9e4da123d6dafc1fa91a2ff039ff900e49d))

Command: `nixpkgs-review pr 586612`
Commit: [`cda8b98b96aba7c0a24d22ea8028d7606cdc87eb`](https://github.com/NixOS/nixpkgs/commit/cda8b98b96aba7c0a24d22ea8028d7606cdc87eb) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/cda8b98b96aba7c0a24d22ea8028d7606cdc87eb..pull/586612/head))
Merge: [`1630b8211983f7ae13b3da68fd4a25c0f7faecb4`](https://github.com/NixOS/nixpkgs/commit/1630b8211983f7ae13b3da68fd4a25c0f7faecb4)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/43002793490/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/ji664z8739ggqgwxx54wglag2s3imf5z-gpu-screen-recorder-notification-1.3.9 \
  /nix/store/xahjplnk708vrz2865q27yp5g9bvj2v1-gpu-screen-recorder-ui-1.15.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/3vlvagp2irmya17p3gznbd1qlyy7py1m-gpu-screen-recorder-ui-1.15.0 \
  /nix/store/kb5d95mldcli2cysin1yi0d1980jisdh-gpu-screen-recorder-notification-1.3.9
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- gpu-screen-recorder-notification
- gpu-screen-recorder-ui

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- gpu-screen-recorder-notification
- gpu-screen-recorder-ui
