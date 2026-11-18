From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] home-assistant-custom-lovelace-modules.tankerkoenig-card: 1.9.3 -> 1.9.5
Date: Wed, 18 Nov 2026 21:15:41 +0000
Message-ID: <589663.c6991864056@nixpkgs.nixlore.dev>
In-Reply-To: <589663@nixpkgs.nixlore.dev>
References: <589663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589663#issuecomment-6991864056
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b235b9e`](https://github.com/Defelo/nixpkgs-review-gha/commit/b235b9e4da123d6dafc1fa91a2ff039ff900e49d))

Command: `nixpkgs-review pr 589663`
Commit: [`5a272bfa41e49050158242705be088427919bbca`](https://github.com/NixOS/nixpkgs/commit/5a272bfa41e49050158242705be088427919bbca) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/5a272bfa41e49050158242705be088427919bbca..pull/589663/head))
Merge: [`a0d77306fa7c34a451a153b8a304cd356955e826`](https://github.com/NixOS/nixpkgs/commit/a0d77306fa7c34a451a153b8a304cd356955e826)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/44398251256/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/w3sl92sdwk0vc07k4bxwzbgxal9ixliq-tankerkoenig-card-1.9.5
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/w4xqxb4k3rww01zzqhch2p56yg03q1aj-tankerkoenig-card-1.9.5
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/srzh09jgnwfcfr40alpjznwg81i702zl-tankerkoenig-card-1.9.5
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- home-assistant-custom-lovelace-modules.tankerkoenig-card

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- home-assistant-custom-lovelace-modules.tankerkoenig-card

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- home-assistant-custom-lovelace-modules.tankerkoenig-card
