From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cloudflare-ddns: init at 2.0
Date: Thu, 14 Aug 2025 06:53:55 +0000
Message-ID: <433367.c3187180099@nixpkgs.nixlore.dev>
In-Reply-To: <433367@nixpkgs.nixlore.dev>
References: <433367@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433367#issuecomment-3187180099
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 433367`

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/16956924974

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-433367-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/yhdpx6386q1d4c55119w0fhmslrj4c84-cloudflare-ddns-2.0
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-433367-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/5k8k1fyagz9km0cbgj1mv3phssp8qcz6-cloudflare-ddns-2.0
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-433367-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/x440d5ly0icrmaqdqcc0r67ll48ik885-cloudflare-ddns-2.0
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-433367-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/qyjfq3z88pvaxfd2lwjcbh4jjg4p1nz3-cloudflare-ddns-2.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- cloudflare-ddns

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- cloudflare-ddns

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- cloudflare-ddns

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- cloudflare-ddns
