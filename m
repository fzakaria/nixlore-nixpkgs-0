From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kratix: init at 0.7.0
Date: Sun, 17 Aug 2025 21:15:14 +0000
Message-ID: <434305.c3194656200@nixpkgs.nixlore.dev>
In-Reply-To: <434305@nixpkgs.nixlore.dev>
References: <434305@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434305#issuecomment-3194656200
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 434305`

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/17025828843

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-434305-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/6qfpg48w4c6d270qkyqr74825zs5jlq1-kratix-cli-0.7.0
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-434305-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/qs0161pkrjivrirn6971hlv6n59qlwwq-kratix-cli-0.7.0
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-434305-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/3ahwrbmic4aq4p99lvgbvqqm2cgh5fll-kratix-cli-0.7.0
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-434305-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/b7kwikz0qk8qg6id46qi8k7pf40535vm-kratix-cli-0.7.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- kratix

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- kratix

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- kratix

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- kratix
