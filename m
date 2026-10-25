From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tmuxPlugins.catppuccin: 2.1.3 -> 2.3.2
Date: Sun, 25 Oct 2026 11:35:34 +0000
Message-ID: <537991.c6397125532@nixpkgs.nixlore.dev>
In-Reply-To: <537991@nixpkgs.nixlore.dev>
References: <537991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537991#issuecomment-6397125532
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 537991`
Commit: [`fd7cf1ffabf554f8fb1d1ffe67a2f164ab3389fe`](https://github.com/NixOS/nixpkgs/commit/fd7cf1ffabf554f8fb1d1ffe67a2f164ab3389fe) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/fd7cf1ffabf554f8fb1d1ffe67a2f164ab3389fe..pull/537991/head))
Merge: [`8ce05fd903e844ccdcc668c0adfc4a5411c714a7`](https://github.com/NixOS/nixpkgs/commit/8ce05fd903e844ccdcc668c0adfc4a5411c714a7)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/40188100662/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/4n7aasc820m6hbhdymgi37h5h756smz8-tmuxplugin-catppuccin-2.3.2
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/c6z8293rlhig04qhxqdq7h9k2szjmy6y-tmuxplugin-catppuccin-2.3.2
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/vhn68sm0d4xqh4hs05scbnyxcrppv60n-tmuxplugin-catppuccin-2.3.2
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- tmuxPlugins.catppuccin

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- tmuxPlugins.catppuccin

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- tmuxPlugins.catppuccin
