From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] home-assistant-custom-components.tibber_local: 2026.10.7 -> 2026.11.0
Date: Sat, 07 Nov 2026 07:13:06 +0000
Message-ID: <583931.c6703783419@nixpkgs.nixlore.dev>
In-Reply-To: <583931@nixpkgs.nixlore.dev>
References: <583931@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583931#issuecomment-6703783419
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`fc5210b`](https://github.com/Defelo/nixpkgs-review-gha/commit/fc5210b67d9381cd3b3dd1e3adb34d9e758fd7e2))

Command: `nixpkgs-review pr 583931`
Commit: [`89aa55863b4847bd5d1b979b9c9c67c8a57e1899`](https://github.com/NixOS/nixpkgs/commit/89aa55863b4847bd5d1b979b9c9c67c8a57e1899) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/89aa55863b4847bd5d1b979b9c9c67c8a57e1899..pull/583931/head))
Merge: [`9b9cf566a1f427229ec1807a4696ece6aba18291`](https://github.com/NixOS/nixpkgs/commit/9b9cf566a1f427229ec1807a4696ece6aba18291)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/42350189278/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/x05zc0f88wgflrps2ppw182gqrsga5mv-python3.14-marq24-tibber_local-2026.11.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/vmjgx6yhr83k9ym323rlwrqk665ks9q8-python3.14-marq24-tibber_local-2026.11.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- home-assistant-custom-components.tibber_local

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- home-assistant-custom-components.tibber_local
