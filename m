From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] plasticscm-client-gui-unwrapped: 11.0.16.9791 -> 11.0.16.9843, plasticscm-client-core-unwrapped: 11.0.16.9791 -> 11.0.16.9843, plasticscm-theme: 11.0.16.9791 -> 11.0.16.9843
Date: Wed, 07 Jan 2026 00:31:08 +0000
Message-ID: <477013.c3716841882@nixpkgs.nixlore.dev>
In-Reply-To: <477013@nixpkgs.nixlore.dev>
References: <477013@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477013#issuecomment-3716841882
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 477013`
Commit: [`4844eceaa84d5d5e99aa377e68381b82016fcfa3`](https://github.com/NixOS/nixpkgs/commit/4844eceaa84d5d5e99aa377e68381b82016fcfa3) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/4844eceaa84d5d5e99aa377e68381b82016fcfa3..pull/477013/head))
Merge: [`3d47c8d2c5c6031a8712c9402bf339b3992ebba8`](https://github.com/NixOS/nixpkgs/commit/3d47c8d2c5c6031a8712c9402bf339b3992ebba8)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/20766478066

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-477013-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/2449fmv3x7mc19bb1zxdh0apnfp5c83n-plasticscm-client-complete-11.0.16.9843 \
  /nix/store/7viib1s2s903ww4ipkh4cpd0ywp83q31-plasticscm-client-core-unwrapped-11.0.16.9843 \
  /nix/store/d6y443jbsapqk67dp6xf18k4k2f2mh24-plasticscm-client-core-11.0.16.9843 \
  /nix/store/ia0ddqz7fn7h4h7bqkyxvwd7x73dr38a-plasticscm-client-gui-unwrapped-11.0.16.9843 \
  /nix/store/40hawjk22wvgdids43l3m5xmyn342pca-plasticscm-client-gui-11.0.16.9843 \
  /nix/store/inn5fpk0a6rvhpxmv6czs6ny3vgqvc2b-plasticscm-theme-11.0.16.9843
```
---
### `x86_64-linux`

  :white_check_mark: 6 packages built:

- plasticscm-client-complete
- plasticscm-client-core
- plasticscm-client-core-unwrapped
- plasticscm-client-gui
- plasticscm-client-gui-unwrapped
- plasticscm-theme

---
### `aarch64-linux`
:white_check_mark: *No rebuilds*
