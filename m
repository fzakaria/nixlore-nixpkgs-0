From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-25.11] python3Packages.pypdf: 6.12.2 -> 6.13.2
Date: Wed, 17 Jun 2026 09:27:11 +0000
Message-ID: <530465.r4514169676@nixpkgs.nixlore.dev>
In-Reply-To: <530465@nixpkgs.nixlore.dev>
References: <530465@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530465#pullrequestreview-4514169676
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Everything seems fine.

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 530465`
Commit: `8c9472aafc2afbc6f34f78964ea01c8ab339ce62`

---
### `aarch64-linux`

  :fast_forward: 1 package marked as broken and skipped:

- maigret

  :white_check_mark: 78 packages built:

- calibre-web
- cewler
- comic-mandown
- diffoscopeMinimal
- froide (python313Packages.froide)
- froide-govplan
- home-assistant-custom-components.waste_collection_schedule
- komikku
- mdbook-pdf-outline
- newelle
- open-webui
- pdfposter
- pretix
- python312Packages.camelot
- python312Packages.comicon
- python312Packages.django-filingcabinet
- python312Packages.drafthorse
- python312Packages.fpdf2
- python312Packages.froide
- python312Packages.llama-index
- python312Packages.llama-index-readers-file
- python312Packages.llama-index-readers-s3
- python312Packages.mandown
- python312Packages.pypdf
- python312Packages.unstructured
- python312Packages.unstructured-client
- python312Packages.xhtml2pdf
- python312Packages.xml2rfc
- python313Packages.camelot
- python313Packages.comicon
- python313Packages.django-filingcabinet
- python313Packages.drafthorse
- python313Packages.fpdf2
- python313Packages.llama-index
- python313Packages.llama-index-readers-file
- python313Packages.llama-index-readers-s3
- python313Packages.mandown
- python313Packages.pypdf
- python313Packages.unstructured
- python313Packages.unstructured-client
- python313Packages.xhtml2pdf
- xml2rfc (python313Packages.xml2rfc)
- render50
- rendercv
- tests.dotnet.final-attrs.check-output
- tests.dotnet.final-attrs.output-matches-const
- tests.dotnet.final-attrs.override-has-no-effect
- tests.dotnet.final-attrs.override-modifies-output
- tests.dotnet.structured-attrs.check-output
- tests.dotnet.use-dotnet-from-env.fallback
- tests.dotnet.use-dotnet-from-env.use-dotnet-path-env
- tests.dotnet.use-dotnet-from-env.use-dotnet-root-env
- tests.replaceVars.replaceVars.succeeds
- tests.replaceVars.replaceVars.succeeds-with-exemption
- tests.replaceVars.replaceVarsWith.succeeds
- tests.replaceVars.replaceVarsWith.succeeds-with-exemption
- tests.substitute.legacySingleArg
- tests.substitute.legacySingleReplace
- tests.substitute.legacyString
- tests.substitute.legacyVar
- tests.substitute.substitutions
- tests.testers.testEqualContents.emptyFileAndDir
- tests.testers.testEqualContents.equalDir
- tests.testers.testEqualContents.equalExe
- tests.testers.testEqualContents.fileDiff
- tests.testers.testEqualContents.fileMissing
- tests.testers.testEqualContents.nonExistentPath
- tests.testers.testEqualContents.unequalExe
- tests.testers.testEqualContents.unequalExeInDir
- tests.trivial-builders.symlinkJoin.symlinkJoin
- tests.trivial-builders.symlinkJoin.symlinkJoin-strip-paths
- tests.trivial-builders.symlinkJoin.symlinkJoin-strip-paths-skip-missing
- tests.trivial-builders.symlinkJoin.symlinkJoin-strip-paths-skip-not-directories
- tests.trivial-builders.symlinkJoin.symlinkJoin-structured-attrs
- tests.writers.data.json
- tests.writers.data.toml
- tests.writers.data.yaml
- tocpdf

Reviewed-by: LeSuisse <LeSuisse@users.noreply.github.com>
