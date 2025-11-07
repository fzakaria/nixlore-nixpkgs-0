From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] notchbar: init at 0.0.3.2
Date: Fri, 07 Nov 2025 21:15:10 +0000
Message-ID: <459570.c3505002815@nixpkgs.nixlore.dev>
In-Reply-To: <459570@nixpkgs.nixlore.dev>
References: <459570@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459570#issuecomment-3505002815
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 459570`
Commit: [`f2c10d2b6ccbe5b253d01f545efce64e8696a808`](https://github.com/NixOS/nixpkgs/commit/f2c10d2b6ccbe5b253d01f545efce64e8696a808) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/f2c10d2b6ccbe5b253d01f545efce64e8696a808..pull/459570/head))
Merge: [`10bc78a2afa4b0dc1b71311f184c99633c9ad860`](https://github.com/NixOS/nixpkgs/commit/10bc78a2afa4b0dc1b71311f184c99633c9ad860)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/19181234078

Download packages from cache:

- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-459570-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/9hgb5xg38rs20f3jhwxyq4rpzm9in32q-notchbar-0.0.3.2
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-459570-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/cgsqrhkjk0lm4a82xgimn821mzzlq0lb-notchbar-0.0.3.2
```
---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- notchbar

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- notchbar
