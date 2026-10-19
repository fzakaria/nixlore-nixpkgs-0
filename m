From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wayland-bongocat: 2.0.2 -> 2.1.0
Date: Mon, 19 Oct 2026 09:35:11 +0000
Message-ID: <575848.c6264169626@nixpkgs.nixlore.dev>
In-Reply-To: <575848@nixpkgs.nixlore.dev>
References: <575848@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575848#issuecomment-6264169626
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`44e9141`](https://github.com/Defelo/nixpkgs-review-gha/commit/44e9141401fc5b2a28c73f9478bc574f96e4efc8))

Command: `nixpkgs-review pr 575848`
Commit: [`843f445c84b9a6e82adad25a5eb26cd4130188d9`](https://github.com/NixOS/nixpkgs/commit/843f445c84b9a6e82adad25a5eb26cd4130188d9) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/843f445c84b9a6e82adad25a5eb26cd4130188d9..pull/575848/head))
Merge: [`6c41a50ed43535d520c4332fa26a2f8f4ba3c278`](https://github.com/NixOS/nixpkgs/commit/6c41a50ed43535d520c4332fa26a2f8f4ba3c278)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39230645570/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/ras45iv83rzl95dzbbwq0a1hpd4dld7s-wayland-bongocat-2.1.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/sr5402gabkwb5cvcb6lbrwfpx2kiwpb1-wayland-bongocat-2.1.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- wayland-bongocat

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- wayland-bongocat

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
