From: "hesiod" <hesiod@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos-render-docs: remove AnchorJS dependency
Date: Wed, 25 Feb 2026 20:54:55 +0000
Message-ID: <494150.c3962013066@nixpkgs.nixlore.dev>
In-Reply-To: <494150@nixpkgs.nixlore.dev>
References: <494150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494150#issuecomment-3962013066
X-GitHub-Login: hesiod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 494150`
Commit: [`903ab863e37a49acba80dce7c3789c69a3f20b08`](https://github.com/NixOS/nixpkgs/commit/903ab863e37a49acba80dce7c3789c69a3f20b08) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/903ab863e37a49acba80dce7c3789c69a3f20b08..pull/494150/head))
Merge: [`7da72ffc2b13e44a41a1322e4c2e093ac9b6b65f`](https://github.com/NixOS/nixpkgs/commit/7da72ffc2b13e44a41a1322e4c2e093ac9b6b65f)

Logs: https://github.com/hesiod/nixpkgs-review-gha/actions/runs/22415309467

---
### `x86_64-linux`

  :fast_forward: 2 packages blacklisted:

- nixos-install-tools
- tests.nixos-functions.nixos-test

  :white_check_mark: 4 packages built:

- nixos-render-docs
- nixos-render-docs.dist
- nixpkgs-manual
- tests.nixosOptionsDoc.commonMark

---
### `aarch64-linux`

  :fast_forward: 2 packages blacklisted:

- nixos-install-tools
- tests.nixos-functions.nixos-test

  :white_check_mark: 4 packages built:

- nixos-render-docs
- nixos-render-docs.dist
- nixpkgs-manual
- tests.nixosOptionsDoc.commonMark

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 4 packages built:

- nixos-render-docs
- nixos-render-docs.dist
- nixpkgs-manual
- tests.nixosOptionsDoc.commonMark

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 4 packages built:

- nixos-render-docs
- nixos-render-docs.dist
- nixpkgs-manual
- tests.nixosOptionsDoc.commonMark
