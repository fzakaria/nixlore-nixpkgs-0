From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] scarlett2: 0-unstable-2024-04-06 -> 1.0
Date: Sat, 24 Oct 2026 04:12:03 +0000
Message-ID: <531046.c6379705166@nixpkgs.nixlore.dev>
In-Reply-To: <531046@nixpkgs.nixlore.dev>
References: <531046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531046#issuecomment-6379705166
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 531046 --eval local`
Commit: [`05c9e1b26d6e379b9db614d9cec19ec308be8be2`](https://github.com/NixOS/nixpkgs/commit/05c9e1b26d6e379b9db614d9cec19ec308be8be2) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/05c9e1b26d6e379b9db614d9cec19ec308be8be2..pull/531046/head))
Merge: [`b4cfa1bf61bffe60e1811b68f99dcc91e70aeb86`](https://github.com/NixOS/nixpkgs/commit/b4cfa1bf61bffe60e1811b68f99dcc91e70aeb86)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/40060758664/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/x3aqxrgwy3sh0cdilnykjsxm0jdaalrr-scarlett2-1.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/ybwfl7xyypx6z9n41qh8b2r77yccy404-scarlett2-1.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- scarlett2

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- scarlett2
