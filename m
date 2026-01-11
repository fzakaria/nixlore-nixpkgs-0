From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sway-audio-idle-inhibit: cleanup
Date: Sun, 11 Jan 2026 07:38:29 +0000
Message-ID: <478949.c3734180660@nixpkgs.nixlore.dev>
In-Reply-To: <478949@nixpkgs.nixlore.dev>
References: <478949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478949#issuecomment-3734180660
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 478949`
Commit: [`4df4eb65bfde4ba1c22974bc73b734195ea66890`](https://github.com/NixOS/nixpkgs/commit/4df4eb65bfde4ba1c22974bc73b734195ea66890) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/4df4eb65bfde4ba1c22974bc73b734195ea66890..pull/478949/head))
Merge: [`a92a52a916c83147a9872cb9ae73f0faee1657a6`](https://github.com/NixOS/nixpkgs/commit/a92a52a916c83147a9872cb9ae73f0faee1657a6)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/20891583532

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-478949-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/5nbrbxcbgxjrj78y0l6i19lllv05331g-sway-audio-idle-inhibit-0.2.0
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-478949-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/q6cbxi48v8fbnvdsdk0a78jcab253nxr-sway-audio-idle-inhibit-0.2.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- sway-audio-idle-inhibit

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- sway-audio-idle-inhibit
