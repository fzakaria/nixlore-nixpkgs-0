From: "PatrickDaG" <PatrickDaG@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] leptonica: 1.85.0 -> 1.87.0
Date: Wed, 24 Sep 2025 17:12:06 +0000
Message-ID: <445211.c3329915350@nixpkgs.nixlore.dev>
In-Reply-To: <445211@nixpkgs.nixlore.dev>
References: <445211@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445211#issuecomment-3329915350
X-GitHub-Login: PatrickDaG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 445211`
Commit: `18392007cd8ca8745d487aef3e766eab70101a16`

---
### `x86_64-linux`

  :x: 40 packages failed to build:

- docling (python313Packages.docling)
- docling-serve (python313Packages.docling-serve)
- docling-serve.dist (python313Packages.docling-serve.dist)
- docling.dist (python313Packages.docling.dist)
- gscan2pdf
- gscan2pdf.man
- k2pdfopt
- paperwork
- paperwork.dist
- python312Packages.docling
- python312Packages.docling-jobkit
- python312Packages.docling-jobkit.dist
- python312Packages.docling-mcp
- python312Packages.docling-mcp.dist
- python312Packages.docling-serve
- python312Packages.docling-serve.dist
- python312Packages.docling.dist
- python312Packages.llama-index-readers-docling
- python312Packages.llama-index-readers-docling.dist
- python312Packages.paperwork-backend
- python312Packages.paperwork-backend.dist
- python312Packages.paperwork-shell
- python312Packages.paperwork-shell.dist
- python312Packages.tesserocr
- python312Packages.tesserocr.dist
- python313Packages.docling-jobkit
- python313Packages.docling-jobkit.dist
- python313Packages.docling-mcp
- python313Packages.docling-mcp.dist
- python313Packages.llama-index-readers-docling
- python313Packages.llama-index-readers-docling.dist
- python313Packages.paperwork-backend
- python313Packages.paperwork-backend.dist
- python313Packages.paperwork-shell
- python313Packages.paperwork-shell.dist
- python313Packages.tesserocr
- python313Packages.tesserocr.dist
- weblate
- weblate.dist
- weblate.static

  :white_check_mark: 145 packages built:

- almanah
- arcan
- arcan-all-wrapped
- arcan-wrapped
- arcan.dev
- arcan.lib
- arcan.man
- browsr
- browsr.dist
- cardimpose (python313Packages.cardimpose)
- cardimpose.dist (python313Packages.cardimpose.dist)
- cat9-wrapped
- ccextractor
- cosmic-reader
- crow-translate
- durden-wrapped
- evolution
- evolution-ews
- evolutionWithPlugins
- gImageReader
- gImageReader-qt
- gnome-frog
- invoice2data
- invoice2data.dist
- jbig2enc
- kcc
- kcc.dist
- kdePackages.skanpage
- kdePackages.skanpage.debug
- kdePackages.skanpage.dev
- kdePackages.skanpage.devtools
- leptonica
- libretranslate (python313Packages.libretranslate)
- libretranslate.dist (python313Packages.libretranslate.dist)
- manga-cli
- mcomix
- mcomix.dist
- newelle
- normcap
- normcap.dist
- ocrfeeder
- ocrmypdf (python313Packages.ocrmypdf)
- ocrmypdf.dist (python313Packages.ocrmypdf.dist)
- ocrodjvu
- ocrodjvu.dist
- paperless-ngx
- paperless-ngx.dist
- pdfsandwich
- perl538Packages.ImageOCRTesseract
- perl538Packages.ImageOCRTesseract.devdoc
- perlPackages.ImageOCRTesseract (perl540Packages.ImageOCRTesseract)
- perlPackages.ImageOCRTesseract.devdoc (perl540Packages.ImageOCRTesseract.devdoc)
- pgsrip
- pgsrip.dist
- pipeworld-wrapped
- plakativ
- plakativ.dist
- prio-wrapped
- python312Packages.argos-translate-files
- python312Packages.argos-translate-files.dist
- python312Packages.cardimpose
- python312Packages.cardimpose.dist
- python312Packages.layoutparser
- python312Packages.layoutparser.dist
- python312Packages.libretranslate
- python312Packages.libretranslate.dist
- python312Packages.llama-index
- python312Packages.llama-index-readers-file
- python312Packages.llama-index-readers-file.dist
- python312Packages.llama-index-readers-s3
- python312Packages.llama-index-readers-s3.dist
- python312Packages.llama-index.dist
- python312Packages.llm-pdf-to-images
- python312Packages.llm-pdf-to-images.dist
- python312Packages.ocrmypdf
- python312Packages.ocrmypdf.dist
- python312Packages.paddleocr
- python312Packages.paddleocr.dist
- python312Packages.pdf2docx
- python312Packages.pdf2docx.dist
- python312Packages.pymupdf
- python312Packages.pymupdf.dist
- python312Packages.pymupdf4llm
- python312Packages.pymupdf4llm.dist
- python312Packages.pyocr
- python312Packages.pyocr.dist
- python312Packages.pytesseract
- python312Packages.pytesseract.dist
- python312Packages.pytikz-allefeld
- python312Packages.pytikz-allefeld.dist
- python312Packages.svgdigitizer
- python312Packages.svgdigitizer.dist
- python312Packages.unstructured-inference
- python312Packages.unstructured-inference.dist
- python312Packages.videocr
- python312Packages.videocr.dist
- python313Packages.argos-translate-files
- python313Packages.argos-translate-files.dist
- python313Packages.layoutparser
- python313Packages.layoutparser.dist
- python313Packages.llama-index
- python313Packages.llama-index-readers-file
- python313Packages.llama-index-readers-file.dist
- python313Packages.llama-index-readers-s3
- python313Packages.llama-index-readers-s3.dist
- python313Packages.llama-index.dist
- python313Packages.llm-pdf-to-images
- python313Packages.llm-pdf-to-images.dist
- python313Packages.paddleocr
- python313Packages.paddleocr.dist
- python313Packages.pdf2docx
- python313Packages.pdf2docx.dist
- python313Packages.pymupdf
- python313Packages.pymupdf.dist
- python313Packages.pymupdf4llm
- python313Packages.pymupdf4llm.dist
- python313Packages.pyocr
- python313Packages.pyocr.dist
- python313Packages.pytesseract
- python313Packages.pytesseract.dist
- python313Packages.pytikz-allefeld
- python313Packages.pytikz-allefeld.dist
- python313Packages.svgdigitizer
- python313Packages.svgdigitizer.dist
- python313Packages.unstructured-inference
- python313Packages.unstructured-inference.dist
- python313Packages.videocr
- python313Packages.videocr.dist
- qt-box-editor
- rlama
- spamassassin
- spamassassin.devdoc
- subtitleedit
- termpdfpy
- termpdfpy.dist
- tesseract (tesseract5)
- tesseract3
- tesseract4
- textsnatcher
- tika
- unstructured-api
- utsushi
- vobsub2srt
- xarcan
- zathura

---

Error logs: `x86_64-linux`

gscan2pdf
<pre>t/91_critic.t ................................. skipped: Author test.  Set $ENV{TEST_AUTHOR} to a true value to run.
t/99_pod.t ....................................
t/99_pod.t .................................... 1/28

t/99_pod.t .................................... ok

Test Summary Report
-------------------
t/1601_import_DjVu.t                        (Wstat: 65280 (exited 255) Tests: 12 Failed: 1)
  Failed test:  12
  Non-zero exit status: 255
  Parse errors: Bad plan.  You planned 11 tests but ran 12.
t/1604_import_multipage_DjVu.t              (Wstat: 65280 (exited 255) Tests: 3 Failed: 1)
  Failed test:  3
  Non-zero exit status: 255
  Parse errors: Bad plan.  You planned 2 tests but ran 3.
Files=244, Tests=1188, 2026 wallclock secs ( 0.79 usr  0.25 sys + 185.99 cusr 81.80 csys = 268.83 CPU)
Result: FAIL
Failed 2/244 test programs. 2/1188 subtests failed.
make: *** [Makefile:940: test_dynamic] Error 255</pre>

python312Packages.paperwork-backend
<pre>======================================================================
FAIL: test_on_page_get_img_url (tests.model.tests_converted.TestConvertedPdf.test_on_page_get_img_url)
----------------------------------------------------------------------
Traceback (most recent call last):
  File &quot;/build/paperwork-patched-src-2.2.5-source/paperwork-backend/tests/model/tests_converted.py&quot;, line 70, in test_on_page_get_img_url
    self.assertTrue(os.access(pdf, os.R_OK))
AssertionError: False is not true

======================================================================
FAIL: test_sync (tests.model.tests_converted.TestConvertedPdf.test_sync)
----------------------------------------------------------------------
Traceback (most recent call last):
  File &quot;/build/paperwork-patched-src-2.2.5-source/paperwork-backend/tests/model/tests_converted.py&quot;, line 90, in test_sync
    self.assertTrue(os.access(pdf, os.R_OK))
AssertionError: False is not true

----------------------------------------------------------------------
Ran 106 tests in 218.861s

FAILED (failures=3, skipped=1)</pre>

python312Packages.tesserocr
<pre>Executing pythonImportsCheckPhase
Check whether the following modules can be imported: tesserocr
Running phase: unittestCheckPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;unittestCheckPhase&quot; }
Executing unittestCheckPhase
unittest flags: &#x27;&#x27;
.................F......
======================================================================
FAIL: test_recognize (tests.test_api.TestTessBaseApi.test_recognize)
Test Recognize with and without timeout.
----------------------------------------------------------------------
Traceback (most recent call last):
  File &quot;/build/tesserocr-2.8.0/tests/test_api.py&quot;, line 337, in test_recognize
    self.assertTrue(res)
AssertionError: False is not true

----------------------------------------------------------------------
Ran 24 tests in 1675.922s

FAILED (failures=1)</pre>

python313Packages.paperwork-backend
<pre>----------------------------------------------------------------------
Traceback (most recent call last):
  File &quot;/build/paperwork-patched-src-2.2.5-source/paperwork-backend/tests/model/tests_converted.py&quot;, line 70, in test_on_page_get_img_url
    self.assertTrue(os.access(pdf, os.R_OK))
    ~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^
AssertionError: False is not true

======================================================================
FAIL: test_sync (tests.model.tests_converted.TestConvertedPdf.test_sync)
----------------------------------------------------------------------
Traceback (most recent call last):
  File &quot;/build/paperwork-patched-src-2.2.5-source/paperwork-backend/tests/model/tests_converted.py&quot;, line 90, in test_sync
    self.assertTrue(os.access(pdf, os.R_OK))
    ~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^
AssertionError: False is not true

----------------------------------------------------------------------
Ran 106 tests in 198.055s

FAILED (failures=3, skipped=1)</pre>

python313Packages.tesserocr
<pre>Check whether the following modules can be imported: tesserocr
Running phase: unittestCheckPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;unittestCheckPhase&quot; }
Executing unittestCheckPhase
unittest flags: &#x27;&#x27;
.................F......
======================================================================
FAIL: test_recognize (tests.test_api.TestTessBaseApi.test_recognize)
Test Recognize with and without timeout.
----------------------------------------------------------------------
Traceback (most recent call last):
  File &quot;/build/tesserocr-2.8.0/tests/test_api.py&quot;, line 337, in test_recognize
    self.assertTrue(res)
    ~~~~~~~~~~~~~~~^^^^^
AssertionError: False is not true

----------------------------------------------------------------------
Ran 24 tests in 1698.450s

FAILED (failures=1)</pre>
