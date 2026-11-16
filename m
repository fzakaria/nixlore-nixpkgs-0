From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ubports-pdk: 0-unstable-2026-07-23 -> 0-unstable-2026-11-04
Date: Mon, 16 Nov 2026 21:13:55 +0000
Message-ID: <589024.c6929538604@nixpkgs.nixlore.dev>
In-Reply-To: <589024@nixpkgs.nixlore.dev>
References: <589024@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589024#issuecomment-6929538604
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b235b9e`](https://github.com/Defelo/nixpkgs-review-gha/commit/b235b9e4da123d6dafc1fa91a2ff039ff900e49d))

Command: `nixpkgs-review pr 589024`
Commit: [`d82cba708c8dd7657be81f94646911f06a43309b`](https://github.com/NixOS/nixpkgs/commit/d82cba708c8dd7657be81f94646911f06a43309b) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/d82cba708c8dd7657be81f94646911f06a43309b..pull/589024/head))
Merge: [`9c576bcec7beda8ecfcbc2118802373ac31f6834`](https://github.com/NixOS/nixpkgs/commit/9c576bcec7beda8ecfcbc2118802373ac31f6834)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/43957549954/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/55iddwnwxbx09f3naayh5jjf4fdyn7r6-ubports-pdk-0-unstable-2026-11-04
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/cygq4zw5ml70n5mf612bjrf3n2f82zq1-ubports-pdk-0-unstable-2026-11-04
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- ubports-pdk

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- ubports-pdk
