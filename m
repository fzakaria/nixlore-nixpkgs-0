From: "keenanweaver" <keenanweaver@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] heroic{,-unwrapped}: 2.19.1 -> 2.20.0; gogdl: 1.2.0 -> 1.2.1; heroic-unwrapped.legendary: 0.20.39 -> 0.20.41
Date: Sat, 21 Feb 2026 12:45:31 +0000
Message-ID: <492615.r3835531377@nixpkgs.nixlore.dev>
In-Reply-To: <492615@nixpkgs.nixlore.dev>
References: <492615@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492615#pullrequestreview-3835531377
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Haven't found any regressions.

Edit: Didn't notice that legendary.nix wasn't changed. Please update that one.

## `nixpkgs-review` result for [#492615](https://github.com/NixOS/nixpkgs/pull/492615)

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 492615`
Commit: [`ec1d617acfc804e411ef07b09160c1de3a358a55`](https://github.com/NixOS/nixpkgs/commit/ec1d617acfc804e411ef07b09160c1de3a358a55) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/ec1d617acfc804e411ef07b09160c1de3a358a55..pull/492615/head))
Merge: [`bc95b9f6e3ef3dd0a2997f66f79b10300dedec77`](https://github.com/NixOS/nixpkgs/commit/bc95b9f6e3ef3dd0a2997f66f79b10300dedec77)

Logs: https://github.com/keenanweaver/nixpkgs-review-gha/actions/runs/22256962080

---
### `x86_64-linux`

  :white_check_mark: 8 packages built:

- gogdl
- gogdl.dist
- heroic
- heroic-unwrapped
- legendary-gl
- legendary-gl.dist
- rare
- rare.dist

---
### `aarch64-linux`

  :white_check_mark: 6 packages built:

- gogdl
- gogdl.dist
- legendary-gl
- legendary-gl.dist
- rare
- rare.dist

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 4 packages built:

- gogdl
- gogdl.dist
- legendary-gl
- legendary-gl.dist

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 4 packages built:

- gogdl
- gogdl.dist
- legendary-gl
- legendary-gl.dist

Reviewed-by: keenanweaver <keenanweaver@users.noreply.github.com>
