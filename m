From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] iosevka: 34.9.1 -> 34.9.2
Date: Sun, 29 Nov 2026 08:21:49 +0000
Message-ID: <594891.c7253055982@nixpkgs.nixlore.dev>
In-Reply-To: <594891@nixpkgs.nixlore.dev>
References: <594891@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594891#issuecomment-7253055982
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 594891`
Commit: [`0596cd2823a5d2153c0c159de6a084f50abdbec0`](https://github.com/NixOS/nixpkgs/commit/0596cd2823a5d2153c0c159de6a084f50abdbec0) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/0596cd2823a5d2153c0c159de6a084f50abdbec0..pull/594891/head))
Merge: [`c1c90bfb4a16a64388ef63cca3f2e6d59908d73b`](https://github.com/NixOS/nixpkgs/commit/c1c90bfb4a16a64388ef63cca3f2e6d59908d73b)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/46238744756/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/phpfdr4wmxml8cf7zkzd0fm65frjxbhf-Iosevka-34.9.2
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/a4qin60nxwabnqj5fjksfplwbw1qvn2j-Iosevka-34.9.2
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/kwv1wv9h10apwcc3hp3dnw5fpg6yyavw-Iosevka-34.9.2
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- iosevka

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- iosevka

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- iosevka
