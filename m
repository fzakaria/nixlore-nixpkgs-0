From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] biglybt: 4.1.0.0 -> 4.2.0.0
Date: Thu, 26 Nov 2026 01:50:44 +0000
Message-ID: <592800.c7180196494@nixpkgs.nixlore.dev>
In-Reply-To: <592800@nixpkgs.nixlore.dev>
References: <592800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592800#issuecomment-7180196494
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 592800`
Commit: [`dece34a00019e819c1d5ceda5aaf5e24cae3420a`](https://github.com/NixOS/nixpkgs/commit/dece34a00019e819c1d5ceda5aaf5e24cae3420a) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/dece34a00019e819c1d5ceda5aaf5e24cae3420a..pull/592800/head))
Merge: [`343c8081902a203d59192dfff21e398f00f050dd`](https://github.com/NixOS/nixpkgs/commit/343c8081902a203d59192dfff21e398f00f050dd)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/45738229560/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/d823sjfcc7zz6l2x2348xvksh1h5f3la-biglybt-4.2.0.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/xqmrppf27gz1cd9lmil7bphy6scqpwjj-biglybt-4.2.0.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- biglybt

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- biglybt
