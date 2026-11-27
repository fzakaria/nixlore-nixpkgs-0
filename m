From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cannelloni: 2.1.2 -> 2.1.3
Date: Fri, 27 Nov 2026 22:36:25 +0000
Message-ID: <594092.c7229468432@nixpkgs.nixlore.dev>
In-Reply-To: <594092@nixpkgs.nixlore.dev>
References: <594092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594092#issuecomment-7229468432
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 594092`
Commit: [`bfd4b2595ef47aa9aea3999c7fbf060baf8498c2`](https://github.com/NixOS/nixpkgs/commit/bfd4b2595ef47aa9aea3999c7fbf060baf8498c2) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/bfd4b2595ef47aa9aea3999c7fbf060baf8498c2..pull/594092/head))
Merge: [`be3094ac8bf2a6b450901f2a0008601c5111eb8f`](https://github.com/NixOS/nixpkgs/commit/be3094ac8bf2a6b450901f2a0008601c5111eb8f)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/46077412331/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/a9b4hi6v81bxs66xhrf0mx0b588dadrf-cannelloni-2.1.3
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/qr47hsw764rkvn60k29malhkz4y6k1hb-cannelloni-2.1.3
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- cannelloni

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- cannelloni
