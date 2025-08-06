From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] blink-qt: init at 6.0.4
Date: Wed, 06 Aug 2025 01:50:08 +0000
Message-ID: <431321.c3157152687@nixpkgs.nixlore.dev>
In-Reply-To: <431321@nixpkgs.nixlore.dev>
References: <431321@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431321#issuecomment-3157152687
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 431321`

Logs: https://github.com/ethancedwards8/nixpkgs-review-gha/actions/runs/16765409762

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-431321-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://ethancedwards8.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  ethancedwards8.cachix.org-1:YMasjqyFnDreRQ9GXmnPIshT3tYyFHE2lUiNhbyIxOc=
  ' \
  /nix/store/lvikjssxzr5jrvvljfn557kp6k4plc2d-blink-qt-6.0.4 \
  /nix/store/bjnnb2w52l4jhacy8w2ps402fnvslpk5-blink-qt-6.0.4-dist
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- blink-qt
- blink-qt.dist

---
### `aarch64-linux`
:white_check_mark: *No rebuilds*

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
