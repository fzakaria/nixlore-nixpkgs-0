From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] iosevka: 34.9.0 -> 34.9.1
Date: Sun, 25 Oct 2026 07:39:28 +0000
Message-ID: <578504.c6394975700@nixpkgs.nixlore.dev>
In-Reply-To: <578504@nixpkgs.nixlore.dev>
References: <578504@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578504#issuecomment-6394975700
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 578504`
Commit: [`7b68d9317a00543a1bf6b36e9110781cea90dfee`](https://github.com/NixOS/nixpkgs/commit/7b68d9317a00543a1bf6b36e9110781cea90dfee) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/7b68d9317a00543a1bf6b36e9110781cea90dfee..pull/578504/head))
Merge: [`8101b55fc30ee7299ec3868fed62d3aa0f16b5bb`](https://github.com/NixOS/nixpkgs/commit/8101b55fc30ee7299ec3868fed62d3aa0f16b5bb)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/40169573086/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/8d91scx4pargyd780b1vjr3vj1xyh3l7-Iosevka-34.9.1
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/0rfq9rhb4bzg30hq3rqxwc0pv584jm3n-Iosevka-34.9.1
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/wl8qac05imdzkki6zd8p1ci2dnxzg6pd-Iosevka-34.9.1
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
