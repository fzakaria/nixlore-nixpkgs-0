From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jay: 1.15.0 -> 1.15.1
Date: Mon, 16 Nov 2026 21:44:41 +0000
Message-ID: <588871.c6930314364@nixpkgs.nixlore.dev>
In-Reply-To: <588871@nixpkgs.nixlore.dev>
References: <588871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588871#issuecomment-6930314364
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b235b9e`](https://github.com/Defelo/nixpkgs-review-gha/commit/b235b9e4da123d6dafc1fa91a2ff039ff900e49d))

Command: `nixpkgs-review pr 588871`
Commit: [`736141019e37e5b2bf5f7ce89d3766433c8c9804`](https://github.com/NixOS/nixpkgs/commit/736141019e37e5b2bf5f7ce89d3766433c8c9804) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/736141019e37e5b2bf5f7ce89d3766433c8c9804..pull/588871/head))
Merge: [`005e2ee0974543e3d575a19b6f97b77431323185`](https://github.com/NixOS/nixpkgs/commit/005e2ee0974543e3d575a19b6f97b77431323185)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/43960221107/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/d9skdzh86kp2wfqlp4k42b8ds7h20xn5-jay-1.15.1
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/mklp084nyxnv061161p4qi72p931rlgv-jay-1.15.1
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- jay

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- jay
