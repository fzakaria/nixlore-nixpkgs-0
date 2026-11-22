From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] home-assistant-custom-components.midea-air-appliances-lan: 0.9.7 -> 0.9.8
Date: Sun, 22 Nov 2026 08:09:01 +0000
Message-ID: <591585.c7076339221@nixpkgs.nixlore.dev>
In-Reply-To: <591585@nixpkgs.nixlore.dev>
References: <591585@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591585#issuecomment-7076339221
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 591585`
Commit: [`24fc391b24caa5eb30b08217f5ecf9b40368e86e`](https://github.com/NixOS/nixpkgs/commit/24fc391b24caa5eb30b08217f5ecf9b40368e86e) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/24fc391b24caa5eb30b08217f5ecf9b40368e86e..pull/591585/head))
Merge: [`953913eec77b5acf93dc0285d928abe04ae80365`](https://github.com/NixOS/nixpkgs/commit/953913eec77b5acf93dc0285d928abe04ae80365)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/45000784510/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/dsjkww4zpp2qrl7q6l7jwbnm1n6fdn53-python3.14-nbogojevic-midea_dehumidifier_lan-0.9.8
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/g32piczpal7n9795wvpgsmyrdx7z1b3w-python3.14-nbogojevic-midea_dehumidifier_lan-0.9.8
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- home-assistant-custom-components.midea-air-appliances-lan

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- home-assistant-custom-components.midea-air-appliances-lan
