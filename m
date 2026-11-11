From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cockpit-files: 46 -> 47
Date: Wed, 11 Nov 2026 10:41:53 +0000
Message-ID: <586476.c6793659482@nixpkgs.nixlore.dev>
In-Reply-To: <586476@nixpkgs.nixlore.dev>
References: <586476@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586476#issuecomment-6793659482
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b235b9e`](https://github.com/Defelo/nixpkgs-review-gha/commit/b235b9e4da123d6dafc1fa91a2ff039ff900e49d))

Command: `nixpkgs-review pr 586476`
Commit: [`a8990971ac2e04af14b7a8311fc43d994a9d54a4`](https://github.com/NixOS/nixpkgs/commit/a8990971ac2e04af14b7a8311fc43d994a9d54a4) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/a8990971ac2e04af14b7a8311fc43d994a9d54a4..pull/586476/head))
Merge: [`d9916a5bfd6443b17ed4213bffa0801e4a9c6b97`](https://github.com/NixOS/nixpkgs/commit/d9916a5bfd6443b17ed4213bffa0801e4a9c6b97)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/43005328655/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/jq6a8vip0r7l1kgq2m2g22rx362xjdbc-cockpit-files-47
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/shj347dhyslkfynwcw5ky3j5wisz7b3q-cockpit-files-47
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- cockpit-files

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- cockpit-files
