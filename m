From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] networkmanager-l2tp: 1.52.0 -> 1.52.6
Date: Sun, 25 Oct 2026 05:58:22 +0000
Message-ID: <512792.c6394154375@nixpkgs.nixlore.dev>
In-Reply-To: <512792@nixpkgs.nixlore.dev>
References: <512792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512792#issuecomment-6394154375
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 512792`
Commit: [`abb471b06320000521e7433f608c2c635e28b448`](https://github.com/NixOS/nixpkgs/commit/abb471b06320000521e7433f608c2c635e28b448) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/abb471b06320000521e7433f608c2c635e28b448..pull/512792/head))
Merge: [`9186657b2957b3dc1491cc6b384eaa01e4b924c0`](https://github.com/NixOS/nixpkgs/commit/9186657b2957b3dc1491cc6b384eaa01e4b924c0)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/40167263865/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/hhb8a37ciscpqs5rlqlqp2s1bfvzw3fl-NetworkManager-l2tp-gnome-1.52.6
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/zsz03dk7cvhmiagxqzv9h2n1p45wnabj-NetworkManager-l2tp-gnome-1.52.6
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- networkmanager-l2tp

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- networkmanager-l2tp
