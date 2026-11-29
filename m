From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xdgmenumaker: 2.5 -> 2.6
Date: Sun, 29 Nov 2026 07:33:56 +0000
Message-ID: <594915.c7252550890@nixpkgs.nixlore.dev>
In-Reply-To: <594915@nixpkgs.nixlore.dev>
References: <594915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594915#issuecomment-7252550890
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 594915`
Commit: [`20d5203f33c007f6532582e0535449c0456b7dbd`](https://github.com/NixOS/nixpkgs/commit/20d5203f33c007f6532582e0535449c0456b7dbd) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/20d5203f33c007f6532582e0535449c0456b7dbd..pull/594915/head))
Merge: [`2729ceda32ce4b42051fc04002f05b3fd01569ed`](https://github.com/NixOS/nixpkgs/commit/2729ceda32ce4b42051fc04002f05b3fd01569ed)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/46238371496/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/d0isfxgy6v95090sfwzwgbk6iwfya7vf-xdgmenumaker-2.6
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/8gjyl8kwxr46csvas90wkd46y96gvccl-xdgmenumaker-2.6
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- xdgmenumaker

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- xdgmenumaker
