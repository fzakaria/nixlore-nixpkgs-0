From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] home-assistant-custom-components.econet300: 1.3.4 -> 1.3.6
Date: Thu, 22 Oct 2026 18:05:08 +0000
Message-ID: <562841.c6347736934@nixpkgs.nixlore.dev>
In-Reply-To: <562841@nixpkgs.nixlore.dev>
References: <562841@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562841#issuecomment-6347736934
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 562841`
Commit: [`df7a09e0e2409e66094e0686b508e68a4d60a02e`](https://github.com/NixOS/nixpkgs/commit/df7a09e0e2409e66094e0686b508e68a4d60a02e) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/df7a09e0e2409e66094e0686b508e68a4d60a02e..pull/562841/head))
Merge: [`a7484970973904e20e8f3f412119b7606eb556f6`](https://github.com/NixOS/nixpkgs/commit/a7484970973904e20e8f3f412119b7606eb556f6)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39826897565/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/i7grx1ygq8hlgly5zh27zwl4cz4l6x62-python3.14-jontofront-econet300-1.3.6
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/yf30gkri0xsyk2d9pv5fpwpnl6zmnddl-python3.14-jontofront-econet300-1.3.6
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- home-assistant-custom-components.econet300

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- home-assistant-custom-components.econet300

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
