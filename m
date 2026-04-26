From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pypdf: 6.10.0 -> 6.10.2
Date: Sun, 26 Apr 2026 06:14:27 +0000
Message-ID: <512060.c4321406727@nixpkgs.nixlore.dev>
In-Reply-To: <512060@nixpkgs.nixlore.dev>
References: <512060@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512060#issuecomment-4321406727
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 512060`
Commit: `2d72672d154424893643ab8999daa3d2df1aaecb`

---
### `x86_64-linux`

  :fast_forward: 2 packages marked as broken and skipped:

- maigret
- maigret.dist

  :x: 6 packages failed to build:

- calibre-web
- calibre-web.dist
- diffoscope
- diffoscope.dist
- diffoscope.man
- tests.writers.data.toml

  :white_check_mark: 140 packages built:

- cewler
- cewler.dist
- comic-mandown
- comic-mandown.dist
- diffoscopeMinimal
- diffoscopeMinimal.dist
- diffoscopeMinimal.man
- froide
- froide-govplan
- froide-govplan.dist
- froide.dist
- home-assistant-custom-components.waste_collection_schedule
- inventree
- inventree.dist
- komikku
- md2pdf
- md2pdf.dist
- mdbook-pdf-outline
- mdbook-pdf-outline.dist
- newelle
- ocrmypdf (python313Packages.ocrmypdf)
- ocrmypdf.dist (python313Packages.ocrmypdf.dist)
- odoo18
- odoo18.dist
- open-webui
- open-webui.dist
- paperless-ngx
- paperless-ngx.dist
- pdfding
- pdfding.dist
- pdfposter
- pdfposter.dist
- pretix
- pretix.dist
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
- python313Packages.html2pdf4doc
- python313Packages.html2pdf4doc.dist
- python313Packages.llama-index-readers-file
- python313Packages.llama-index-readers-file.dist
- python313Packages.llama-index-readers-s3
- python313Packages.llama-index-readers-s3.dist
- python313Packages.mandown
- python313Packages.mandown.dist
- python313Packages.md2pdf
- python313Packages.md2pdf.dist
- python313Packages.ocrmypdf_16
- python313Packages.ocrmypdf_16.dist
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
- python314Packages.camelot
- python314Packages.camelot.dist
- python314Packages.comicon
- python314Packages.comicon.dist
- python314Packages.django-filingcabinet
- python314Packages.django-filingcabinet.dist
- python314Packages.drafthorse
- python314Packages.drafthorse.dist
- python314Packages.fpdf2
- python314Packages.fpdf2.dist
- python314Packages.html2pdf4doc
- python314Packages.html2pdf4doc.dist
- python314Packages.mandown
- python314Packages.mandown.dist
- python314Packages.md2pdf
- python314Packages.md2pdf.dist
- python314Packages.ocrmypdf
- python314Packages.ocrmypdf.dist
- python314Packages.ocrmypdf_16
- python314Packages.ocrmypdf_16.dist
- python314Packages.pypdf
- python314Packages.pypdf.dist
- python314Packages.pypdf.doc
- python314Packages.unstructured
- python314Packages.unstructured-client
- python314Packages.unstructured-client.dist
- python314Packages.unstructured.dist
- python314Packages.xhtml2pdf
- python314Packages.xhtml2pdf.dist
- python314Packages.xml2rfc
- python314Packages.xml2rfc.dist
- render50
- render50.dist
- sasview
- sasview.dist
- strictdoc
- strictdoc.dist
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
- tests.writers.data.yaml
- tocpdf
- tocpdf.dist
- typ2docx
- typ2docx.dist
- unstructured-api

---

Error logs: `x86_64-linux`

calibre-web
<pre>adding &#x27;calibreweb/cps/translations/zh_Hant_TW/LC_MESSAGES/messages.mo&#x27;
adding &#x27;calibreweb/cps/translations/zh_Hant_TW/LC_MESSAGES/messages.po&#x27;
adding &#x27;calibreweb-0.6.27b0.dist-info/licenses/LICENSE&#x27;
adding &#x27;calibreweb-0.6.27b0.dist-info/METADATA&#x27;
adding &#x27;calibreweb-0.6.27b0.dist-info/WHEEL&#x27;
adding &#x27;calibreweb-0.6.27b0.dist-info/entry_points.txt&#x27;
adding &#x27;calibreweb-0.6.27b0.dist-info/top_level.txt&#x27;
adding &#x27;calibreweb-0.6.27b0.dist-info/RECORD&#x27;
removing build/bdist.linux-x86_64/wheel
Successfully built calibreweb-0.6.27b0-py3-none-any.whl
Finished creating a wheel...
/build/source/dist /build/source
Unpacking to: unpacked/calibreweb-0.6.27b0...OK
Repacking wheel as ./calibreweb-0.6.27b0-py3-none-any.whl...OK
/build/source
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for calibreweb-0.6.27b0-py3-none-any.whl
  - requests&lt;2.33.0,&gt;=2.32.0 not satisfied by version 2.33.1</pre>

tests.writers.data.toml
<pre>copying path &#x27;/nix/store/xsns9288yiwsnzfdrrz79wfkdbd3cnza-python3.13-jsbeautifier-1.15.4&#x27; from &#x27;https://cache.nixos.org&#x27;...
copying path &#x27;/nix/store/gfk8rxrzhmzdzg7w1fipw0vk6h1nn97b-sng-1.1.1&#x27; from &#x27;https://cache.nixos.org&#x27;...
copying path &#x27;/nix/store/illfdp9lfa7va4rv9zjc71689gpzngq9-python3.13-tlsh-3.19.1&#x27; from &#x27;https://cache.nixos.org&#x27;...
copying path &#x27;/nix/store/zxh53hjgi7x4fp4p57pqg0j8ld9a1c8x-pgpdump-0.37&#x27; from &#x27;https://cache.nixos.org&#x27;...
copying path &#x27;/nix/store/y6ns1r00rak40z2vcjqyg2xjlziwmzv5-python3-3.13.12-env&#x27; from &#x27;https://cache.nixos.org&#x27;...
copying path &#x27;/nix/store/rs6w0lfj20c24wq09fs814qdrznzx3mi-binutils-2.46&#x27; from &#x27;https://cache.nixos.org&#x27;...
copying path &#x27;/nix/store/78dv0asfaswbzp4acskjybdx4amznxcg-fontforge-20251009&#x27; from &#x27;https://cache.nixos.org&#x27;...
copying path &#x27;/nix/store/56v51b6ylxq39yh7i4w082rv46bh8qfp-rpm-4.20.1&#x27; from &#x27;https://cache.nixos.org&#x27;...
Checking:
data.toml matches
--- /nix/store/na3dif5gswax1ah0m80br4zb2mh0v3if-data.toml
+++ /nix/store/3qxcvah7pbcq318q7hl083bw084hl1r7-data.toml-expected
@@ -1 +1 @@
-hello = &#x27;world&#x27;
+hello = &quot;world&quot;

Contents must be equal, but were not!

+: expected,   at /nix/store/3qxcvah7pbcq318q7hl083bw084hl1r7-data.toml-expected
-: unexpected, at /nix/store/na3dif5gswax1ah0m80br4zb2mh0v3if-data.toml</pre>
