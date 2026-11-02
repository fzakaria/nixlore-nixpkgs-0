From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tmuxPlugins.session-wizard: 1.4.0 -> 1.6.2
Date: Mon, 02 Nov 2026 10:19:04 +0000
Message-ID: <541419.c6574668206@nixpkgs.nixlore.dev>
In-Reply-To: <541419@nixpkgs.nixlore.dev>
References: <541419@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541419#issuecomment-6574668206
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 541419`
Commit: [`4df515aabe6f8ba61d12f0e0ec9962876d95fc8b`](https://github.com/NixOS/nixpkgs/commit/4df515aabe6f8ba61d12f0e0ec9962876d95fc8b) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/4df515aabe6f8ba61d12f0e0ec9962876d95fc8b..pull/541419/head))
Merge: [`4e3795e5c2fb234e0f1666c87b7ec9219f99a450`](https://github.com/NixOS/nixpkgs/commit/4e3795e5c2fb234e0f1666c87b7ec9219f99a450)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41426381743/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/q1wssvciv38ljba6ad1q7ca1khbf9h6a-tmuxplugin-session-wizard-1.6.2
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/0h1gd8dy10qdkcrpd7kpyjq9ipn1i73a-tmuxplugin-session-wizard-1.6.2
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/gkfjp2axfi1zbr765p3l7g1l7dcjfhvz-tmuxplugin-session-wizard-1.6.2
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- tmuxPlugins.session-wizard

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- tmuxPlugins.session-wizard

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- tmuxPlugins.session-wizard
