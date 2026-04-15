From: "matteo-pacini" <matteo-pacini@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-25.11] python3Packages.pypdf: 6.9.2 -> 6.10.0
Date: Wed, 15 Apr 2026 23:55:18 +0000
Message-ID: <510407.c4256454086@nixpkgs.nixlore.dev>
In-Reply-To: <510407@nixpkgs.nixlore.dev>
References: <510407@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510407#issuecomment-4256454086
X-GitHub-Login: matteo-pacini
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 510407`
Commit: [`e1f12b2a7c28b99c64c2c616fb2761d12e367dd6`](https://github.com/NixOS/nixpkgs/commit/e1f12b2a7c28b99c64c2c616fb2761d12e367dd6) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/e1f12b2a7c28b99c64c2c616fb2761d12e367dd6..pull/510407/head))
Merge: [`c6d1a694637646f990953d3dee1609623a68437d`](https://github.com/NixOS/nixpkgs/commit/c6d1a694637646f990953d3dee1609623a68437d)

Logs: https://github.com/matteo-pacini/nixpkgs-review-gha/actions/runs/24481148728

---
### `x86_64-linux`

  :fast_forward: 2 packages marked as broken and skipped:

- maigret
- maigret.dist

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
- mdbook-pdf-outline
- mdbook-pdf-outline.dist
- newelle
- open-webui
- open-webui.dist
- pdfposter
- pdfposter.dist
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

  :fast_forward: 2 packages marked as broken and skipped:

- maigret
- maigret.dist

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
- mdbook-pdf-outline
- mdbook-pdf-outline.dist
- newelle
- open-webui
- open-webui.dist
- pdfposter
- pdfposter.dist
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
### `x86_64-darwin` (sandbox = relaxed)

  :x: 4 packages failed to build:

- python312Packages.xhtml2pdf
- python312Packages.xhtml2pdf.dist
- python313Packages.xhtml2pdf
- python313Packages.xhtml2pdf.dist

  :white_check_mark: 108 packages built:

- calibre-web
- calibre-web.dist
- cewler
- cewler.dist
- comic-mandown
- comic-mandown.dist
- diffoscopeMinimal
- diffoscopeMinimal.dist
- diffoscopeMinimal.man
- froide-govplan
- froide-govplan.dist
- mdbook-pdf-outline
- mdbook-pdf-outline.dist
- pdfposter
- pdfposter.dist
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

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 23 packages failed to build:

- python312Packages.llama-index
- python312Packages.llama-index-readers-file
- python312Packages.llama-index-readers-file.dist
- python312Packages.llama-index-readers-s3
- python312Packages.llama-index-readers-s3.dist
- python312Packages.llama-index.dist
- python312Packages.xhtml2pdf
- python312Packages.xhtml2pdf.dist
- python313Packages.llama-index
- python313Packages.llama-index-readers-file
- python313Packages.llama-index-readers-file.dist
- python313Packages.llama-index-readers-s3
- python313Packages.llama-index-readers-s3.dist
- python313Packages.llama-index.dist
- python313Packages.xhtml2pdf
- python313Packages.xhtml2pdf.dist
- tests.dotnet.final-attrs.check-output
- tests.dotnet.final-attrs.override-has-no-effect
- tests.dotnet.final-attrs.override-modifies-output
- tests.dotnet.structured-attrs.check-output
- tests.dotnet.use-dotnet-from-env.fallback
- tests.dotnet.use-dotnet-from-env.use-dotnet-path-env
- tests.dotnet.use-dotnet-from-env.use-dotnet-root-env

  :white_check_mark: 92 packages built:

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
- pdfposter
- pdfposter.dist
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
- tests.dotnet.final-attrs.output-matches-const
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

Error logs: `aarch64-darwin`

tests.dotnet.final-attrs.check-output
<pre>Checking:
buildDotnetModule produces the expected output when called with a recursive function
--- /nix/store/r6mf0frsgv8zndwma1qd5x3i2hrkgg2z-dotnet-final-attrs-test-rec-output
+++ /nix/store/xqb892pg89p4bncy4wlmc9zn8zhxywnb-original-copyright.txt
├── stat {}
│ @@ -1,7 +1,7 @@
│
│    Size: 18        	Blocks: 8          IO Block: 4096   regular file
│ -Device: 1,32	Access: (0444/-r--r--r--)  Uid: (    0/    root)   Gid: (    0/   wheel)
│ +Device: 1,32	Access: (0444/-r--r--r--)  Uid: (    0/    root)   Gid: (  350/  nixbld)
│
│  Modify: 1970-01-01 00:00:01.000000000 +0000

Contents must be equal, but were not!

+: expected,   at /nix/store/xqb892pg89p4bncy4wlmc9zn8zhxywnb-original-copyright.txt
-: unexpected, at /nix/store/r6mf0frsgv8zndwma1qd5x3i2hrkgg2z-dotnet-final-attrs-test-rec-output</pre>

tests.dotnet.final-attrs.override-has-no-effect
<pre>Checking:
buildDotnetModule produces the expected output when called with a recursive function
--- /nix/store/kr2myviaiwhafycgwjnn4sf8109sairb-dotnet-final-attrs-test-override-const-output
+++ /nix/store/xqb892pg89p4bncy4wlmc9zn8zhxywnb-original-copyright.txt
├── stat {}
│ @@ -1,7 +1,7 @@
│
│    Size: 18        	Blocks: 8          IO Block: 4096   regular file
│ -Device: 1,32	Access: (0444/-r--r--r--)  Uid: (    0/    root)   Gid: (    0/   wheel)
│ +Device: 1,32	Access: (0444/-r--r--r--)  Uid: (    0/    root)   Gid: (  350/  nixbld)
│
│  Modify: 1970-01-01 00:00:01.000000000 +0000

Contents must be equal, but were not!

+: expected,   at /nix/store/xqb892pg89p4bncy4wlmc9zn8zhxywnb-original-copyright.txt
-: unexpected, at /nix/store/kr2myviaiwhafycgwjnn4sf8109sairb-dotnet-final-attrs-test-override-const-output</pre>

tests.dotnet.final-attrs.override-modifies-output
<pre>Checking:
buildDotnetModule produces the expected output when called with a recursive function
--- /nix/store/q961lrav6ab1rl1wdacrcpr9n536jyw3-dotnet-final-attrs-test-override-rec-output
+++ /nix/store/g7wrgvsf205vvg4s0v1i66wffw3dav21-overridden-copyright.txt
├── stat {}
│ @@ -1,7 +1,7 @@
│
│    Size: 33        	Blocks: 8          IO Block: 4096   regular file
│ -Device: 1,32	Access: (0444/-r--r--r--)  Uid: (    0/    root)   Gid: (    0/   wheel)
│ +Device: 1,32	Access: (0444/-r--r--r--)  Uid: (    0/    root)   Gid: (  350/  nixbld)
│
│  Modify: 1970-01-01 00:00:01.000000000 +0000

Contents must be equal, but were not!

+: expected,   at /nix/store/g7wrgvsf205vvg4s0v1i66wffw3dav21-overridden-copyright.txt
-: unexpected, at /nix/store/q961lrav6ab1rl1wdacrcpr9n536jyw3-dotnet-final-attrs-test-override-rec-output</pre>

tests.dotnet.structured-attrs.check-output
<pre>Checking:
buildDotnetModule sets AssemblyCopyrightAttribute with structured attributes
--- /nix/store/sfmd669kasrk1r8596xj53vm4imlawvm-dotnet-structured-attrs-test
+++ /nix/store/n2xv5iknz551rwy9lzxgffpzs6qyxjkj-expected-copyright.txt
├── stat {}
│ @@ -1,7 +1,7 @@
│
│    Size: 18        	Blocks: 8          IO Block: 4096   regular file
│ -Device: 1,32	Access: (0444/-r--r--r--)  Uid: (    0/    root)   Gid: (    0/   wheel)
│ +Device: 1,32	Access: (0444/-r--r--r--)  Uid: (    0/    root)   Gid: (  350/  nixbld)
│
│  Modify: 1970-01-01 00:00:01.000000000 +0000

Contents must be equal, but were not!

+: expected,   at /nix/store/n2xv5iknz551rwy9lzxgffpzs6qyxjkj-expected-copyright.txt
-: unexpected, at /nix/store/sfmd669kasrk1r8596xj53vm4imlawvm-dotnet-structured-attrs-test</pre>

tests.dotnet.use-dotnet-from-env.fallback
<pre>Checking:
buildDotnetModule sets fallback DOTNET_ROOT in wrapper
--- /nix/store/ya4rkkbifp12dqz595qr65wmf0qxl837-use-dotnet-from-env-fallback-test
+++ /nix/store/isq1ynkdwd0n7wwrd59z8hnc0www1w6z-dotnet-version.txt
├── stat {}
│ @@ -1,7 +1,7 @@
│
│    Size: 6         	Blocks: 8          IO Block: 4096   regular file
│ -Device: 1,32	Access: (0444/-r--r--r--)  Uid: (    0/    root)   Gid: (    0/   wheel)
│ +Device: 1,32	Access: (0444/-r--r--r--)  Uid: (    0/    root)   Gid: (  350/  nixbld)
│
│  Modify: 1970-01-01 00:00:01.000000000 +0000

Contents must be equal, but were not!

+: expected,   at /nix/store/isq1ynkdwd0n7wwrd59z8hnc0www1w6z-dotnet-version.txt
-: unexpected, at /nix/store/ya4rkkbifp12dqz595qr65wmf0qxl837-use-dotnet-from-env-fallback-test</pre>

tests.dotnet.use-dotnet-from-env.use-dotnet-path-env
<pre>Checking:
buildDotnetModule uses DOTNET_ROOT from dotnet in PATH in wrapper
--- /nix/store/1mp73nf5a85c9p91cm23mr6mh07w8vcz-use-dotnet-from-env-path-test
+++ /nix/store/isq1ynkdwd0n7wwrd59z8hnc0www1w6z-dotnet-version.txt
├── stat {}
│ @@ -1,7 +1,7 @@
│
│    Size: 6         	Blocks: 8          IO Block: 4096   regular file
│ -Device: 1,32	Access: (0444/-r--r--r--)  Uid: (    0/    root)   Gid: (    0/   wheel)
│ +Device: 1,32	Access: (0444/-r--r--r--)  Uid: (    0/    root)   Gid: (  350/  nixbld)
│
│  Modify: 1970-01-01 00:00:01.000000000 +0000

Contents must be equal, but were not!

+: expected,   at /nix/store/isq1ynkdwd0n7wwrd59z8hnc0www1w6z-dotnet-version.txt
-: unexpected, at /nix/store/1mp73nf5a85c9p91cm23mr6mh07w8vcz-use-dotnet-from-env-path-test</pre>

tests.dotnet.use-dotnet-from-env.use-dotnet-root-env
<pre>Checking:
buildDotnetModule uses DOTNET_ROOT from environment in wrapper
--- /nix/store/332fvksq2j2w70j8k1yksj5acbq8js2j-use-dotnet-from-env-root-test
+++ /nix/store/isq1ynkdwd0n7wwrd59z8hnc0www1w6z-dotnet-version.txt
├── stat {}
│ @@ -1,7 +1,7 @@
│
│    Size: 6         	Blocks: 8          IO Block: 4096   regular file
│ -Device: 1,32	Access: (0444/-r--r--r--)  Uid: (    0/    root)   Gid: (    0/   wheel)
│ +Device: 1,32	Access: (0444/-r--r--r--)  Uid: (    0/    root)   Gid: (  350/  nixbld)
│
│  Modify: 1970-01-01 00:00:01.000000000 +0000

Contents must be equal, but were not!

+: expected,   at /nix/store/isq1ynkdwd0n7wwrd59z8hnc0www1w6z-dotnet-version.txt
-: unexpected, at /nix/store/332fvksq2j2w70j8k1yksj5acbq8js2j-use-dotnet-from-env-root-test</pre>
