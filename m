From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ausweisapp: 2.6.2 -> 2.6.3
Date: Tue, 24 Nov 2026 04:42:31 +0000
Message-ID: <592401.c7122265168@nixpkgs.nixlore.dev>
In-Reply-To: <592401@nixpkgs.nixlore.dev>
References: <592401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592401#issuecomment-7122265168
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 592401`
Commit: [`f31295000a974fccd46f09230d287efafbe53c8c`](https://github.com/NixOS/nixpkgs/commit/f31295000a974fccd46f09230d287efafbe53c8c) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/f31295000a974fccd46f09230d287efafbe53c8c..pull/592401/head))
Merge: [`a721ea5419b1eb6c74fc231120f23196c46e40b7`](https://github.com/NixOS/nixpkgs/commit/a721ea5419b1eb6c74fc231120f23196c46e40b7)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/45324796818/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/9xsl3hkf36ajykk3l1c3il3wcw5mkp08-ausweisapp-2.6.3
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/xjxs97ad0w8vxv6hkx83fy91mayyz6f2-ausweisapp-2.6.3
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- ausweisapp

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- ausweisapp
