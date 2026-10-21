From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] smartgit: 26.1.055 -> 26.1.057
Date: Wed, 21 Oct 2026 06:27:48 +0000
Message-ID: <570736.c6309605684@nixpkgs.nixlore.dev>
In-Reply-To: <570736@nixpkgs.nixlore.dev>
References: <570736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570736#issuecomment-6309605684
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`93f858e`](https://github.com/Defelo/nixpkgs-review-gha/commit/93f858e2278ab923d9f715ea7bca9cd2f5ec0cac))

Command: `nixpkgs-review pr 570736`
Commit: [`f9859f95abac91f187d85210365d570bf391587e`](https://github.com/NixOS/nixpkgs/commit/f9859f95abac91f187d85210365d570bf391587e) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/f9859f95abac91f187d85210365d570bf391587e..pull/570736/head))
Merge: [`d28c05ee87696764ff3b3d291d0b6f68ccacd577`](https://github.com/NixOS/nixpkgs/commit/d28c05ee87696764ff3b3d291d0b6f68ccacd577)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39554705467/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/b5151cvw5dw2a0wbvh6i9wkyjhaflkiq-smartgit-26.1.057
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/cakrq646f02zgyzxprpqy2hkgs82x6iq-smartgit-26.1.057
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- smartgit

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- smartgit

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
