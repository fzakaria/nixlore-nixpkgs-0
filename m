From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode-extensions.teabyii.ayu: 1.1.12 -> 1.6.0
Date: Wed, 21 Oct 2026 12:55:01 +0000
Message-ID: <569378.c6316536907@nixpkgs.nixlore.dev>
In-Reply-To: <569378@nixpkgs.nixlore.dev>
References: <569378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569378#issuecomment-6316536907
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`93f858e`](https://github.com/Defelo/nixpkgs-review-gha/commit/93f858e2278ab923d9f715ea7bca9cd2f5ec0cac))

Command: `nixpkgs-review pr 569378`
Commit: [`1fd7abb28916024c4db9c250ec1283aa1e4a058d`](https://github.com/NixOS/nixpkgs/commit/1fd7abb28916024c4db9c250ec1283aa1e4a058d) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/1fd7abb28916024c4db9c250ec1283aa1e4a058d..pull/569378/head))
Merge: [`880da1388e5f178a7eb5c5faa6c5e6c7df1775c7`](https://github.com/NixOS/nixpkgs/commit/880da1388e5f178a7eb5c5faa6c5e6c7df1775c7)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39601716331/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/p4gksad0zcx8chh6z7qfh5s3r1yjwdak-vscode-extension-teabyii-ayu-1.4.1
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/mn4k9hi5ff986h25y39s2fnar6xm0005-vscode-extension-teabyii-ayu-1.4.1
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/cy16gpvs0bql7qcmlfsffp4s1pzd3rld-vscode-extension-teabyii-ayu-1.4.1
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- vscode-extensions.teabyii.ayu

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- vscode-extensions.teabyii.ayu

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- vscode-extensions.teabyii.ayu
