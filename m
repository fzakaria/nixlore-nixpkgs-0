From: "jchv" <jchv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] deadbeefPlugins.vgmstream: init at 2026-05-09.1
Date: Sat, 09 May 2026 06:21:40 +0000
Message-ID: <518283.c4411705910@nixpkgs.nixlore.dev>
In-Reply-To: <518283@nixpkgs.nixlore.dev>
References: <518283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518283#issuecomment-4411705910
X-GitHub-Login: jchv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 518283`
Commit: [`4f7333b37bd9d3129880ae617fde994695327dda`](https://github.com/NixOS/nixpkgs/commit/4f7333b37bd9d3129880ae617fde994695327dda) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/4f7333b37bd9d3129880ae617fde994695327dda..pull/518283/head))
Merge: [`a0f6145d105558e3a999770162fc9a70b5b4f7c5`](https://github.com/NixOS/nixpkgs/commit/a0f6145d105558e3a999770162fc9a70b5b4f7c5)

Logs: https://github.com/jchw-forks/nixpkgs-review-gha/actions/runs/25593888443

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-518283-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-jchw.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs-review-gha-jchw.cachix.org-1:byUGMejZX29xJwAi/bE1KTC0CQs6QVGAMb4g/kFGsYk=
  ' \
  /nix/store/ssbnm4m0z3m8sacgcmbyv5ps1lxl3ynm-deadbeef-vgmstream-plugin-2026-05-09
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- deadbeefPlugins.vgmstream

---
### `aarch64-linux`
:white_check_mark: *No rebuilds*
