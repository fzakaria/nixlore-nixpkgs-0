From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] livi: 0.6.0 -> 0.6.1
Date: Sat, 07 Nov 2026 07:18:07 +0000
Message-ID: <583869.c6703829462@nixpkgs.nixlore.dev>
In-Reply-To: <583869@nixpkgs.nixlore.dev>
References: <583869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583869#issuecomment-6703829462
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`fc5210b`](https://github.com/Defelo/nixpkgs-review-gha/commit/fc5210b67d9381cd3b3dd1e3adb34d9e758fd7e2))

Command: `nixpkgs-review pr 583869`
Commit: [`d7fa7cb57b3813d598c80f87d5f7184ed5c3c02f`](https://github.com/NixOS/nixpkgs/commit/d7fa7cb57b3813d598c80f87d5f7184ed5c3c02f) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/d7fa7cb57b3813d598c80f87d5f7184ed5c3c02f..pull/583869/head))
Merge: [`495213c58a0210d471da8ad9388d5229e1066b1b`](https://github.com/NixOS/nixpkgs/commit/495213c58a0210d471da8ad9388d5229e1066b1b)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/42350534769/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/smzzxg3pvqcbfzv5y3mh6wi5a5lxr7j5-livi-0.6.1
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/mb3shy047j5ivbjfs3llvlqixx4w9flf-livi-0.6.1
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- livi

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- livi
