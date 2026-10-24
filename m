From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kde-rounded-corners: 0.10.0 -> 0.11.0
Date: Sat, 24 Oct 2026 23:50:31 +0000
Message-ID: <577620.c6391074794@nixpkgs.nixlore.dev>
In-Reply-To: <577620@nixpkgs.nixlore.dev>
References: <577620@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577620#issuecomment-6391074794
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 577620`
Commit: [`0ff856adba9e36a426a8fd5cd191d8742011fb0e`](https://github.com/NixOS/nixpkgs/commit/0ff856adba9e36a426a8fd5cd191d8742011fb0e) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/0ff856adba9e36a426a8fd5cd191d8742011fb0e..pull/577620/head))
Merge: [`fcfbc8ab55977cebc052080c0d7ffe46896804eb`](https://github.com/NixOS/nixpkgs/commit/fcfbc8ab55977cebc052080c0d7ffe46896804eb)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/40144078368/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/vxdwrigppp0k899agslskx7h8viq82b0-kde-rounded-corners-0.11.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/9ggwygcxdp3k4kyfmnj8sirxbx1afp5f-kde-rounded-corners-0.11.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- kde-rounded-corners

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- kde-rounded-corners
