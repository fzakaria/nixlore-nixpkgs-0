From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vuetorrent: 2.35.0 -> 2.37.0
Date: Wed, 21 Oct 2026 05:07:28 +0000
Message-ID: <570843.c6308531666@nixpkgs.nixlore.dev>
In-Reply-To: <570843@nixpkgs.nixlore.dev>
References: <570843@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570843#issuecomment-6308531666
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`93f858e`](https://github.com/Defelo/nixpkgs-review-gha/commit/93f858e2278ab923d9f715ea7bca9cd2f5ec0cac))

Command: `nixpkgs-review pr 570843`
Commit: [`d416616f2d7e4b633ce27e913da07c125451d511`](https://github.com/NixOS/nixpkgs/commit/d416616f2d7e4b633ce27e913da07c125451d511) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/d416616f2d7e4b633ce27e913da07c125451d511..pull/570843/head))
Merge: [`bf1701ec285c4322ef48d42af225b640711f2a2f`](https://github.com/NixOS/nixpkgs/commit/bf1701ec285c4322ef48d42af225b640711f2a2f)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39547072436/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/4da2c83z8vw2rdlls36n316xyailj9ya-vuetorrent-2.36.1
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/as22zrcf8lh7fb9ilgxj4p2y4byhpv0s-vuetorrent-2.36.1
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/vq6hzi6sipn3kk43phb4v1868ryjnd7p-vuetorrent-2.36.1
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- vuetorrent

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- vuetorrent

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- vuetorrent
