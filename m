From: "keenanweaver" <keenanweaver@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wipeout-rewrite: 0-unstable-2026-06-02 -> 0-unstable-2026-08-09
Date: Sat, 15 Aug 2026 15:57:21 +0000
Message-ID: <531556.r4944180846@nixpkgs.nixlore.dev>
In-Reply-To: <531556@nixpkgs.nixlore.dev>
References: <531556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531556#pullrequestreview-4944180846
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Playing just fine on x86_64-linux.

`Failed to load gamecontrollerdb.txt`

Can we also add `sdl_gamecontrollerdb` ([link](https://search.nixos.org/packages?channel=unstable&query=sdl_gamecontrollerdb#show=sdl_gamecontrollerdb)) to silence this? Instructions: https://github.com/phoboslab/wipeout-rewrite#running

## :white_check_mark: `nixpkgs-review` result for [#531556](https://github.com/NixOS/nixpkgs/pull/531556)

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`3e99927`](https://github.com/Defelo/nixpkgs-review-gha/commit/3e999274c00361af1c97924d1451b9daf75a7350))

Command: `nixpkgs-review pr 531556`
Commit: [`e6e1509fbb2aed503aeab82c9c54a9cdfe4a0b2b`](https://github.com/NixOS/nixpkgs/commit/e6e1509fbb2aed503aeab82c9c54a9cdfe4a0b2b) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/e6e1509fbb2aed503aeab82c9c54a9cdfe4a0b2b..pull/531556/head))
Merge: [`bed4e3d7a432c40fa981e0c63bf67f08b62f94f1`](https://github.com/NixOS/nixpkgs/commit/bed4e3d7a432c40fa981e0c63bf67f08b62f94f1)

Logs: https://github.com/keenanweaver/nixpkgs-review-gha/actions/runs/31893931650/attempts/1

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- wipeout-rewrite

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- wipeout-rewrite

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- wipeout-rewrite

Reviewed-by: keenanweaver <keenanweaver@users.noreply.github.com>
