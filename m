From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] home-assistant-custom-lovelace-modules.flightradar24: 2.6.0 -> 2.7.0
Date: Mon, 30 Nov 2026 19:38:13 +0000
Message-ID: <595711.c7289708433@nixpkgs.nixlore.dev>
In-Reply-To: <595711@nixpkgs.nixlore.dev>
References: <595711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595711#issuecomment-7289708433
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 595711`
Commit: [`dc74a62c081aff401bee534d1112854dcf030538`](https://github.com/NixOS/nixpkgs/commit/dc74a62c081aff401bee534d1112854dcf030538) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/dc74a62c081aff401bee534d1112854dcf030538..pull/595711/head))
Merge: [`fb60c188a06dad055f503ea6edebdc77ec385902`](https://github.com/NixOS/nixpkgs/commit/fb60c188a06dad055f503ea6edebdc77ec385902)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/46496920777/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/nr1nmszagvbmgk9p7jzk1b6v0mg52zq7-python3.14-AlexandrErohin-flightradar24-2.7.0 \
  /nix/store/yhpb2jrapy3vd5xjdrrgyjrs6drjpagh-AlexandrErohin-flightradar24-2.7.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/jwhh19bx6v3r3p8a0kknkyhhma5vd3kk-python3.14-AlexandrErohin-flightradar24-2.7.0 \
  /nix/store/w7hhih3dfzdkrr7lbdicjl9376zf349z-AlexandrErohin-flightradar24-2.7.0
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- home-assistant-custom-lovelace-modules.flightradar24
- home-assistant-custom-components.flightradar24

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- home-assistant-custom-lovelace-modules.flightradar24
- home-assistant-custom-components.flightradar24
