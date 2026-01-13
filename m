From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zelbar: init at 1.2.0
Date: Tue, 13 Jan 2026 08:58:38 +0000
Message-ID: <472969.c3742982334@nixpkgs.nixlore.dev>
In-Reply-To: <472969@nixpkgs.nixlore.dev>
References: <472969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472969#issuecomment-3742982334
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 472969`
Commit: [`fb9716b40f3f21336e711f4547665e0bd4c06d0f`](https://github.com/NixOS/nixpkgs/commit/fb9716b40f3f21336e711f4547665e0bd4c06d0f) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/fb9716b40f3f21336e711f4547665e0bd4c06d0f..pull/472969/head))
Merge: [`b78746339327af76dd7dc75d12007c4387a29289`](https://github.com/NixOS/nixpkgs/commit/b78746339327af76dd7dc75d12007c4387a29289)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/20950600149

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-472969-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/in35w138bp01g1irms8labv3r2xh51c2-zelbar-1.2.0
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-472969-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/hqvkvy911csc6r2f0a3vq5rng9qsz44h-zelbar-1.2.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- zelbar

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- zelbar
