From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cctv-viewer: init at 0.1.9-unstable-2025-06-13
Date: Thu, 14 Aug 2025 10:04:14 +0000
Message-ID: <433424.c3187877627@nixpkgs.nixlore.dev>
In-Reply-To: <433424@nixpkgs.nixlore.dev>
References: <433424@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433424#issuecomment-3187877627
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 433424`

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/16962042779

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-433424-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/ikk5lczfzzf5kls7wbzz4azf87hxiv05-cctv-viewer-0.1.9-unstable-2025-06-13
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-433424-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/cj38r4k0w57gmwvh4q1ggr3m959szk2h-cctv-viewer-0.1.9-unstable-2025-06-13
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- cctv-viewer

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- cctv-viewer

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
