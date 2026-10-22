From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jitsi-meet-prosody: 1.0.9365 -> 1.0.9442
Date: Thu, 22 Oct 2026 04:11:35 +0000
Message-ID: <566067.c6332492653@nixpkgs.nixlore.dev>
In-Reply-To: <566067@nixpkgs.nixlore.dev>
References: <566067@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566067#issuecomment-6332492653
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`93f858e`](https://github.com/Defelo/nixpkgs-review-gha/commit/93f858e2278ab923d9f715ea7bca9cd2f5ec0cac))

Command: `nixpkgs-review pr 566067`
Commit: [`212cf8bb485a5c4761e83c31585c5860fc9f85e6`](https://github.com/NixOS/nixpkgs/commit/212cf8bb485a5c4761e83c31585c5860fc9f85e6) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/212cf8bb485a5c4761e83c31585c5860fc9f85e6..pull/566067/head))
Merge: [`d74cfb0ea5220200ed77ee113ae7ef18d26d4ac0`](https://github.com/NixOS/nixpkgs/commit/d74cfb0ea5220200ed77ee113ae7ef18d26d4ac0)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39720330126/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/7zd6jl4xyp22ki8sxm0ghzhs2mhwig3s-jitsi-meet-prosody-1.0.9442
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/6y54630rl6k755fh8isvfvyi72glchqa-jitsi-meet-prosody-1.0.9442
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- jitsi-meet-prosody

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- jitsi-meet-prosody

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
