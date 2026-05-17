From: "tbutterbot" <tbutterbot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] blightmud: 5.3.1 -> 5.6.1
Date: Sun, 17 May 2026 06:00:50 +0000
Message-ID: <521154.c4469537167@nixpkgs.nixlore.dev>
In-Reply-To: <521154@nixpkgs.nixlore.dev>
References: <521154@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521154#issuecomment-4469537167
X-GitHub-Login: tbutterbot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 521154`
Commit: [`52dac84934608ca683bb3c0b8735f6760dfc26c2`](https://github.com/NixOS/nixpkgs/commit/52dac84934608ca683bb3c0b8735f6760dfc26c2) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/52dac84934608ca683bb3c0b8735f6760dfc26c2..pull/521154/head))
Merge: [`81fb9e726c52070216de5effa140c5cd242c3e24`](https://github.com/NixOS/nixpkgs/commit/81fb9e726c52070216de5effa140c5cd242c3e24)

Logs: https://github.com/tbutter/nixpkgs-review-gha/actions/runs/25982348516

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-521154-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/cq3ck9k83wapcl8nvi4xa8b6aad42jsf-blightmud-5.6.1 \
  /nix/store/v6hs5g2l4s4m6h7hl7l0bi3nb7l2h6w8-blightmud-5.6.1
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-521154-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/a0d12gm8y3rs9024kcy3xzmhs980fjzb-blightmud-5.6.1 \
  /nix/store/8qx7shvv4xm2x7m0framx1dbhdffv26n-blightmud-5.6.1
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-521154-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/zn4h6skf5fm5cfxvymfa45wy61q8kl9v-blightmud-5.6.1 \
  /nix/store/w4qg613jr5rf8nmv3fyhb2p3753x93b4-blightmud-5.6.1
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-521154-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/bvq55vdf659yibqwdbzgw2zw433ysrxz-blightmud-5.6.1 \
  /nix/store/cmx0k7frbs2n7xb5kch96hdxxzw8amii-blightmud-5.6.1
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- blightmud
- blightmud-tts

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- blightmud
- blightmud-tts

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 2 packages built:

- blightmud
- blightmud-tts

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 2 packages built:

- blightmud
- blightmud-tts
