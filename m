From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python313Packages.reportlab: 4.4.1 -> 4.4.3
Date: Sun, 17 Aug 2025 03:41:49 +0000
Message-ID: <429340.c3194102246@nixpkgs.nixlore.dev>
In-Reply-To: <429340@nixpkgs.nixlore.dev>
References: <429340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429340#issuecomment-3194102246
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 429340`

Logs: https://github.com/Sigmanificient/nixpkgs-review-gha/actions/runs/17015843139

---
### `x86_64-linux`

  :x: 4 packages failed to build:

- froide (python313Packages.froide)
- froide.dist (python313Packages.froide.dist)
- python312Packages.froide
- python312Packages.froide.dist

  :white_check_mark: 129 packages built:

- actdiag (python313Packages.actdiag)
- actdiag.dist (python313Packages.actdiag.dist)
- asciidoc-full-with-plugins
- asciidoc-full-with-plugins.dist
- blockdiag (python313Packages.blockdiag)
- blockdiag.dist (python313Packages.blockdiag.dist)
- calibre-web
- calibre-web.dist
- cups-kyocera-3500-4500
- cups-kyodialog
- cve-bin-tool
- cve-bin-tool.dist
- froide-govplan
- froide-govplan.dist
- gradience
- hocr-tools (python313Packages.hocr-tools)
- hocr-tools.dist (python313Packages.hocr-tools.dist)
- hplip
- hplipWithPlugin
- lasuite-docs
- lasuite-docs.dist
- lasuite-meet
- lasuite-meet.dist
- maigret
- maigret.dist
- nwdiag (python313Packages.nwdiag)
- nwdiag.dist (python313Packages.nwdiag.dist)
- ocrfeeder
- ocrmypdf (python313Packages.ocrmypdf)
- ocrmypdf.dist (python313Packages.ocrmypdf.dist)
- odoo
- odoo.dist
- odoo16
- odoo16.dist
- odoo17
- odoo17.dist
- paperless-asn-qr-codes
- paperless-asn-qr-codes.dist
- paperless-ngx
- paperless-ngx.dist
- pretalx
- pretalx.dist
- pretalx.static
- pretix
- pretix.dist
- python312Packages.actdiag
- python312Packages.actdiag.dist
- python312Packages.blockdiag
- python312Packages.blockdiag.dist
- python312Packages.cnvkit
- python312Packages.cnvkit.dist
- python312Packages.django-filer
- python312Packages.django-filer.dist
- python312Packages.django-filingcabinet
- python312Packages.django-filingcabinet.dist
- python312Packages.easy-thumbnails
- python312Packages.easy-thumbnails.dist
- python312Packages.flask-dance
- python312Packages.flask-dance.dist
- python312Packages.hocr-tools
- python312Packages.hocr-tools.dist
- python312Packages.nwdiag
- python312Packages.nwdiag.dist
- python312Packages.ocrmypdf
- python312Packages.ocrmypdf.dist
- python312Packages.pdfrw2
- python312Packages.pdfrw2.dist
- python312Packages.reportlab
- python312Packages.reportlab-qrcode
- python312Packages.reportlab-qrcode.dist
- python312Packages.reportlab.dist
- python312Packages.rmrl
- python312Packages.rmrl.dist
- python312Packages.rst2pdf
- python312Packages.rst2pdf.dist
- python312Packages.rst2pdf.man
- python312Packages.seqdiag
- python312Packages.seqdiag.dist
- python312Packages.sphinxcontrib-actdiag
- python312Packages.sphinxcontrib-actdiag.dist
- python312Packages.sphinxcontrib-blockdiag
- python312Packages.sphinxcontrib-blockdiag.dist
- python312Packages.sphinxcontrib-nwdiag
- python312Packages.sphinxcontrib-nwdiag.dist
- python312Packages.sphinxcontrib-seqdiag
- python312Packages.sphinxcontrib-seqdiag.dist
- python312Packages.svglib
- python312Packages.svglib.dist
- python312Packages.xhtml2pdf
- python312Packages.xhtml2pdf.dist
- python313Packages.cnvkit
- python313Packages.cnvkit.dist
- python313Packages.django-filer
- python313Packages.django-filer.dist
- python313Packages.django-filingcabinet
- python313Packages.django-filingcabinet.dist
- python313Packages.easy-thumbnails
- python313Packages.easy-thumbnails.dist
- python313Packages.flask-dance
- python313Packages.flask-dance.dist
- python313Packages.pdfrw2
- python313Packages.pdfrw2.dist
- python313Packages.reportlab
- python313Packages.reportlab-qrcode
- python313Packages.reportlab-qrcode.dist
- python313Packages.reportlab.dist
- python313Packages.rmrl
- python313Packages.rmrl.dist
- rst2pdf (python313Packages.rst2pdf)
- rst2pdf.dist (python313Packages.rst2pdf.dist)
- rst2pdf.man (python313Packages.rst2pdf.man)
- seqdiag (python313Packages.seqdiag)
- seqdiag.dist (python313Packages.seqdiag.dist)
- python313Packages.sphinxcontrib-actdiag
- python313Packages.sphinxcontrib-actdiag.dist
- python313Packages.sphinxcontrib-blockdiag
- python313Packages.sphinxcontrib-blockdiag.dist
- python313Packages.sphinxcontrib-nwdiag
- python313Packages.sphinxcontrib-nwdiag.dist
- python313Packages.sphinxcontrib-seqdiag
- python313Packages.sphinxcontrib-seqdiag.dist
- python313Packages.svglib
- python313Packages.svglib.dist
- python313Packages.xhtml2pdf
- python313Packages.xhtml2pdf.dist
- rmfuse
- rmfuse.dist
- trelby
- trelby.dist

---

Error logs: `x86_64-linux`

froide
<pre>checking for references to /build/ in /nix/store/5zr5xv77awhsrgkqz4ffbhbhk5jm6n1h-froide-0-unstable-2025-07-01-dist...
patching script interpreter paths in /nix/store/5zr5xv77awhsrgkqz4ffbhbhk5jm6n1h-froide-0-unstable-2025-07-01-dist
Rewriting #! /nix/store/gkwbw9nzbkbz298njbn3577zmrnglbbi-bash-5.3p0/bin/bash -e to #!/nix/store/9yh9ak97gn659bk4d3n411fx6c0ng7s2-python3-3.13.5
Executing pythonRemoveTestsDir
Finished executing pythonRemoveTestsDir
Running phase: installCheckPhase
@nix { "action": "setPhase", "phase": "installCheckPhase" }
no Makefile or custom installCheckPhase, doing nothing
Running phase: pythonCatchConflictsPhase
@nix { "action": "setPhase", "phase": "pythonCatchConflictsPhase" }
Running phase: pythonRemoveBinBytecodePhase
@nix { "action": "setPhase", "phase": "pythonRemoveBinBytecodePhase" }
Running phase: pythonImportsCheckPhase
@nix { "action": "setPhase", "phase": "pythonImportsCheckPhase" }
Executing pythonImportsCheckPhase
Running phase: pytestCheckPhase
@nix { "action": "setPhase", "phase": "pytestCheckPhase" }
Executing pytestCheckPhase
/nix/store/1shr16l4v98qqiv196r9i9pjwzrsnhd0-postgresql-test-hook/nix-support/setup-hook: line 52: type: initdb: not found
initdb not found. Did you add postgresql to the nativeCheckInputs?</pre>

python312Packages.froide
<pre>checking for references to /build/ in /nix/store/haflxr08vqkwb0pxp5wl00jfpyzi5mcq-froide-0-unstable-2025-07-01-dist...
patching script interpreter paths in /nix/store/haflxr08vqkwb0pxp5wl00jfpyzi5mcq-froide-0-unstable-2025-07-01-dist
Rewriting #! /nix/store/gkwbw9nzbkbz298njbn3577zmrnglbbi-bash-5.3p0/bin/bash -e to #!/nix/store/2i76abyx06asxr2k3rgsp8zx647qj38h-python3-3.12.11
Executing pythonRemoveTestsDir
Finished executing pythonRemoveTestsDir
Running phase: installCheckPhase
@nix { "action": "setPhase", "phase": "installCheckPhase" }
no Makefile or custom installCheckPhase, doing nothing
Running phase: pythonCatchConflictsPhase
@nix { "action": "setPhase", "phase": "pythonCatchConflictsPhase" }
Running phase: pythonRemoveBinBytecodePhase
@nix { "action": "setPhase", "phase": "pythonRemoveBinBytecodePhase" }
Running phase: pythonImportsCheckPhase
@nix { "action": "setPhase", "phase": "pythonImportsCheckPhase" }
Executing pythonImportsCheckPhase
Running phase: pytestCheckPhase
@nix { "action": "setPhase", "phase": "pytestCheckPhase" }
Executing pytestCheckPhase
/nix/store/1shr16l4v98qqiv196r9i9pjwzrsnhd0-postgresql-test-hook/nix-support/setup-hook: line 52: type: initdb: not found
initdb not found. Did you add postgresql to the nativeCheckInputs?</pre>

---
### `aarch64-linux`

  :x: 4 packages failed to build:

- froide (python313Packages.froide)
- froide.dist (python313Packages.froide.dist)
- python312Packages.froide
- python312Packages.froide.dist

  :white_check_mark: 127 packages built:

- actdiag (python313Packages.actdiag)
- actdiag.dist (python313Packages.actdiag.dist)
- asciidoc-full-with-plugins
- asciidoc-full-with-plugins.dist
- blockdiag (python313Packages.blockdiag)
- blockdiag.dist (python313Packages.blockdiag.dist)
- calibre-web
- calibre-web.dist
- cve-bin-tool
- cve-bin-tool.dist
- froide-govplan
- froide-govplan.dist
- gradience
- hocr-tools (python313Packages.hocr-tools)
- hocr-tools.dist (python313Packages.hocr-tools.dist)
- hplip
- hplipWithPlugin
- lasuite-docs
- lasuite-docs.dist
- lasuite-meet
- lasuite-meet.dist
- maigret
- maigret.dist
- nwdiag (python313Packages.nwdiag)
- nwdiag.dist (python313Packages.nwdiag.dist)
- ocrfeeder
- ocrmypdf (python313Packages.ocrmypdf)
- ocrmypdf.dist (python313Packages.ocrmypdf.dist)
- odoo
- odoo.dist
- odoo16
- odoo16.dist
- odoo17
- odoo17.dist
- paperless-asn-qr-codes
- paperless-asn-qr-codes.dist
- paperless-ngx
- paperless-ngx.dist
- pretalx
- pretalx.dist
- pretalx.static
- pretix
- pretix.dist
- python312Packages.actdiag
- python312Packages.actdiag.dist
- python312Packages.blockdiag
- python312Packages.blockdiag.dist
- python312Packages.cnvkit
- python312Packages.cnvkit.dist
- python312Packages.django-filer
- python312Packages.django-filer.dist
- python312Packages.django-filingcabinet
- python312Packages.django-filingcabinet.dist
- python312Packages.easy-thumbnails
- python312Packages.easy-thumbnails.dist
- python312Packages.flask-dance
- python312Packages.flask-dance.dist
- python312Packages.hocr-tools
- python312Packages.hocr-tools.dist
- python312Packages.nwdiag
- python312Packages.nwdiag.dist
- python312Packages.ocrmypdf
- python312Packages.ocrmypdf.dist
- python312Packages.pdfrw2
- python312Packages.pdfrw2.dist
- python312Packages.reportlab
- python312Packages.reportlab-qrcode
- python312Packages.reportlab-qrcode.dist
- python312Packages.reportlab.dist
- python312Packages.rmrl
- python312Packages.rmrl.dist
- python312Packages.rst2pdf
- python312Packages.rst2pdf.dist
- python312Packages.rst2pdf.man
- python312Packages.seqdiag
- python312Packages.seqdiag.dist
- python312Packages.sphinxcontrib-actdiag
- python312Packages.sphinxcontrib-actdiag.dist
- python312Packages.sphinxcontrib-blockdiag
- python312Packages.sphinxcontrib-blockdiag.dist
- python312Packages.sphinxcontrib-nwdiag
- python312Packages.sphinxcontrib-nwdiag.dist
- python312Packages.sphinxcontrib-seqdiag
- python312Packages.sphinxcontrib-seqdiag.dist
- python312Packages.svglib
- python312Packages.svglib.dist
- python312Packages.xhtml2pdf
- python312Packages.xhtml2pdf.dist
- python313Packages.cnvkit
- python313Packages.cnvkit.dist
- python313Packages.django-filer
- python313Packages.django-filer.dist
- python313Packages.django-filingcabinet
- python313Packages.django-filingcabinet.dist
- python313Packages.easy-thumbnails
- python313Packages.easy-thumbnails.dist
- python313Packages.flask-dance
- python313Packages.flask-dance.dist
- python313Packages.pdfrw2
- python313Packages.pdfrw2.dist
- python313Packages.reportlab
- python313Packages.reportlab-qrcode
- python313Packages.reportlab-qrcode.dist
- python313Packages.reportlab.dist
- python313Packages.rmrl
- python313Packages.rmrl.dist
- rst2pdf (python313Packages.rst2pdf)
- rst2pdf.dist (python313Packages.rst2pdf.dist)
- rst2pdf.man (python313Packages.rst2pdf.man)
- seqdiag (python313Packages.seqdiag)
- seqdiag.dist (python313Packages.seqdiag.dist)
- python313Packages.sphinxcontrib-actdiag
- python313Packages.sphinxcontrib-actdiag.dist
- python313Packages.sphinxcontrib-blockdiag
- python313Packages.sphinxcontrib-blockdiag.dist
- python313Packages.sphinxcontrib-nwdiag
- python313Packages.sphinxcontrib-nwdiag.dist
- python313Packages.sphinxcontrib-seqdiag
- python313Packages.sphinxcontrib-seqdiag.dist
- python313Packages.svglib
- python313Packages.svglib.dist
- python313Packages.xhtml2pdf
- python313Packages.xhtml2pdf.dist
- rmfuse
- rmfuse.dist
- trelby
- trelby.dist

---

Error logs: `aarch64-linux`

froide
<pre>checking for references to /build/ in /nix/store/7mcizp069i4v458y7yi95px650m7i808-froide-0-unstable-2025-07-01-dist...
patching script interpreter paths in /nix/store/7mcizp069i4v458y7yi95px650m7i808-froide-0-unstable-2025-07-01-dist
Rewriting #! /nix/store/7z7zi55hb1kck2sm4jx0sbcbwcmajyrh-bash-5.3p0/bin/bash -e to #!/nix/store/cr7c6cf8y7sbqwq9bj7lrm977x7c4mv9-python3-3.13.5
Executing pythonRemoveTestsDir
Finished executing pythonRemoveTestsDir
Running phase: installCheckPhase
@nix { "action": "setPhase", "phase": "installCheckPhase" }
no Makefile or custom installCheckPhase, doing nothing
Running phase: pythonCatchConflictsPhase
@nix { "action": "setPhase", "phase": "pythonCatchConflictsPhase" }
Running phase: pythonRemoveBinBytecodePhase
@nix { "action": "setPhase", "phase": "pythonRemoveBinBytecodePhase" }
Running phase: pythonImportsCheckPhase
@nix { "action": "setPhase", "phase": "pythonImportsCheckPhase" }
Executing pythonImportsCheckPhase
Running phase: pytestCheckPhase
@nix { "action": "setPhase", "phase": "pytestCheckPhase" }
Executing pytestCheckPhase
/nix/store/vwvgyinbmk23bz2paz3szlkar7ckz3bp-postgresql-test-hook/nix-support/setup-hook: line 52: type: initdb: not found
initdb not found. Did you add postgresql to the nativeCheckInputs?</pre>

python312Packages.froide
<pre>checking for references to /build/ in /nix/store/ga4hcbdiqg46sm1252p8wypq69f0wrb4-froide-0-unstable-2025-07-01-dist...
patching script interpreter paths in /nix/store/ga4hcbdiqg46sm1252p8wypq69f0wrb4-froide-0-unstable-2025-07-01-dist
Rewriting #! /nix/store/7z7zi55hb1kck2sm4jx0sbcbwcmajyrh-bash-5.3p0/bin/bash -e to #!/nix/store/4k1n9qx7di8k7p2fq14phwhw9bzdfzki-python3-3.12.11
Executing pythonRemoveTestsDir
Finished executing pythonRemoveTestsDir
Running phase: installCheckPhase
@nix { "action": "setPhase", "phase": "installCheckPhase" }
no Makefile or custom installCheckPhase, doing nothing
Running phase: pythonCatchConflictsPhase
@nix { "action": "setPhase", "phase": "pythonCatchConflictsPhase" }
Running phase: pythonRemoveBinBytecodePhase
@nix { "action": "setPhase", "phase": "pythonRemoveBinBytecodePhase" }
Running phase: pythonImportsCheckPhase
@nix { "action": "setPhase", "phase": "pythonImportsCheckPhase" }
Executing pythonImportsCheckPhase
Running phase: pytestCheckPhase
@nix { "action": "setPhase", "phase": "pytestCheckPhase" }
Executing pytestCheckPhase
/nix/store/vwvgyinbmk23bz2paz3szlkar7ckz3bp-postgresql-test-hook/nix-support/setup-hook: line 52: type: initdb: not found
initdb not found. Did you add postgresql to the nativeCheckInputs?</pre>

---
### `x86_64-darwin` (sandbox = true)

  :x: 3 packages failed to build:

- asciidoc-full-with-plugins
- asciidoc-full-with-plugins.dist
- gradience

  :white_check_mark: 102 packages built:

- actdiag (python313Packages.actdiag)
- actdiag.dist (python313Packages.actdiag.dist)
- blockdiag (python313Packages.blockdiag)
- blockdiag.dist (python313Packages.blockdiag.dist)
- calibre-web
- calibre-web.dist
- cve-bin-tool
- cve-bin-tool.dist
- hocr-tools (python313Packages.hocr-tools)
- hocr-tools.dist (python313Packages.hocr-tools.dist)
- nwdiag (python313Packages.nwdiag)
- nwdiag.dist (python313Packages.nwdiag.dist)
- ocrmypdf (python313Packages.ocrmypdf)
- ocrmypdf.dist (python313Packages.ocrmypdf.dist)
- odoo
- odoo.dist
- odoo16
- odoo16.dist
- odoo17
- odoo17.dist
- paperless-asn-qr-codes
- paperless-asn-qr-codes.dist
- python312Packages.actdiag
- python312Packages.actdiag.dist
- python312Packages.blockdiag
- python312Packages.blockdiag.dist
- python312Packages.cnvkit
- python312Packages.cnvkit.dist
- python312Packages.django-filer
- python312Packages.django-filer.dist
- python312Packages.django-filingcabinet
- python312Packages.django-filingcabinet.dist
- python312Packages.easy-thumbnails
- python312Packages.easy-thumbnails.dist
- python312Packages.flask-dance
- python312Packages.flask-dance.dist
- python312Packages.hocr-tools
- python312Packages.hocr-tools.dist
- python312Packages.nwdiag
- python312Packages.nwdiag.dist
- python312Packages.ocrmypdf
- python312Packages.ocrmypdf.dist
- python312Packages.pdfrw2
- python312Packages.pdfrw2.dist
- python312Packages.reportlab
- python312Packages.reportlab-qrcode
- python312Packages.reportlab-qrcode.dist
- python312Packages.reportlab.dist
- python312Packages.rmrl
- python312Packages.rmrl.dist
- python312Packages.rst2pdf
- python312Packages.rst2pdf.dist
- python312Packages.rst2pdf.man
- python312Packages.seqdiag
- python312Packages.seqdiag.dist
- python312Packages.sphinxcontrib-actdiag
- python312Packages.sphinxcontrib-actdiag.dist
- python312Packages.sphinxcontrib-blockdiag
- python312Packages.sphinxcontrib-blockdiag.dist
- python312Packages.sphinxcontrib-nwdiag
- python312Packages.sphinxcontrib-nwdiag.dist
- python312Packages.sphinxcontrib-seqdiag
- python312Packages.sphinxcontrib-seqdiag.dist
- python312Packages.svglib
- python312Packages.svglib.dist
- python312Packages.xhtml2pdf
- python312Packages.xhtml2pdf.dist
- python313Packages.cnvkit
- python313Packages.cnvkit.dist
- python313Packages.django-filer
- python313Packages.django-filer.dist
- python313Packages.django-filingcabinet
- python313Packages.django-filingcabinet.dist
- python313Packages.easy-thumbnails
- python313Packages.easy-thumbnails.dist
- python313Packages.flask-dance
- python313Packages.flask-dance.dist
- python313Packages.pdfrw2
- python313Packages.pdfrw2.dist
- python313Packages.reportlab
- python313Packages.reportlab-qrcode
- python313Packages.reportlab-qrcode.dist
- python313Packages.reportlab.dist
- python313Packages.rmrl
- python313Packages.rmrl.dist
- rst2pdf (python313Packages.rst2pdf)
- rst2pdf.dist (python313Packages.rst2pdf.dist)
- rst2pdf.man (python313Packages.rst2pdf.man)
- seqdiag (python313Packages.seqdiag)
- seqdiag.dist (python313Packages.seqdiag.dist)
- python313Packages.sphinxcontrib-actdiag
- python313Packages.sphinxcontrib-actdiag.dist
- python313Packages.sphinxcontrib-blockdiag
- python313Packages.sphinxcontrib-blockdiag.dist
- python313Packages.sphinxcontrib-nwdiag
- python313Packages.sphinxcontrib-nwdiag.dist
- python313Packages.sphinxcontrib-seqdiag
- python313Packages.sphinxcontrib-seqdiag.dist
- python313Packages.svglib
- python313Packages.svglib.dist
- python313Packages.xhtml2pdf
- python313Packages.xhtml2pdf.dist

---
### `aarch64-darwin` (sandbox = true)

  :x: 3 packages failed to build:

- asciidoc-full-with-plugins
- asciidoc-full-with-plugins.dist
- gradience

  :white_check_mark: 96 packages built:

- actdiag (python313Packages.actdiag)
- actdiag.dist (python313Packages.actdiag.dist)
- blockdiag (python313Packages.blockdiag)
- blockdiag.dist (python313Packages.blockdiag.dist)
- calibre-web
- calibre-web.dist
- cve-bin-tool
- cve-bin-tool.dist
- hocr-tools (python313Packages.hocr-tools)
- hocr-tools.dist (python313Packages.hocr-tools.dist)
- nwdiag (python313Packages.nwdiag)
- nwdiag.dist (python313Packages.nwdiag.dist)
- ocrmypdf (python313Packages.ocrmypdf)
- ocrmypdf.dist (python313Packages.ocrmypdf.dist)
- paperless-asn-qr-codes
- paperless-asn-qr-codes.dist
- python312Packages.actdiag
- python312Packages.actdiag.dist
- python312Packages.blockdiag
- python312Packages.blockdiag.dist
- python312Packages.cnvkit
- python312Packages.cnvkit.dist
- python312Packages.django-filer
- python312Packages.django-filer.dist
- python312Packages.django-filingcabinet
- python312Packages.django-filingcabinet.dist
- python312Packages.easy-thumbnails
- python312Packages.easy-thumbnails.dist
- python312Packages.flask-dance
- python312Packages.flask-dance.dist
- python312Packages.hocr-tools
- python312Packages.hocr-tools.dist
- python312Packages.nwdiag
- python312Packages.nwdiag.dist
- python312Packages.ocrmypdf
- python312Packages.ocrmypdf.dist
- python312Packages.pdfrw2
- python312Packages.pdfrw2.dist
- python312Packages.reportlab
- python312Packages.reportlab-qrcode
- python312Packages.reportlab-qrcode.dist
- python312Packages.reportlab.dist
- python312Packages.rmrl
- python312Packages.rmrl.dist
- python312Packages.rst2pdf
- python312Packages.rst2pdf.dist
- python312Packages.rst2pdf.man
- python312Packages.seqdiag
- python312Packages.seqdiag.dist
- python312Packages.sphinxcontrib-actdiag
- python312Packages.sphinxcontrib-actdiag.dist
- python312Packages.sphinxcontrib-blockdiag
- python312Packages.sphinxcontrib-blockdiag.dist
- python312Packages.sphinxcontrib-nwdiag
- python312Packages.sphinxcontrib-nwdiag.dist
- python312Packages.sphinxcontrib-seqdiag
- python312Packages.sphinxcontrib-seqdiag.dist
- python312Packages.svglib
- python312Packages.svglib.dist
- python312Packages.xhtml2pdf
- python312Packages.xhtml2pdf.dist
- python313Packages.cnvkit
- python313Packages.cnvkit.dist
- python313Packages.django-filer
- python313Packages.django-filer.dist
- python313Packages.django-filingcabinet
- python313Packages.django-filingcabinet.dist
- python313Packages.easy-thumbnails
- python313Packages.easy-thumbnails.dist
- python313Packages.flask-dance
- python313Packages.flask-dance.dist
- python313Packages.pdfrw2
- python313Packages.pdfrw2.dist
- python313Packages.reportlab
- python313Packages.reportlab-qrcode
- python313Packages.reportlab-qrcode.dist
- python313Packages.reportlab.dist
- python313Packages.rmrl
- python313Packages.rmrl.dist
- rst2pdf (python313Packages.rst2pdf)
- rst2pdf.dist (python313Packages.rst2pdf.dist)
- rst2pdf.man (python313Packages.rst2pdf.man)
- seqdiag (python313Packages.seqdiag)
- seqdiag.dist (python313Packages.seqdiag.dist)
- python313Packages.sphinxcontrib-actdiag
- python313Packages.sphinxcontrib-actdiag.dist
- python313Packages.sphinxcontrib-blockdiag
- python313Packages.sphinxcontrib-blockdiag.dist
- python313Packages.sphinxcontrib-nwdiag
- python313Packages.sphinxcontrib-nwdiag.dist
- python313Packages.sphinxcontrib-seqdiag
- python313Packages.sphinxcontrib-seqdiag.dist
- python313Packages.svglib
- python313Packages.svglib.dist
- python313Packages.xhtml2pdf
- python313Packages.xhtml2pdf.dist
