From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tests.{trivial-builders.symlinkJoin,replaceVars}: fix group mismatches
Date: Sun, 14 Jun 2026 16:41:28 +0000
Message-ID: <531709.c4702389205@nixpkgs.nixlore.dev>
In-Reply-To: <531709@nixpkgs.nixlore.dev>
References: <531709@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531709#issuecomment-4702389205
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 531709`
Commit: `3a5c240ffece70c76c3ee8a3fc8a724569b845a8`

---
### `x86_64-linux`

  :white_check_mark: 17 packages built:

- tests.replaceVars.replaceVars.fails-in-check-phase
- tests.replaceVars.replaceVars.fails-in-check-phase-with-bad-exemption
- tests.replaceVars.replaceVars.fails-in-check-phase-with-exemption
- tests.replaceVars.replaceVars.succeeds
- tests.replaceVars.replaceVars.succeeds-with-exemption
- tests.replaceVars.replaceVarsWith.fails-in-check-phase
- tests.replaceVars.replaceVarsWith.fails-in-check-phase-with-bad-exemption
- tests.replaceVars.replaceVarsWith.fails-in-check-phase-with-exemption
- tests.replaceVars.replaceVarsWith.succeeds
- tests.replaceVars.replaceVarsWith.succeeds-with-exemption
- tests.trivial-builders.symlinkJoin.symlinkJoin
- tests.trivial-builders.symlinkJoin.symlinkJoin-fails-on-file
- tests.trivial-builders.symlinkJoin.symlinkJoin-fails-on-missing
- tests.trivial-builders.symlinkJoin.symlinkJoin-strip-paths
- tests.trivial-builders.symlinkJoin.symlinkJoin-strip-paths-skip-missing
- tests.trivial-builders.symlinkJoin.symlinkJoin-strip-paths-skip-not-directories
- tests.trivial-builders.symlinkJoin.symlinkJoin-structured-attrs

---
### `aarch64-linux`

  :white_check_mark: 17 packages built:

- tests.replaceVars.replaceVars.fails-in-check-phase
- tests.replaceVars.replaceVars.fails-in-check-phase-with-bad-exemption
- tests.replaceVars.replaceVars.fails-in-check-phase-with-exemption
- tests.replaceVars.replaceVars.succeeds
- tests.replaceVars.replaceVars.succeeds-with-exemption
- tests.replaceVars.replaceVarsWith.fails-in-check-phase
- tests.replaceVars.replaceVarsWith.fails-in-check-phase-with-bad-exemption
- tests.replaceVars.replaceVarsWith.fails-in-check-phase-with-exemption
- tests.replaceVars.replaceVarsWith.succeeds
- tests.replaceVars.replaceVarsWith.succeeds-with-exemption
- tests.trivial-builders.symlinkJoin.symlinkJoin
- tests.trivial-builders.symlinkJoin.symlinkJoin-fails-on-file
- tests.trivial-builders.symlinkJoin.symlinkJoin-fails-on-missing
- tests.trivial-builders.symlinkJoin.symlinkJoin-strip-paths
- tests.trivial-builders.symlinkJoin.symlinkJoin-strip-paths-skip-missing
- tests.trivial-builders.symlinkJoin.symlinkJoin-strip-paths-skip-not-directories
- tests.trivial-builders.symlinkJoin.symlinkJoin-structured-attrs

---
### `aarch64-darwin`

  :white_check_mark: 17 packages built:

- tests.replaceVars.replaceVars.fails-in-check-phase
- tests.replaceVars.replaceVars.fails-in-check-phase-with-bad-exemption
- tests.replaceVars.replaceVars.fails-in-check-phase-with-exemption
- tests.replaceVars.replaceVars.succeeds
- tests.replaceVars.replaceVars.succeeds-with-exemption
- tests.replaceVars.replaceVarsWith.fails-in-check-phase
- tests.replaceVars.replaceVarsWith.fails-in-check-phase-with-bad-exemption
- tests.replaceVars.replaceVarsWith.fails-in-check-phase-with-exemption
- tests.replaceVars.replaceVarsWith.succeeds
- tests.replaceVars.replaceVarsWith.succeeds-with-exemption
- tests.trivial-builders.symlinkJoin.symlinkJoin
- tests.trivial-builders.symlinkJoin.symlinkJoin-fails-on-file
- tests.trivial-builders.symlinkJoin.symlinkJoin-fails-on-missing
- tests.trivial-builders.symlinkJoin.symlinkJoin-strip-paths
- tests.trivial-builders.symlinkJoin.symlinkJoin-strip-paths-skip-missing
- tests.trivial-builders.symlinkJoin.symlinkJoin-strip-paths-skip-not-directories
- tests.trivial-builders.symlinkJoin.symlinkJoin-structured-attrs
