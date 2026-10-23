From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gmetronome: 0.4.2 -> 0.5.1
Date: Fri, 23 Oct 2026 11:33:36 +0000
Message-ID: <552831.c6363925423@nixpkgs.nixlore.dev>
In-Reply-To: <552831@nixpkgs.nixlore.dev>
References: <552831@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552831#issuecomment-6363925423
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 552831`
Commit: [`dcc70b9931251eb6431de944709d22c5e9658608`](https://github.com/NixOS/nixpkgs/commit/dcc70b9931251eb6431de944709d22c5e9658608) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/dcc70b9931251eb6431de944709d22c5e9658608..pull/552831/head))
Merge: [`1ea53903aa40b5fc8eb24bd6bce8e7be68b912e6`](https://github.com/NixOS/nixpkgs/commit/1ea53903aa40b5fc8eb24bd6bce8e7be68b912e6)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39944459459/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/dzvv7qndqb99vyjrcb73sa38rf12s490-gmetronome-0.5.1
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/vpamiqwg8jny86l63xykzvjalv8pm2sg-gmetronome-0.5.1
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- gmetronome

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- gmetronome

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
