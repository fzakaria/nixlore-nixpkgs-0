From: "pineapplehunter" <pineapplehunter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] super-productivity: 16.3.6 -> 16.4.1
Date: Sat, 29 Nov 2025 20:46:47 +0000
Message-ID: <466180.c3591928692@nixpkgs.nixlore.dev>
In-Reply-To: <466180@nixpkgs.nixlore.dev>
References: <466180@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466180#issuecomment-3591928692
X-GitHub-Login: pineapplehunter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 466180`
Commit: [`eecf769052b2f979f04845d362188b63dd65edf1`](https://github.com/NixOS/nixpkgs/commit/eecf769052b2f979f04845d362188b63dd65edf1) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/eecf769052b2f979f04845d362188b63dd65edf1..pull/466180/head))
Merge: [`7aa0e36d6bd7256e3d3529efd55f574816cd7bdc`](https://github.com/NixOS/nixpkgs/commit/7aa0e36d6bd7256e3d3529efd55f574816cd7bdc)

Logs: https://github.com/pineapplehunter/nixpkgs-review-gha/actions/runs/19788387531

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-466180-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.s.ihavenojob.work/shogo' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  shogo:R9ZWo9iGw8E0X6G24R7XLPH0UeE3VZ/WFi2+D0Kmud4=
  ' \
  /nix/store/cxmgn1yi8yh875iygrij81j3z6ibab6d-super-productivity-16.4.1
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-466180-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.s.ihavenojob.work/shogo' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  shogo:R9ZWo9iGw8E0X6G24R7XLPH0UeE3VZ/WFi2+D0Kmud4=
  ' \
  /nix/store/3xpj6nrnih50ck7kb3cb1fbd0sw483ic-super-productivity-16.4.1
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- super-productivity

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- super-productivity

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- super-productivity

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- super-productivity
