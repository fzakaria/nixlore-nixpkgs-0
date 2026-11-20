From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mint-l-theme: 2.0.10 -> 2.0.11
Date: Fri, 20 Nov 2026 20:32:46 +0000
Message-ID: <590862.c7049954334@nixpkgs.nixlore.dev>
In-Reply-To: <590862@nixpkgs.nixlore.dev>
References: <590862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590862#issuecomment-7049954334
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`d1a8f12`](https://github.com/Defelo/nixpkgs-review-gha/commit/d1a8f12f19666c2a2eb24e4f45346b792673e3f0))

Command: `nixpkgs-review pr 590862`
Commit: [`a070a76a80b005d6544852acf1b6bbc9ad5b428c`](https://github.com/NixOS/nixpkgs/commit/a070a76a80b005d6544852acf1b6bbc9ad5b428c) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/a070a76a80b005d6544852acf1b6bbc9ad5b428c..pull/590862/head))
Merge: [`b25bfcccde7d9ff323a53c53f93dc6d2ed1110f6`](https://github.com/NixOS/nixpkgs/commit/b25bfcccde7d9ff323a53c53f93dc6d2ed1110f6)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/44811862486/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/kgbkabs1ipjncrj82i88c2bzxna13lsc-mint-l-theme-2.0.11
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/4j000blssrpg9lihlij5gdy5cclgl37c-mint-l-theme-2.0.11
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- mint-l-theme

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- mint-l-theme
