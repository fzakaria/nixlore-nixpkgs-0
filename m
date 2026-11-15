From: "marcin-serwin" <marcin-serwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] unordered_dense: 4.11.0 -> 5.3.3
Date: Sun, 15 Nov 2026 16:07:25 +0000
Message-ID: <563436.r5911638427@nixpkgs.nixlore.dev>
In-Reply-To: <563436@nixpkgs.nixlore.dev>
References: <563436@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563436#pullrequestreview-5911638427
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Looks like the kitty failure above was a flake, I couldn't reproduce it. Still, let's wait for branch off since it's a major upgrade.

## :white_check_mark: `nixpkgs-review` result for [#563436](https://github.com/NixOS/nixpkgs/pull/563436)

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`272fbe1`](https://github.com/Defelo/nixpkgs-review-gha/commit/272fbe1ae308c5076fed59d02e08627e9e6fd39f))

Command: `nixpkgs-review pr 563436`
Commit: [`17b48b9ac077a5072e46b7aa8d99cf00405945c3`](https://github.com/NixOS/nixpkgs/commit/17b48b9ac077a5072e46b7aa8d99cf00405945c3) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/17b48b9ac077a5072e46b7aa8d99cf00405945c3..pull/563436/head))
Merge: [`64d86e9981148b7e42788c73b390dd1712531935`](https://github.com/NixOS/nixpkgs/commit/64d86e9981148b7e42788c73b390dd1712531935)

Logs: https://github.com/marcin-serwin/nixpkgs-review-gha/actions/runs/43731710757/attempts/1

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 3 packages built:

- kitty
- shader-slang
- unordered_dense

Reviewed-by: marcin-serwin <marcin-serwin@users.noreply.github.com>
