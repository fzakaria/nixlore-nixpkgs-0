From: "keenanweaver" <keenanweaver@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] openjk: add darwin support
Date: Tue, 18 Nov 2025 22:40:07 +0000
Message-ID: <462784.r3479953522@nixpkgs.nixlore.dev>
In-Reply-To: <462784@nixpkgs.nixlore.dev>
References: <462784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462784#pullrequestreview-3479953522
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Can't test the Darwin changes, but the games are still playing on x86_64-linux. Changes look good.

## `nixpkgs-review` result for [#462784](https://github.com/NixOS/nixpkgs/pull/462784)

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 462784`
Commit: [`6c2374e655541a003ecd9d5f101e10b887aa9bb9`](https://github.com/NixOS/nixpkgs/commit/6c2374e655541a003ecd9d5f101e10b887aa9bb9) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/6c2374e655541a003ecd9d5f101e10b887aa9bb9..pull/462784/head))
Merge: [`0be7a4e1293ab04cc739be66d99853c83a718af8`](https://github.com/NixOS/nixpkgs/commit/0be7a4e1293ab04cc739be66d99853c83a718af8)

Logs: https://github.com/keenanweaver/nixpkgs-review-gha/actions/runs/19482309803

---
### `x86_64-linux`

  :white_check_mark: 3 packages built:

- openjk
- openjk.openja
- openjk.openjo

---
### `aarch64-linux`

  :white_check_mark: 3 packages built:

- openjk
- openjk.openja
- openjk.openjo

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- openjk

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- openjk

Reviewed-by: keenanweaver <keenanweaver@users.noreply.github.com>
