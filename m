From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] phredsort: init at 1.4.0
Date: Mon, 08 Jun 2026 15:17:44 +0000
Message-ID: <529242.c4650473077@nixpkgs.nixlore.dev>
In-Reply-To: <529242@nixpkgs.nixlore.dev>
References: <529242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529242#issuecomment-4650473077
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 529242`
Commit: [`724cd24c68adf5c947b0fa1fd2baf8c303302e95`](https://github.com/NixOS/nixpkgs/commit/724cd24c68adf5c947b0fa1fd2baf8c303302e95) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/724cd24c68adf5c947b0fa1fd2baf8c303302e95..pull/529242/head))
Merge: [`8df2d01c8f485e20f70eba18a18fbbe6a0944be5`](https://github.com/NixOS/nixpkgs/commit/8df2d01c8f485e20f70eba18a18fbbe6a0944be5)

Logs: https://github.com/acid-bong/nixpkgs-review-gha/actions/runs/27147324142

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-529242-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://acidbong.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  acidbong.cachix.org-1:ycS7jRCupEvvQRTlKcB4mjtCYUSlhioNQNwmrPs3E84=
  ' \
  /nix/store/kr3hy3hf9xp72wv2x22gh44km0a2f380-phredsort-1.4.0
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-529242-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://acidbong.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  acidbong.cachix.org-1:ycS7jRCupEvvQRTlKcB4mjtCYUSlhioNQNwmrPs3E84=
  ' \
  /nix/store/qx8wxcm5rnbbc08lxfisbg7f1l7x2xvw-phredsort-1.4.0
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-529242-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://acidbong.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  acidbong.cachix.org-1:ycS7jRCupEvvQRTlKcB4mjtCYUSlhioNQNwmrPs3E84=
  ' \
  /nix/store/kvwfc1x19x8wjim2bfbgalcx223smg9w-phredsort-1.4.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- phredsort

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- phredsort

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- phredsort
