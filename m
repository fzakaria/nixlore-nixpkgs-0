From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] writeTextFile: enable strictDeps, enable structuredAttrs
Date: Sat, 22 Aug 2026 09:19:39 +0000
Message-ID: <553372.c5379515548@nixpkgs.nixlore.dev>
In-Reply-To: <553372@nixpkgs.nixlore.dev>
References: <553372@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553372#issuecomment-5379515548
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 553372 --package tests.trivial-builders`
Commit: `6369fb0333cb1faa07e71b89a3738b7b6c985bce`

---
### `x86_64-linux`

  :white_check_mark: 21 packages built:

- tests.trivial-builders.concat
- tests.trivial-builders.linkFarm
- tests.trivial-builders.overriding
- tests.trivial-builders.references
- tests.trivial-builders.requireFile
- tests.trivial-builders.symlinkJoin.symlinkJoin
- tests.trivial-builders.symlinkJoin.symlinkJoin-fails-on-file
- tests.trivial-builders.symlinkJoin.symlinkJoin-fails-on-missing
- tests.trivial-builders.symlinkJoin.symlinkJoin-strip-paths
- tests.trivial-builders.symlinkJoin.symlinkJoin-strip-paths-skip-missing
- tests.trivial-builders.symlinkJoin.symlinkJoin-strip-paths-skip-not-directories
- tests.trivial-builders.symlinkJoin.symlinkJoin-structured-attrs
- tests.trivial-builders.writeCBin
- tests.trivial-builders.writeClosure-union
- tests.trivial-builders.writeScriptBin
- tests.trivial-builders.writeShellApplication
- tests.trivial-builders.writeShellScript
- tests.trivial-builders.writeShellScriptBin
- tests.trivial-builders.writeStringReferencesToFile
- tests.trivial-builders.writeTextFile.different-exe-name
- tests.trivial-builders.writeTextFile.weird-name
