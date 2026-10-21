From: "mtul0729" <mtul0729@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fcitx5-vinput: init at 2.4.2
Date: Wed, 21 Oct 2026 13:45:50 +0000
Message-ID: <576811.c6317648838@nixpkgs.nixlore.dev>
In-Reply-To: <576811@nixpkgs.nixlore.dev>
References: <576811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576811#issuecomment-6317648838
X-GitHub-Login: mtul0729
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`710407f`](https://github.com/Defelo/nixpkgs-review-gha/commit/710407fbaaed51d3233a28a8358434bad7e60d43))

Command: `nixpkgs-review pr 576811`
Commit: [`667214251565011aafa901070edcd1c348f70cad`](https://github.com/NixOS/nixpkgs/commit/667214251565011aafa901070edcd1c348f70cad) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/667214251565011aafa901070edcd1c348f70cad..pull/576811/head))
Merge: [`c63555bdc0ab6c2dfa4871eae38a0edb82c4b7b3`](https://github.com/NixOS/nixpkgs/commit/c63555bdc0ab6c2dfa4871eae38a0edb82c4b7b3)

Logs: https://github.com/mtul0729/nixpkgs-review-gha/actions/runs/39606575619/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://mtul.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    mtul.cachix.org-1:WEuapLtfyNPLkcCbwQh3jLxVwEwQNcDXhru9lbuhDlo=
  ' \
  /nix/store/qa889wscsr3zqi02w7jp0ksb7xsxapy8-fcitx5-vinput-2.4.2
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://mtul.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    mtul.cachix.org-1:WEuapLtfyNPLkcCbwQh3jLxVwEwQNcDXhru9lbuhDlo=
  ' \
  /nix/store/rq52bfzsmnk6naz8y1v00r8h3p325ivs-fcitx5-vinput-2.4.2
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- fcitx5-vinput

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- fcitx5-vinput
