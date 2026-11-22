From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nextcloud-talk-desktop: 2.3.3 -> 2.3.5
Date: Sun, 22 Nov 2026 19:55:55 +0000
Message-ID: <591810.c7084793640@nixpkgs.nixlore.dev>
In-Reply-To: <591810@nixpkgs.nixlore.dev>
References: <591810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591810#issuecomment-7084793640
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 591810`
Commit: [`9d4498d3f2a9a58a248bb06b22de111cfdb5a16f`](https://github.com/NixOS/nixpkgs/commit/9d4498d3f2a9a58a248bb06b22de111cfdb5a16f) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/9d4498d3f2a9a58a248bb06b22de111cfdb5a16f..pull/591810/head))
Merge: [`5a08d53a11271a2b50a02f4b9aa0e6e684e59461`](https://github.com/NixOS/nixpkgs/commit/5a08d53a11271a2b50a02f4b9aa0e6e684e59461)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/45063085951/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/f7f66qypzlwqbshzwka9h67mac4yjmfa-nextcloud-talk-desktop-2.3.5
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/vvzfmggfjmp7yibpv8k0j4n57z0rv8x0-nextcloud-talk-desktop-2.3.5
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- nextcloud-talk-desktop

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- nextcloud-talk-desktop
