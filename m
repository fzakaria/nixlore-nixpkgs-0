From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] diffoscope: 340 -> 341
Date: Fri, 04 Dec 2026 23:02:00 +0000
Message-ID: <597709.c7426619986@nixpkgs.nixlore.dev>
In-Reply-To: <597709@nixpkgs.nixlore.dev>
References: <597709@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597709#issuecomment-7426619986
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 597709`
Commit: `022ef37964df391581e836bbbf14f60d06d1ede5`

---
### `x86_64-linux`

  ⏩ 3 packages blacklisted:

- tests.writers.data.json
- tests.writers.data.yaml
- tests.writers.data.toml

  ✅ 32 packages built:

- diffoscopeMinimal
- tests.replaceVars.replaceVars.succeeds
- tests.replaceVars.replaceVars.succeeds-with-exemption
- tests.substitute.legacyVar
- tests.substitute.substitutions
- tests.replaceVars.replaceVarsWith.succeeds-with-exemption
- tests.substitute.legacySingleReplace
- tests.testers.testEqualContents.equalExe
- tests.substitute.legacyString
- tests.dotnet.use-dotnet-from-env.use-dotnet-path-env
- tests.replaceVars.replaceVarsWith.succeeds
- tests.substitute.legacySingleArg
- tests.testers.testEqualContents.emptyFileAndDir
- tests.trivial-builders.symlinkJoin.symlinkJoin
- tests.testers.testEqualContents.unequalExeInDir
- tests.trivial-builders.symlinkJoin.symlinkJoin-strip-paths-skip-missing
- tests.testers.testEqualContents.unequalExe
- tests.trivial-builders.symlinkJoin.symlinkJoin-structured-attrs
- tests.testers.testEqualContents.nonExistentPath
- tests.testers.testEqualContents.fileMissing
- tests.trivial-builders.symlinkJoin.symlinkJoin-strip-paths
- tests.dotnet.use-dotnet-from-env.use-dotnet-root-env
- tests.trivial-builders.symlinkJoin.symlinkJoin-strip-paths-skip-not-directories
- tests.dotnet.use-dotnet-from-env.fallback
- tests.testers.testEqualContents.equalDir
- tests.dotnet.structured-attrs.check-output
- tests.dotnet.final-attrs.override-has-no-effect
- tests.dotnet.final-attrs.override-modifies-output
- tests.testers.testEqualContents.fileDiff
- tests.dotnet.final-attrs.check-output
- tests.dotnet.final-attrs.output-matches-const
- diffoscope
