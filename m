From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zwave-js-server: 3.11.0 -> 3.12.0
Date: Wed, 11 Nov 2026 12:09:25 +0000
Message-ID: <586071.c6795406865@nixpkgs.nixlore.dev>
In-Reply-To: <586071@nixpkgs.nixlore.dev>
References: <586071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586071#issuecomment-6795406865
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b235b9e`](https://github.com/Defelo/nixpkgs-review-gha/commit/b235b9e4da123d6dafc1fa91a2ff039ff900e49d))

Command: `nixpkgs-review pr 586071`
Commit: [`cbfa2c8a8781a0b64d3cb1146fc3d02a2ddb3efe`](https://github.com/NixOS/nixpkgs/commit/cbfa2c8a8781a0b64d3cb1146fc3d02a2ddb3efe) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/cbfa2c8a8781a0b64d3cb1146fc3d02a2ddb3efe..pull/586071/head))
Merge: [`df4b626f28c0f1151a3b4ae6713970e89c9d0d14`](https://github.com/NixOS/nixpkgs/commit/df4b626f28c0f1151a3b4ae6713970e89c9d0d14)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/43017198738/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/qrnxcqrwg882c5b59qdza1rrsd8sn9ix-zwave-js-server-3.12.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/ckrk0xndx50m39r3p3f7shxs24kpmbj4-zwave-js-server-3.12.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/p4ri0b9c6s6n20mri0pvx47hcbabavm1-zwave-js-server-3.12.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- zwave-js-server

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- zwave-js-server

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- zwave-js-server
