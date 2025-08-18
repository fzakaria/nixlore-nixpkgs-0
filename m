From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] doxx: init at 0-unstable-2025-08-18
Date: Mon, 18 Aug 2025 02:46:04 +0000
Message-ID: <434616.c3194924923@nixpkgs.nixlore.dev>
In-Reply-To: <434616@nixpkgs.nixlore.dev>
References: <434616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434616#issuecomment-3194924923
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 434616`

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/17029448131

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-434616-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/bsnzzaq2z9r26arhgnvn6v2h9g053vkg-doxx-0-unstable-2025-08-18
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-434616-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/gvr6bam8agvmx7wn0snikpzbxq66fnfz-doxx-0-unstable-2025-08-18
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-434616-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/cavjy7g5kbd1m64jqflgbf18h7pwplga-doxx-0-unstable-2025-08-18
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-434616-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/4d1z6ckgxw2nyyfx4wxg33v3pqgn8v65-doxx-0-unstable-2025-08-18
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- doxx

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- doxx

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- doxx

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- doxx
