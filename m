From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] diffoscope: 339 -> 340
Date: Fri, 27 Nov 2026 22:18:16 +0000
Message-ID: <594358.c7229210919@nixpkgs.nixlore.dev>
In-Reply-To: <594358@nixpkgs.nixlore.dev>
References: <594358@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594358#issuecomment-7229210919
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 594358`
Commit: `42bbcd46c4b619260aa716c4ad497e3af4fb82fc`

---
### `x86_64-linux`

  ⏩ 3 packages blacklisted:

- tests.writers.data.json
- tests.writers.data.yaml
- tests.writers.data.toml

  ✅ 32 packages built:

- diffoscopeMinimal
- tests.replaceVars.replaceVarsWith.succeeds
- tests.substitute.legacyString
- tests.replaceVars.replaceVarsWith.succeeds-with-exemption
- tests.substitute.legacySingleReplace
- tests.substitute.substitutions
- tests.testers.testEqualContents.equalDir
- tests.testers.testEqualContents.equalExe
- tests.substitute.legacySingleArg
- tests.testers.testEqualContents.fileDiff
- tests.testers.testEqualContents.nonExistentPath
- tests.replaceVars.replaceVars.succeeds
- tests.substitute.legacyVar
- tests.testers.testEqualContents.unequalExe
- tests.trivial-builders.symlinkJoin.symlinkJoin-strip-paths
- tests.testers.testEqualContents.emptyFileAndDir
- tests.trivial-builders.symlinkJoin.symlinkJoin-strip-paths-skip-not-directories
- tests.trivial-builders.symlinkJoin.symlinkJoin-strip-paths-skip-missing
- tests.replaceVars.replaceVars.succeeds-with-exemption
- tests.trivial-builders.symlinkJoin.symlinkJoin
- tests.testers.testEqualContents.unequalExeInDir
- tests.trivial-builders.symlinkJoin.symlinkJoin-structured-attrs
- tests.testers.testEqualContents.fileMissing
- diffoscope
- tests.dotnet.final-attrs.override-modifies-output
- tests.dotnet.use-dotnet-from-env.use-dotnet-root-env
- tests.dotnet.use-dotnet-from-env.use-dotnet-path-env
- tests.dotnet.final-attrs.override-has-no-effect
- tests.dotnet.use-dotnet-from-env.fallback
- tests.dotnet.final-attrs.output-matches-const
- tests.dotnet.structured-attrs.check-output
- tests.dotnet.final-attrs.check-output
