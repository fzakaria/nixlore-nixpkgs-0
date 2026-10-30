From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tmuxPlugins.tmux-nova: 1.2.0 -> 1.2.1
Date: Fri, 30 Oct 2026 23:55:21 +0000
Message-ID: <535656.c6536080329@nixpkgs.nixlore.dev>
In-Reply-To: <535656@nixpkgs.nixlore.dev>
References: <535656@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535656#issuecomment-6536080329
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 535656 --eval local`
Commit: [`5283ebcd447d1b838ccd18363a07fbba3e29efe7`](https://github.com/NixOS/nixpkgs/commit/5283ebcd447d1b838ccd18363a07fbba3e29efe7) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/5283ebcd447d1b838ccd18363a07fbba3e29efe7..pull/535656/head))
Merge: [`b9a3f9d613355e1074c9ae56183225acb12957e4`](https://github.com/NixOS/nixpkgs/commit/b9a3f9d613355e1074c9ae56183225acb12957e4)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41144323670/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/3q504ndn17xjz002mclkp2cpckpn1b6m-tmuxplugin-tmux-nova-1.2.1
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/651032930pi14a721j09jvqq64m14xa2-tmuxplugin-tmux-nova-1.2.1
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/1l20q073cap32wpk34hxllqpiga0zqh3-tmuxplugin-tmux-nova-1.2.1
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- tmuxPlugins.tmux-nova

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- tmuxPlugins.tmux-nova

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- tmuxPlugins.tmux-nova
