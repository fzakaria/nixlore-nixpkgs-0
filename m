From: "PatrickDaG" <PatrickDaG@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] leptonica: 1.85.0 -> 1.87.0
Date: Sat, 07 Feb 2026 13:42:37 +0000
Message-ID: <445211.c3864527343@nixpkgs.nixlore.dev>
In-Reply-To: <445211@nixpkgs.nixlore.dev>
References: <445211@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445211#issuecomment-3864527343
X-GitHub-Login: PatrickDaG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 445211`
Commit: `31a42f9c03985b025bbae91a6663d5ac548020ee`

---
### `x86_64-linux`

  :x: 21 packages failed to build:

- gscan2pdf
- gscan2pdf.man
- paperwork
- paperwork.dist
- python313Packages.paperwork-backend
- python313Packages.paperwork-backend.dist
- python313Packages.paperwork-shell
- python313Packages.paperwork-shell.dist
- python313Packages.tesserocr
- python313Packages.tesserocr.dist
- python314Packages.paperwork-backend
- python314Packages.paperwork-backend.dist
- python314Packages.paperwork-shell
- python314Packages.paperwork-shell.dist
- python314Packages.tesserocr
- python314Packages.tesserocr.dist
- termpdfpy
- termpdfpy.dist
- weblate
- weblate.dist
- weblate.static

  :white_check_mark: 148 packages built:

- almanah
- apvlv
- arcan
- arcan-all-wrapped
- arcan-wrapped
- arcan.dev
- arcan.lib
- arcan.man
- babeldoc
- babeldoc.dist
- browsr
- browsr.dist
- cardimpose (python313Packages.cardimpose)
- cardimpose.dist (python313Packages.cardimpose.dist)
- cat9-wrapped
- ccextractor
- censor
- cosmic-reader
- crow-translate
- durden-wrapped
- evolution
- evolution-ews
- evolution.man
- evolutionWithPlugins
- gImageReader
- gImageReader-qt
- gnome-frog
- gradia
- howdy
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
- linux-enable-ir-emitter
- lue
- lue.dist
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
- perlPackages.ImageOCRTesseract (perl5Packages.ImageOCRTesseract)
- perlPackages.ImageOCRTesseract.devdoc (perl5Packages.ImageOCRTesseract.devdoc)
- pgsrip
- pgsrip.dist
- pipeworld-wrapped
- plakativ
- plakativ.dist
- prio-wrapped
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
- python313Packages.opencv4Full
- python313Packages.opencv4Full.cxxdev
- python313Packages.opencv4Full.package_tests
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
- python314Packages.argos-translate-files
- python314Packages.argos-translate-files.dist
- python314Packages.cardimpose
- python314Packages.cardimpose.dist
- python314Packages.layoutparser
- python314Packages.layoutparser.dist
- python314Packages.libretranslate
- python314Packages.libretranslate.dist
- python314Packages.llm-pdf-to-images
- python314Packages.llm-pdf-to-images.dist
- python314Packages.ocrmypdf
- python314Packages.ocrmypdf.dist
- python314Packages.opencv4Full
- python314Packages.opencv4Full.cxxdev
- python314Packages.opencv4Full.package_tests
- python314Packages.pdf2docx
- python314Packages.pdf2docx.dist
- python314Packages.pymupdf
- python314Packages.pymupdf.dist
- python314Packages.pymupdf4llm
- python314Packages.pymupdf4llm.dist
- python314Packages.pyocr
- python314Packages.pyocr.dist
- python314Packages.pytesseract
- python314Packages.pytesseract.dist
- python314Packages.pytikz-allefeld
- python314Packages.pytikz-allefeld.dist
- python314Packages.unstructured-inference
- python314Packages.unstructured-inference.dist
- python314Packages.videocr
- python314Packages.videocr.dist
- qt-box-editor
- rlama
- spamassassin
- spamassassin.devdoc
- subtitleedit
- tesseract (tesseract5)
- tesseract3
- tesseract4
- textsnatcher
- tika
- unstructured-api
- utsushi
- vobsub2srt
- xarcan
- zathura (zathuraPkgs.zathuraWrapper)
- zathuraPkgs.zathura_pdf_mupdf

---

Error logs: `x86_64-linux`

gscan2pdf
<pre>t/99_pod.t ....................................
t/99_pod.t .................................... 1/29
t/99_pod.t .................................... 29/29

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
Files=245, Tests=1181, 2115 wallclock secs ( 0.67 usr  0.25 sys + 351.54 cusr 76.35 csys = 428.81 CPU)
Result: FAIL
Failed 2/245 test programs. 2/1181 subtests failed.
make: *** [Makefile:944: test_dynamic] Error 255</pre>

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
Ran 106 tests in 141.107s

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
Ran 24 tests in 545.669s

FAILED (failures=1)</pre>

python314Packages.paperwork-backend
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
Ran 106 tests in 149.001s

FAILED (failures=3, skipped=1)</pre>

python314Packages.tesserocr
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
Ran 24 tests in 1257.757s

FAILED (failures=1)</pre>
