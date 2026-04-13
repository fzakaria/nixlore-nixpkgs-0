From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] duat: 0.7.7 -> 0.10.0
Date: Mon, 13 Apr 2026 05:32:08 +0000
Message-ID: <509457.c4234069590@nixpkgs.nixlore.dev>
In-Reply-To: <509457@nixpkgs.nixlore.dev>
References: <509457@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509457#issuecomment-4234069590
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 509457`
Commit: [`73eb4f12b7843469ada3df3952093443f790ee0c`](https://github.com/NixOS/nixpkgs/commit/73eb4f12b7843469ada3df3952093443f790ee0c) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/73eb4f12b7843469ada3df3952093443f790ee0c..pull/509457/head))
Merge: [`2bf2fe4935714cb4ff3e73f4c6c6b4edea1a9589`](https://github.com/NixOS/nixpkgs/commit/2bf2fe4935714cb4ff3e73f4c6c6b4edea1a9589)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/24326978903

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-509457-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/j4kzqzxw1wja130803kkix9ybklpv1x2-duat-0.10.0
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-509457-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/nqcqwq77hbrjp1kn2kzrn45pfxjkyj2f-duat-0.10.0
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-509457-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/z081d19ylfsfan8qsqnxc1fzzb203gw6-duat-0.10.0
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-509457-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/p9h1yxj8wf4yy4rr0q93l3ldypq0117r-duat-0.10.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- duat

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- duat

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- duat

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- duat
