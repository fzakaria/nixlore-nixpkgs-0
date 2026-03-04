From: "stepbrobd" <stepbrobd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] monocle: 1.1.0 -> 1.2.0
Date: Wed, 04 Mar 2026 16:25:47 +0000
Message-ID: <496599.c3998637823@nixpkgs.nixlore.dev>
In-Reply-To: <496599@nixpkgs.nixlore.dev>
References: <496599@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496599#issuecomment-3998637823
X-GitHub-Login: stepbrobd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 496599`
Commit: [`d4239efeeed53fa2f83e22fbea010af48677488e`](https://github.com/NixOS/nixpkgs/commit/d4239efeeed53fa2f83e22fbea010af48677488e) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/d4239efeeed53fa2f83e22fbea010af48677488e..pull/496599/head))
Merge: [`077b862687c0ba89d1b4f38b1683e47c5bce2472`](https://github.com/NixOS/nixpkgs/commit/077b862687c0ba89d1b4f38b1683e47c5bce2472)

Logs: https://github.com/stepbrobd/nixpkgs-review-gha/actions/runs/22678123549

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-496599-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://cache.ysun.co/public' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  public:Y9EARSt+KLUY1JrY4X8XWmzs6uD+Zh2hRqN9eCUg55U=
  ' \
  /nix/store/37fw2h82f5pv55cdll42cz09glwicx8z-monocle-1.2.0
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-496599-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://cache.ysun.co/public' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  public:Y9EARSt+KLUY1JrY4X8XWmzs6uD+Zh2hRqN9eCUg55U=
  ' \
  /nix/store/3q00h725y1qf472mrmjsi75lndjlzbnm-monocle-1.2.0
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-496599-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://cache.ysun.co/public' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  public:Y9EARSt+KLUY1JrY4X8XWmzs6uD+Zh2hRqN9eCUg55U=
  ' \
  /nix/store/xnnmyj58j1y9v2rk6r246nzz6vkfzl4p-monocle-1.2.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- monocle

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- monocle

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- monocle
