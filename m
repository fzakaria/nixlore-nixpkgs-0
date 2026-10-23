From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tmuxPlugins.session-wizard: 1.4.0 -> 1.6.2
Date: Fri, 23 Oct 2026 19:33:10 +0000
Message-ID: <541419.c6373128680@nixpkgs.nixlore.dev>
In-Reply-To: <541419@nixpkgs.nixlore.dev>
References: <541419@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541419#issuecomment-6373128680
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 541419`
Commit: [`2796c19929be39585b0edfa91f5652626f34365c`](https://github.com/NixOS/nixpkgs/commit/2796c19929be39585b0edfa91f5652626f34365c) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/2796c19929be39585b0edfa91f5652626f34365c..pull/541419/head))
Merge: [`4a33ce04737b6c11049e6b120b1de1173771311e`](https://github.com/NixOS/nixpkgs/commit/4a33ce04737b6c11049e6b120b1de1173771311e)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/40010390264/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/2k406gm1537qsx0gysn9hk3m92z3c40a-tmuxplugin-session-wizard-1.6.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/f0da6wmzcy9bg6b7i27j25lb5723gp6h-tmuxplugin-session-wizard-1.6.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/hz2xl2wd453q6xilj04mn3xm6zayca15-tmuxplugin-session-wizard-1.6.0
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
