From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-25.11] python3Packages.pypdf: 6.8.0 -> 6.9.2
Date: Sat, 28 Mar 2026 23:33:59 +0000
Message-ID: <504529.c4149026995@nixpkgs.nixlore.dev>
In-Reply-To: <504529@nixpkgs.nixlore.dev>
References: <504529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504529#issuecomment-4149026995
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failures are preexisting.

## `nixpkgs-review` result for [#504529](https://github.com/NixOS/nixpkgs/pull/504529)

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 504529`
Commit: [`398927dfdb600a06bad876d7eac749fb82209a52`](https://github.com/NixOS/nixpkgs/commit/398927dfdb600a06bad876d7eac749fb82209a52) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/398927dfdb600a06bad876d7eac749fb82209a52..pull/504529/head))
Merge: [`d2a930d07ebe23837b7a0ba74fbe7a3a70cdf5ec`](https://github.com/NixOS/nixpkgs/commit/d2a930d07ebe23837b7a0ba74fbe7a3a70cdf5ec)

Logs: https://github.com/thunze/nixpkgs-review-gha/actions/runs/23696237927

---
### `x86_64-linux`

  :white_check_mark: 126 packages built:

- calibre-web
- calibre-web.dist
- cewler
- cewler.dist
- comic-mandown
- comic-mandown.dist
- diffoscope
- diffoscope.dist
- diffoscope.man
- diffoscopeMinimal
- diffoscopeMinimal.dist
- diffoscopeMinimal.man
- froide (python313Packages.froide)
- froide-govplan
- froide-govplan.dist
- froide.dist (python313Packages.froide.dist)
- home-assistant-custom-components.waste_collection_schedule
- komikku
- maigret
- maigret.dist
- mdbook-pdf-outline
- mdbook-pdf-outline.dist
- newelle
- open-webui
- open-webui.dist
- pretix
- pretix.dist
- python312Packages.camelot
- python312Packages.camelot.dist
- python312Packages.comicon
- python312Packages.comicon.dist
- python312Packages.django-filingcabinet
- python312Packages.django-filingcabinet.dist
- python312Packages.drafthorse
- python312Packages.drafthorse.dist
- python312Packages.fpdf2
- python312Packages.fpdf2.dist
- python312Packages.froide
- python312Packages.froide.dist
- python312Packages.llama-index
- python312Packages.llama-index-readers-file
- python312Packages.llama-index-readers-file.dist
- python312Packages.llama-index-readers-s3
- python312Packages.llama-index-readers-s3.dist
- python312Packages.llama-index.dist
- python312Packages.mandown
- python312Packages.mandown.dist
- python312Packages.pypdf
- python312Packages.pypdf.dist
- python312Packages.pypdf.doc
- python312Packages.unstructured
- python312Packages.unstructured-client
- python312Packages.unstructured-client.dist
- python312Packages.unstructured.dist
- python312Packages.xhtml2pdf
- python312Packages.xhtml2pdf.dist
- python312Packages.xml2rfc
- python312Packages.xml2rfc.dist
- python313Packages.camelot
- python313Packages.camelot.dist
- python313Packages.comicon
- python313Packages.comicon.dist
- python313Packages.django-filingcabinet
- python313Packages.django-filingcabinet.dist
- python313Packages.drafthorse
- python313Packages.drafthorse.dist
- python313Packages.fpdf2
- python313Packages.fpdf2.dist
- python313Packages.llama-index
- python313Packages.llama-index-readers-file
- python313Packages.llama-index-readers-file.dist
- python313Packages.llama-index-readers-s3
- python313Packages.llama-index-readers-s3.dist
- python313Packages.llama-index.dist
- python313Packages.mandown
- python313Packages.mandown.dist
- python313Packages.pypdf
- python313Packages.pypdf.dist
- python313Packages.pypdf.doc
- python313Packages.unstructured
- python313Packages.unstructured-client
- python313Packages.unstructured-client.dist
- python313Packages.unstructured.dist
- python313Packages.xhtml2pdf
- python313Packages.xhtml2pdf.dist
- xml2rfc (python313Packages.xml2rfc)
- xml2rfc.dist (python313Packages.xml2rfc.dist)
- render50
- render50.dist
- rendercv
- rendercv.dist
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
- tests.writers.data.json
- tests.writers.data.toml
- tests.writers.data.yaml
- tocpdf
- tocpdf.dist
- unstructured-api

---
### `aarch64-linux`

  :white_check_mark: 122 packages built:

- calibre-web
- calibre-web.dist
- cewler
- cewler.dist
- comic-mandown
- comic-mandown.dist
- diffoscopeMinimal
- diffoscopeMinimal.dist
- diffoscopeMinimal.man
- froide (python313Packages.froide)
- froide-govplan
- froide-govplan.dist
- froide.dist (python313Packages.froide.dist)
- home-assistant-custom-components.waste_collection_schedule
- komikku
- maigret
- maigret.dist
- mdbook-pdf-outline
- mdbook-pdf-outline.dist
- newelle
- open-webui
- open-webui.dist
- pretix
- pretix.dist
- python312Packages.camelot
- python312Packages.camelot.dist
- python312Packages.comicon
- python312Packages.comicon.dist
- python312Packages.django-filingcabinet
- python312Packages.django-filingcabinet.dist
- python312Packages.drafthorse
- python312Packages.drafthorse.dist
- python312Packages.fpdf2
- python312Packages.fpdf2.dist
- python312Packages.froide
- python312Packages.froide.dist
- python312Packages.llama-index
- python312Packages.llama-index-readers-file
- python312Packages.llama-index-readers-file.dist
- python312Packages.llama-index-readers-s3
- python312Packages.llama-index-readers-s3.dist
- python312Packages.llama-index.dist
- python312Packages.mandown
- python312Packages.mandown.dist
- python312Packages.pypdf
- python312Packages.pypdf.dist
- python312Packages.pypdf.doc
- python312Packages.unstructured
- python312Packages.unstructured-client
- python312Packages.unstructured-client.dist
- python312Packages.unstructured.dist
- python312Packages.xhtml2pdf
- python312Packages.xhtml2pdf.dist
- python312Packages.xml2rfc
- python312Packages.xml2rfc.dist
- python313Packages.camelot
- python313Packages.camelot.dist
- python313Packages.comicon
- python313Packages.comicon.dist
- python313Packages.django-filingcabinet
- python313Packages.django-filingcabinet.dist
- python313Packages.drafthorse
- python313Packages.drafthorse.dist
- python313Packages.fpdf2
- python313Packages.fpdf2.dist
- python313Packages.llama-index
- python313Packages.llama-index-readers-file
- python313Packages.llama-index-readers-file.dist
- python313Packages.llama-index-readers-s3
- python313Packages.llama-index-readers-s3.dist
- python313Packages.llama-index.dist
- python313Packages.mandown
- python313Packages.mandown.dist
- python313Packages.pypdf
- python313Packages.pypdf.dist
- python313Packages.pypdf.doc
- python313Packages.unstructured
- python313Packages.unstructured-client
- python313Packages.unstructured-client.dist
- python313Packages.unstructured.dist
- python313Packages.xhtml2pdf
- python313Packages.xhtml2pdf.dist
- xml2rfc (python313Packages.xml2rfc)
- xml2rfc.dist (python313Packages.xml2rfc.dist)
- render50
- render50.dist
- rendercv
- rendercv.dist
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
- tests.writers.data.json
- tests.writers.data.toml
- tests.writers.data.yaml
- tocpdf
- tocpdf.dist

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 4 packages failed to build:

- python312Packages.xhtml2pdf
- python312Packages.xhtml2pdf.dist
- python313Packages.xhtml2pdf
- python313Packages.xhtml2pdf.dist

  :white_check_mark: 109 packages built:

- calibre-web
- calibre-web.dist
- cewler
- cewler.dist
- comic-mandown
- comic-mandown.dist
- diffoscope
- diffoscope.dist
- diffoscope.man
- diffoscopeMinimal
- diffoscopeMinimal.dist
- diffoscopeMinimal.man
- froide-govplan
- froide-govplan.dist
- mdbook-pdf-outline
- mdbook-pdf-outline.dist
- python312Packages.camelot
- python312Packages.camelot.dist
- python312Packages.comicon
- python312Packages.comicon.dist
- python312Packages.django-filingcabinet
- python312Packages.django-filingcabinet.dist
- python312Packages.drafthorse
- python312Packages.drafthorse.dist
- python312Packages.fpdf2
- python312Packages.fpdf2.dist
- python312Packages.llama-index
- python312Packages.llama-index-readers-file
- python312Packages.llama-index-readers-file.dist
- python312Packages.llama-index-readers-s3
- python312Packages.llama-index-readers-s3.dist
- python312Packages.llama-index.dist
- python312Packages.mandown
- python312Packages.mandown.dist
- python312Packages.pypdf
- python312Packages.pypdf.dist
- python312Packages.pypdf.doc
- python312Packages.unstructured
- python312Packages.unstructured-client
- python312Packages.unstructured-client.dist
- python312Packages.unstructured.dist
- python312Packages.xml2rfc
- python312Packages.xml2rfc.dist
- python313Packages.camelot
- python313Packages.camelot.dist
- python313Packages.comicon
- python313Packages.comicon.dist
- python313Packages.django-filingcabinet
- python313Packages.django-filingcabinet.dist
- python313Packages.drafthorse
- python313Packages.drafthorse.dist
- python313Packages.fpdf2
- python313Packages.fpdf2.dist
- python313Packages.llama-index
- python313Packages.llama-index-readers-file
- python313Packages.llama-index-readers-file.dist
- python313Packages.llama-index-readers-s3
- python313Packages.llama-index-readers-s3.dist
- python313Packages.llama-index.dist
- python313Packages.mandown
- python313Packages.mandown.dist
- python313Packages.pypdf
- python313Packages.pypdf.dist
- python313Packages.pypdf.doc
- python313Packages.unstructured
- python313Packages.unstructured-client
- python313Packages.unstructured-client.dist
- python313Packages.unstructured.dist
- xml2rfc (python313Packages.xml2rfc)
- xml2rfc.dist (python313Packages.xml2rfc.dist)
- render50
- render50.dist
- rendercv
- rendercv.dist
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
- tests.writers.data.json
- tests.writers.data.toml
- tests.writers.data.yaml
- tocpdf
- tocpdf.dist
- unstructured-api
