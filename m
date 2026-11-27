From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xtermcontrol: 3.11 -> 3.12
Date: Fri, 27 Nov 2026 10:29:20 +0000
Message-ID: <593985.c7215943782@nixpkgs.nixlore.dev>
In-Reply-To: <593985@nixpkgs.nixlore.dev>
References: <593985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593985#issuecomment-7215943782
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 593985`
Commit: [`87f7e6e490768e43484c41144c05852262ab0a43`](https://github.com/NixOS/nixpkgs/commit/87f7e6e490768e43484c41144c05852262ab0a43) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/87f7e6e490768e43484c41144c05852262ab0a43..pull/593985/head))
Merge: [`62394914ff8f02a01e89b04fcaf9d3e0b8742cfb`](https://github.com/NixOS/nixpkgs/commit/62394914ff8f02a01e89b04fcaf9d3e0b8742cfb)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/45981198274/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/pyfi1hbrm87a7aarl03j2n0p4wm7qhk6-xtermcontrol-3.12
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/gcv13cv18mcqgfa0azc0bvxnfz2hyz0b-xtermcontrol-3.12
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/nxcf5kjc6nknkgiy3fbpwbb0q4frfib7-xtermcontrol-3.12
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- xtermcontrol

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- xtermcontrol

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- xtermcontrol
