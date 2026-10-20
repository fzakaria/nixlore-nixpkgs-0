From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nextcloud-talk-desktop: 2.3.2 -> 2.3.3
Date: Tue, 20 Oct 2026 02:03:39 +0000
Message-ID: <575197.c6281615904@nixpkgs.nixlore.dev>
In-Reply-To: <575197@nixpkgs.nixlore.dev>
References: <575197@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575197#issuecomment-6281615904
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`549b733`](https://github.com/Defelo/nixpkgs-review-gha/commit/549b73320b214df7a1899e17a73e651bd3f003ef))

Command: `nixpkgs-review pr 575197`
Commit: [`a183a6e62e5dea2ffa7efff9b2f440aa1edb17c4`](https://github.com/NixOS/nixpkgs/commit/a183a6e62e5dea2ffa7efff9b2f440aa1edb17c4) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/a183a6e62e5dea2ffa7efff9b2f440aa1edb17c4..pull/575197/head))
Merge: [`68cd8504dbb95837a722cfef917c35576fc828a2`](https://github.com/NixOS/nixpkgs/commit/68cd8504dbb95837a722cfef917c35576fc828a2)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39356360340/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/7s5g20hfx7zmynn4g8265x4xw1660nsk-nextcloud-talk-desktop-2.3.3
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/y53wbc09qmpgbsxjfwlwlpd5s7xf5iqv-nextcloud-talk-desktop-2.3.3
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- nextcloud-talk-desktop

---
### `aarch64-linux`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- nextcloud-talk-desktop
