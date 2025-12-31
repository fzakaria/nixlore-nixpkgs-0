From: "PatrickDaG" <PatrickDaG@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tesseract: 5.5.1 -> 5.5.2
Date: Wed, 31 Dec 2025 19:50:47 +0000
Message-ID: <474729.c3702803271@nixpkgs.nixlore.dev>
In-Reply-To: <474729@nixpkgs.nixlore.dev>
References: <474729@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474729#issuecomment-3702803271
X-GitHub-Login: PatrickDaG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 474729`
Commit: `eafb253225522d772798b18704620ff366a93148`

---
### `x86_64-linux`

  :fast_forward: 2 packages marked as broken and skipped:

- perl538Packages.ImageOCRTesseract
- perl540Packages.ImageOCRTesseract

  :x: 34 packages failed to build:

- gscan2pdf
- gscan2pdf.man
- libretranslate (python313Packages.libretranslate)
- libretranslate.dist (python313Packages.libretranslate.dist)
- newelle
- python312Packages.argos-translate-files
- python312Packages.argos-translate-files.dist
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
- python312Packages.svgdigitizer
- python312Packages.svgdigitizer.dist
- python313Packages.argos-translate-files
- python313Packages.argos-translate-files.dist
- python313Packages.llama-index
- python313Packages.llama-index-readers-file
- python313Packages.llama-index-readers-file.dist
- python313Packages.llama-index-readers-s3
- python313Packages.llama-index-readers-s3.dist
- python313Packages.llama-index.dist
- python313Packages.llm-pdf-to-images
- python313Packages.llm-pdf-to-images.dist
- python313Packages.svgdigitizer
- python313Packages.svgdigitizer.dist
- rlama
- termpdfpy
- termpdfpy.dist

  :white_check_mark: 108 packages built:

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
- invoice2data
- invoice2data.dist
- kcc
- kcc.dist
- kdePackages.skanpage
- kdePackages.skanpage.debug
- kdePackages.skanpage.dev
- kdePackages.skanpage.devtools
- lue
- lue.dist
- manga-cli
- mcomix
- mcomix.dist
- ocrmypdf (python313Packages.ocrmypdf)
- ocrmypdf.dist (python313Packages.ocrmypdf.dist)
- ocrodjvu
- ocrodjvu.dist
- paperless-ngx
- paperless-ngx.dist
- pdfsandwich
- perlPackages.ImageOCRTesseract
- perlPackages.ImageOCRTesseract.devdoc
- pgsrip
- pgsrip.dist
- pipeworld-wrapped
- plakativ
- plakativ.dist
- prio-wrapped
- python312Packages.cardimpose
- python312Packages.cardimpose.dist
- python312Packages.layoutparser
- python312Packages.layoutparser.dist
- python312Packages.ocrmypdf
- python312Packages.ocrmypdf.dist
- python312Packages.opencv4Full
- python312Packages.opencv4Full.cxxdev
- python312Packages.opencv4Full.package_tests
- python312Packages.paddleocr
- python312Packages.paddleocr.dist
- python312Packages.pdf2docx
- python312Packages.pdf2docx.dist
- python312Packages.pymupdf
- python312Packages.pymupdf.dist
- python312Packages.pymupdf4llm
- python312Packages.pymupdf4llm.dist
- python312Packages.pytesseract
- python312Packages.pytesseract.dist
- python312Packages.pytikz-allefeld
- python312Packages.pytikz-allefeld.dist
- python312Packages.unstructured-inference
- python312Packages.unstructured-inference.dist
- python312Packages.videocr
- python312Packages.videocr.dist
- python313Packages.layoutparser
- python313Packages.layoutparser.dist
- python313Packages.opencv4Full
- python313Packages.opencv4Full.cxxdev
- python313Packages.opencv4Full.package_tests
- python313Packages.pdf2docx
- python313Packages.pdf2docx.dist
- python313Packages.pymupdf
- python313Packages.pymupdf.dist
- python313Packages.pymupdf4llm
- python313Packages.pymupdf4llm.dist
- python313Packages.pytesseract
- python313Packages.pytesseract.dist
- python313Packages.pytikz-allefeld
- python313Packages.pytikz-allefeld.dist
- python313Packages.unstructured-inference
- python313Packages.unstructured-inference.dist
- python313Packages.videocr
- python313Packages.videocr.dist
- spamassassin
- spamassassin.devdoc
- tesseract (tesseract5)
- textsnatcher
- tika
- unstructured-api
- xarcan
- zathura (zathuraPkgs.zathuraWrapper)
- zathuraPkgs.zathura_pdf_mupdf
