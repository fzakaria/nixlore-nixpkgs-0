From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] diffoscope: 338 -> 339
Date: Fri, 13 Nov 2026 20:06:25 +0000
Message-ID: <587814.c6863588479@nixpkgs.nixlore.dev>
In-Reply-To: <587814@nixpkgs.nixlore.dev>
References: <587814@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587814#issuecomment-6863588479
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 587814`
Commit: `03381310cf2745cad2292f2875787b0a32d0014a`

---
### `x86_64-linux`

  ⏩ 3 packages blacklisted:

- tests.writers.data.toml
- tests.writers.data.json
- tests.writers.data.yaml

  ✅ 32 packages built:

- tests.substitute.legacySingleArg
- diffoscopeMinimal
- tests.replaceVars.replaceVarsWith.succeeds-with-exemption
- tests.substitute.legacyVar
- tests.substitute.substitutions
- tests.testers.testEqualContents.emptyFileAndDir
- tests.testers.testEqualContents.equalDir
- tests.testers.testEqualContents.equalExe
- tests.testers.testEqualContents.fileDiff
- diffoscope
- tests.replaceVars.replaceVars.succeeds
- tests.substitute.legacySingleReplace
- tests.testers.testEqualContents.unequalExeInDir
- tests.trivial-builders.symlinkJoin.symlinkJoin
- tests.trivial-builders.symlinkJoin.symlinkJoin-strip-paths
- tests.trivial-builders.symlinkJoin.symlinkJoin-strip-paths-skip-missing
- tests.trivial-builders.symlinkJoin.symlinkJoin-strip-paths-skip-not-directories
- tests.trivial-builders.symlinkJoin.symlinkJoin-structured-attrs
- tests.substitute.legacyString
- tests.replaceVars.replaceVars.succeeds-with-exemption
- tests.testers.testEqualContents.nonExistentPath
- tests.replaceVars.replaceVarsWith.succeeds
- tests.testers.testEqualContents.fileMissing
- tests.testers.testEqualContents.unequalExe
- tests.dotnet.use-dotnet-from-env.use-dotnet-root-env
- tests.dotnet.use-dotnet-from-env.fallback
- tests.dotnet.final-attrs.check-output
- tests.dotnet.final-attrs.override-modifies-output
- tests.dotnet.final-attrs.override-has-no-effect
- tests.dotnet.use-dotnet-from-env.use-dotnet-path-env
- tests.dotnet.structured-attrs.check-output
- tests.dotnet.final-attrs.output-matches-const
