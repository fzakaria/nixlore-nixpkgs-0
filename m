From: "viraptor" <viraptor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mupdf: xcbuild not required
Date: Fri, 27 Mar 2026 01:29:46 +0000
Message-ID: <502961.c4139424778@nixpkgs.nixlore.dev>
In-Reply-To: <502961@nixpkgs.nixlore.dev>
References: <502961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502961#issuecomment-4139424778
X-GitHub-Login: viraptor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 502961`
Commit: `0e95b2a61aeeda0b4b3348fa025da991ec2a016f`

---
### `aarch64-darwin`

  :x: 2 packages failed to build:

- git-sim
- git-sim.dist

  :white_check_mark: 121 packages built:

- advi
- beamerpresenter (beamerpresenter-mupdf)
- blahtexml
- blahtexml.doc
- bluespec
- bluespec.doc
- browsr
- browsr.dist
- cardimpose (python313Packages.cardimpose)
- cardimpose.dist (python313Packages.cardimpose.dist)
- censor
- gcs
- img2pdf (python313Packages.img2pdf)
- img2pdf.dist (python313Packages.img2pdf.dist)
- libretranslate (python313Packages.libretranslate)
- libretranslate.dist (python313Packages.libretranslate.dist)
- librum
- llpp
- lnreader
- lue
- lue.dist
- manga-cli
- manim (python313Packages.manim)
- manim-slides
- manim-slides.dist
- manim.dist (python313Packages.manim.dist)
- mcomix
- mcomix.dist
- mupdf
- mupdf-headless
- mupdf-headless.bin
- mupdf-headless.dev
- mupdf-headless.doc
- mupdf-headless.man
- mupdf.bin
- mupdf.dev
- mupdf.doc
- mupdf.man
- ne
- nuweb
- ocrmypdf (python313Packages.ocrmypdf)
- ocrmypdf.dist (python313Packages.ocrmypdf.dist)
- paperless-ngx
- paperless-ngx.dist
- pdfarranger
- pdfarranger.dist
- plakativ
- plakativ.dist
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
- python313Packages.manimgl
- python313Packages.manimgl.dist
- python313Packages.ocrmypdf_16
- python313Packages.ocrmypdf_16.dist
- python313Packages.paddleocr
- python313Packages.paddleocr.dist
- python313Packages.pdf2docx
- python313Packages.pdf2docx.dist
- python313Packages.pymupdf
- python313Packages.pymupdf.dist
- python313Packages.pymupdf4llm
- python313Packages.pymupdf4llm.dist
- python313Packages.pytikz-allefeld
- python313Packages.pytikz-allefeld.dist
- python313Packages.svgdigitizer
- python313Packages.svgdigitizer.dist
- python314Packages.cardimpose
- python314Packages.cardimpose.dist
- python314Packages.img2pdf
- python314Packages.img2pdf.dist
- python314Packages.llm-pdf-to-images
- python314Packages.llm-pdf-to-images.dist
- python314Packages.manim
- python314Packages.manim.dist
- python314Packages.manimgl
- python314Packages.manimgl.dist
- python314Packages.ocrmypdf
- python314Packages.ocrmypdf.dist
- python314Packages.ocrmypdf_16
- python314Packages.ocrmypdf_16.dist
- python314Packages.pdf2docx
- python314Packages.pdf2docx.dist
- python314Packages.pymupdf
- python314Packages.pymupdf.dist
- python314Packages.pymupdf4llm
- python314Packages.pymupdf4llm.dist
- python314Packages.pytikz-allefeld
- python314Packages.pytikz-allefeld.dist
- python314Packages.svgdigitizer
- python314Packages.svgdigitizer.dist
- sioyek
- termpdfpy
- termpdfpy.dist
- tests.texlive.allLanguages.etex
- tests.texlive.allLanguages.latex
- tests.texlive.allLanguages.luatex
- tests.texlive.binaries
- tests.texlive.dvipng.basic
- tests.texlive.dvisvgm
- tests.texlive.hyphen-base
- tests.texlive.shebangs
- texliveFull
- texliveFull.info
- texliveFull.man
- texliveMedium
- texliveMedium.info
- texliveMedium.man
- texpresso
- typ2docx
- typ2docx.dist
- yosys-bluespec
- zathura (zathuraPkgs.zathuraWrapper)
- zathuraPkgs.zathura_pdf_mupdf

The git-sim failures are not related (completion generation fails)
