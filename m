From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] soundcraft: 0.6.1 -> 0.12.1
Date: Sat, 24 Oct 2026 23:15:59 +0000
Message-ID: <578303.c6390768418@nixpkgs.nixlore.dev>
In-Reply-To: <578303@nixpkgs.nixlore.dev>
References: <578303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578303#issuecomment-6390768418
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 578303`
Commit: [`3b7321621e65c2c5146a74dc66c27f677849bb21`](https://github.com/NixOS/nixpkgs/commit/3b7321621e65c2c5146a74dc66c27f677849bb21) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/3b7321621e65c2c5146a74dc66c27f677849bb21..pull/578303/head))
Merge: [`af3f8564bd8450beb73c8a2ee61dbc10d4be890e`](https://github.com/NixOS/nixpkgs/commit/af3f8564bd8450beb73c8a2ee61dbc10d4be890e)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/40140863443/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/bafcfd8sa789fbdff2p4q3517hh8vsbz-soundcraft-0.12.1
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/j4w4ywq9vgwh7pmbcdzxcqq8wl7rq69a-soundcraft-0.12.1
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- soundcraft

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- soundcraft
