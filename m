From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.raspyrfm-client: init at 1.2.8
Date: Mon, 18 Aug 2025 03:13:18 +0000
Message-ID: <434618.c3194964375@nixpkgs.nixlore.dev>
In-Reply-To: <434618@nixpkgs.nixlore.dev>
References: <434618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434618#issuecomment-3194964375
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 434618`

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/17029889037

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-434618-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/pw5b1rc4fhm6js5whc2pak3db0p69a9j-python3.12-raspyrfm-client-1.2.8 \
  /nix/store/lm86srklc3ls5pzn34fmilh2dfy9jzv7-python3.12-raspyrfm-client-1.2.8-dist \
  /nix/store/p65d7rhnwxia4acac94rzs9mhvfndb16-python3.13-raspyrfm-client-1.2.8 \
  /nix/store/n5511hivr5wfbra1r0341awnixqqhcgi-python3.13-raspyrfm-client-1.2.8-dist
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-434618-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/bvxkmn53vbkdq7xm9kpicnmmg4s6mmd2-python3.12-raspyrfm-client-1.2.8 \
  /nix/store/8cmp55bxlji97mk8nykzlfa0l3yyg9af-python3.12-raspyrfm-client-1.2.8-dist \
  /nix/store/ah1cfbda11myxwcmiamz4vx5zb5k4j1a-python3.13-raspyrfm-client-1.2.8 \
  /nix/store/14126iy2cvh9lawaxmwsp8f0jw0v7abp-python3.13-raspyrfm-client-1.2.8-dist
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-434618-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/kwq8ahifplfkwldh0x4f0mc3kwcrxzxq-python3.12-raspyrfm-client-1.2.8 \
  /nix/store/npx519xg776c3g8vbcd5w8s6z5l117hr-python3.12-raspyrfm-client-1.2.8-dist \
  /nix/store/2cyr8hm7q9vykack9sg5cl3w51hxvrqa-python3.13-raspyrfm-client-1.2.8 \
  /nix/store/vhkwa5kkp5cwhf4vl7ld4xqy17faxhh0-python3.13-raspyrfm-client-1.2.8-dist
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-434618-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/kqggf5qa0ygxsvm7sc7xlsh40aam068z-python3.12-raspyrfm-client-1.2.8 \
  /nix/store/1i4fvlibngy4xi07q7fmm2jdgqvij5x1-python3.12-raspyrfm-client-1.2.8-dist \
  /nix/store/jcw6h0vp6qh8diarm9v6bl7qp5x4lzwr-python3.13-raspyrfm-client-1.2.8 \
  /nix/store/xg4qy2mgcvx08zi1wp4zahs51l94dckw-python3.13-raspyrfm-client-1.2.8-dist
```
---
### `x86_64-linux`

  :white_check_mark: 4 packages built:

- python312Packages.raspyrfm-client
- python312Packages.raspyrfm-client.dist
- python313Packages.raspyrfm-client
- python313Packages.raspyrfm-client.dist

---
### `aarch64-linux`

  :white_check_mark: 4 packages built:

- python312Packages.raspyrfm-client
- python312Packages.raspyrfm-client.dist
- python313Packages.raspyrfm-client
- python313Packages.raspyrfm-client.dist

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 4 packages built:

- python312Packages.raspyrfm-client
- python312Packages.raspyrfm-client.dist
- python313Packages.raspyrfm-client
- python313Packages.raspyrfm-client.dist

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 4 packages built:

- python312Packages.raspyrfm-client
- python312Packages.raspyrfm-client.dist
- python313Packages.raspyrfm-client
- python313Packages.raspyrfm-client.dist
