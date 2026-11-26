From: "provokateurin" <provokateurin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] diffoscope: fix build
Date: Thu, 26 Nov 2026 07:57:11 +0000
Message-ID: <593285.c7186016929@nixpkgs.nixlore.dev>
In-Reply-To: <593285@nixpkgs.nixlore.dev>
References: <593285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593285#issuecomment-7186016929
X-GitHub-Login: provokateurin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 593285`
Commit: `9ec1f0323c5d6020bac68a6cc5ab685e3120333b`

---
### `x86_64-linux`

  ⏩ 3 packages blacklisted:

- tests.writers.data.json
- tests.writers.data.toml
- tests.writers.data.yaml

  ✅ 32 packages built:

- diffoscopeMinimal
- tests.dotnet.final-attrs.output-matches-const
- tests.replaceVars.replaceVars.succeeds
- tests.replaceVars.replaceVarsWith.succeeds
- tests.replaceVars.replaceVarsWith.succeeds-with-exemption
- tests.substitute.legacySingleArg
- tests.substitute.legacySingleReplace
- tests.substitute.legacyString
- tests.substitute.legacyVar
- tests.dotnet.use-dotnet-from-env.use-dotnet-path-env
- tests.testers.testEqualContents.emptyFileAndDir
- tests.testers.testEqualContents.equalDir
- tests.testers.testEqualContents.equalExe
- tests.dotnet.final-attrs.override-has-no-effect
- tests.testers.testEqualContents.fileMissing
- tests.testers.testEqualContents.nonExistentPath
- tests.testers.testEqualContents.unequalExe
- tests.testers.testEqualContents.unequalExeInDir
- tests.dotnet.final-attrs.check-output
- tests.testers.testEqualContents.fileDiff
- tests.replaceVars.replaceVars.succeeds-with-exemption
- tests.dotnet.final-attrs.override-modifies-output
- tests.dotnet.use-dotnet-from-env.use-dotnet-root-env
- tests.dotnet.structured-attrs.check-output
- tests.trivial-builders.symlinkJoin.symlinkJoin
- tests.substitute.substitutions
- tests.trivial-builders.symlinkJoin.symlinkJoin-strip-paths-skip-not-directories
- tests.trivial-builders.symlinkJoin.symlinkJoin-strip-paths-skip-missing
- tests.dotnet.use-dotnet-from-env.fallback
- tests.trivial-builders.symlinkJoin.symlinkJoin-strip-paths
- tests.trivial-builders.symlinkJoin.symlinkJoin-structured-attrs
- diffoscope
