From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] morewaita-icon-theme: 49 -> 50.1
Date: Wed, 21 Oct 2026 10:23:55 +0000
Message-ID: <569722.c6313677574@nixpkgs.nixlore.dev>
In-Reply-To: <569722@nixpkgs.nixlore.dev>
References: <569722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569722#issuecomment-6313677574
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`93f858e`](https://github.com/Defelo/nixpkgs-review-gha/commit/93f858e2278ab923d9f715ea7bca9cd2f5ec0cac))

Command: `nixpkgs-review pr 569722`
Commit: [`8768356aca90538ad84434cd5e53ea3531575fea`](https://github.com/NixOS/nixpkgs/commit/8768356aca90538ad84434cd5e53ea3531575fea) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/8768356aca90538ad84434cd5e53ea3531575fea..pull/569722/head))
Merge: [`52d9603f70ebf7629d0e8f6826716a2f5093bbe3`](https://github.com/NixOS/nixpkgs/commit/52d9603f70ebf7629d0e8f6826716a2f5093bbe3)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39583801363/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/pl5hdk1zng3x6gpljr9vp49fba70j4vz-morewaita-icon-theme-50.1
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/kwqasdrxx6vxsbacv3sddlm91bpps3ip-morewaita-icon-theme-50.1
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- morewaita-icon-theme

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- morewaita-icon-theme

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
