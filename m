From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] katawa-shoujo-re-engineered: 2.0.5-unstable-2026-11-28 -> 2.0.5
Date: Mon, 30 Nov 2026 20:01:18 +0000
Message-ID: <595693.c7290284718@nixpkgs.nixlore.dev>
In-Reply-To: <595693@nixpkgs.nixlore.dev>
References: <595693@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595693#issuecomment-7290284718
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 595693`
Commit: [`7e086bf6f696e5072431f52e652d32c21c358fd7`](https://github.com/NixOS/nixpkgs/commit/7e086bf6f696e5072431f52e652d32c21c358fd7) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/7e086bf6f696e5072431f52e652d32c21c358fd7..pull/595693/head))
Merge: [`26401b51b99dad06708baa2e75b459179e41c2a2`](https://github.com/NixOS/nixpkgs/commit/26401b51b99dad06708baa2e75b459179e41c2a2)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/46499235279/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/m2nvm1bpq6lwx8nnq44lbi22rirw0wxf-katawa-shoujo-re-engineered-2.0.5
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/lmpa9k32p4wbfj5lh5ykv13s3rql0lrh-katawa-shoujo-re-engineered-2.0.5
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/0fssrf1ywfykq479i96d8z23wiz0mfad-katawa-shoujo-re-engineered-2.0.5
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- katawa-shoujo-re-engineered

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- katawa-shoujo-re-engineered

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- katawa-shoujo-re-engineered
