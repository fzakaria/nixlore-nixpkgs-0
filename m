From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] diffoscope: 337 -> 338
Date: Tue, 10 Nov 2026 21:23:16 +0000
Message-ID: <585975.c6779621419@nixpkgs.nixlore.dev>
In-Reply-To: <585975@nixpkgs.nixlore.dev>
References: <585975@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585975#issuecomment-6779621419
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 585975`
Commit: `6b8be0f9ae5b6414916bc64de7b365795e0025df`

---
### `x86_64-linux`

  ⏩ 3 packages blacklisted:

- tests.writers.data.json
- tests.writers.data.yaml
- tests.writers.data.toml

  ✅ 32 packages built:

- tests.substitute.legacySingleArg
- tests.substitute.legacySingleReplace
- tests.substitute.legacyString
- tests.substitute.legacyVar
- tests.substitute.substitutions
- diffoscopeMinimal
- tests.dotnet.use-dotnet-from-env.use-dotnet-path-env
- tests.testers.testEqualContents.emptyFileAndDir
- tests.dotnet.final-attrs.override-modifies-output
- tests.dotnet.final-attrs.output-matches-const
- tests.testers.testEqualContents.nonExistentPath
- tests.dotnet.use-dotnet-from-env.fallback
- tests.testers.testEqualContents.equalExe
- tests.testers.testEqualContents.unequalExeInDir
- tests.trivial-builders.symlinkJoin.symlinkJoin
- tests.dotnet.final-attrs.check-output
- tests.replaceVars.replaceVarsWith.succeeds
- tests.trivial-builders.symlinkJoin.symlinkJoin-structured-attrs
- tests.replaceVars.replaceVars.succeeds-with-exemption
- tests.testers.testEqualContents.equalDir
- tests.testers.testEqualContents.fileMissing
- tests.testers.testEqualContents.unequalExe
- tests.dotnet.structured-attrs.check-output
- tests.testers.testEqualContents.fileDiff
- tests.trivial-builders.symlinkJoin.symlinkJoin-strip-paths
- tests.trivial-builders.symlinkJoin.symlinkJoin-strip-paths-skip-missing
- tests.trivial-builders.symlinkJoin.symlinkJoin-strip-paths-skip-not-directories
- tests.dotnet.use-dotnet-from-env.use-dotnet-root-env
- tests.replaceVars.replaceVarsWith.succeeds-with-exemption
- tests.replaceVars.replaceVars.succeeds
- tests.dotnet.final-attrs.override-has-no-effect
- diffoscope
