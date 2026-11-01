From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tesseract: 5.5.3 -> 5.5.4
Date: Sun, 01 Nov 2026 02:31:23 +0000
Message-ID: <581594.c6552364935@nixpkgs.nixlore.dev>
In-Reply-To: <581594@nixpkgs.nixlore.dev>
References: <581594@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581594#issuecomment-6552364935
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## [`npb`](https://github.com/samestep/npb/tree/v1.2.1) · 459a5101a8597250b0bb68480548469e5c586002 → 22b3ccd8e6a37cf59337fbe39fbd8ca46b6e9a8a

Expand this for a reproducible command.
```sh
npb --base 459a5101a8597250b0bb68480548469e5c586002 --head edec63ce4fa0527f9c76657d1fc3e6bc5f9b97e7 --patch edec63ce4fa0527f9c76657d1fc3e6bc5f9b97e7...22b3ccd8e6a37cf59337fbe39fbdn
```
Expand this for a legend of all symbols below.
- ✅ = successfully built
- ❌ = failed to build
- 🚫 = dependency failed to build
- ❔ = couldn't try to build
- ⏩ = failed to evaluate
- ➖ = doesn't exist

### `x86_64-linux`

❌ → ❌ · 9 packages (7 unique)
- `pdfalyzer`
- `python313Packages.llm-pdf-to-images.tests.llm-pdf-to-images`
- `python313Packages.pytikz-allefeld`
- `python314Packages.llm-pdf-to-images.tests.llm-pdf-to-images`
- `python314Packages.pytikz-allefeld`
- `tdarr.tests.nixos` = `tdarr-node.tests.nixos` = `tdarr-server.tests.nixos`
- `typ2docx`

✅ → ✅ · 109 packages (105 unique)
- `almanah`
- `apvlv.tests.version`
- `apvlv`
- `arcan-all-wrapped`
- `arcan-wrapped`
- `arcan`
- `browsr`
- `cardimpose`
- `cat9-wrapped`
- `ccextractor`
- `censor`
- `cosmic-reader`
- `crow-translate.tests.version`
- `crow-translate`
- `durden-wrapped`
- `evolution-ews`
- `evolutionWithPlugins`
- `evolution`
- `fastflix`
- `gimagereader-qt`
- `gimagereader`
- `gradia`
- `gscan2pdf`
- `howdy`
- `invoice2data`
- `kcc`
- `kdePackages.skanpage`
- `kdePackages.spectacle`
- `komikku`
- `libretranslate`
- `linux-enable-ir-emitter`
- `liteparse`
- `lue`
- `manga-cli`
- `mcomix.tests.version`
- `mcomix`
- `newelle`
- `ocrmypdf`
- `ocrodjvu`
- `paperless-ngx.tests.paperless`
- `paperless-ngx`
- `pdfsandwich`
- `perlPackages.ImageOCRTesseract` = `perl5Packages.ImageOCRTesseract`
- `pgsrip`
- `pipeworld-wrapped`
- `plakativ`
- `prio-wrapped`
- `python313Packages.argos-translate-files`
- `python313Packages.cardimpose`
- `python313Packages.layoutparser`
- `python313Packages.libretranslate`
- `python313Packages.llama-index-readers-file`
- `python313Packages.llama-index-readers-s3`
- `python313Packages.llm-pdf-to-images`
- `python313Packages.ocrmypdf`
- `python313Packages.opencv4Full`
- `python313Packages.pdf2docx`
- `python313Packages.pgsrip`
- `python313Packages.pymupdf4llm`
- `python313Packages.pymupdf`
- `python313Packages.pytesseract`
- `python313Packages.svgdigitizer`
- `python313Packages.tesserocr`
- `python313Packages.unstructured-inference`
- `python313Packages.videocr`
- `python314Packages.argos-translate-files`
- `python314Packages.cardimpose`
- `python314Packages.layoutparser`
- `python314Packages.libretranslate`
- `python314Packages.llama-index-readers-file`
- `python314Packages.llama-index-readers-s3`
- `python314Packages.llm-pdf-to-images`
- `python314Packages.ocrmypdf`
- `python314Packages.opencv4Full`
- `python314Packages.pdf2docx`
- `python314Packages.pgsrip`
- `python314Packages.pymupdf4llm`
- `python314Packages.pymupdf`
- `python314Packages.pytesseract`
- `python314Packages.svgdigitizer`
- `python314Packages.tesserocr`
- `python314Packages.unstructured-inference`
- `python314Packages.videocr`
- `rayforge`
- `rlama`
- `scantpaper`
- `spamassassin`
- `tdarr-node`
- `tdarr-server`
- `tdarr`
- `termpdfpy`
- `tesseract.tests.default` = `tesseract5.tests.default`
- `tesseract` = `tesseract5`
- `textsnatcher`
- `tika.tests.tika`
- `tika`
- `unstructured-api`
- `waytator`
- `weblate.tests.weblate`
- `weblate`
- `whisp`
- `wlr-utils`
- `xarcan`
- `zathuraPkgs.zathura_pdf_mupdf`
- `zathura` = `zathuraPkgs.zathuraWrapper`

### `aarch64-linux`

❌ → ❌ · 9 packages (7 unique)
- `pdfalyzer`
- `python313Packages.llm-pdf-to-images.tests.llm-pdf-to-images`
- `python313Packages.pytikz-allefeld`
- `python314Packages.llm-pdf-to-images.tests.llm-pdf-to-images`
- `python314Packages.pytikz-allefeld`
- `tdarr.tests.nixos` = `tdarr-node.tests.nixos` = `tdarr-server.tests.nixos`
- `typ2docx`

✅ → ✅ · 102 packages (98 unique)
- `almanah`
- `apvlv.tests.version`
- `apvlv`
- `arcan-all-wrapped`
- `arcan-wrapped`
- `arcan`
- `browsr`
- `cardimpose`
- `cat9-wrapped`
- `ccextractor`
- `censor`
- `cosmic-reader`
- `crow-translate.tests.version`
- `crow-translate`
- `durden-wrapped`
- `evolution-ews`
- `evolutionWithPlugins`
- `evolution`
- `fastflix`
- `gimagereader-qt`
- `gimagereader`
- `gradia`
- `gscan2pdf`
- `invoice2data`
- `kcc`
- `kdePackages.skanpage`
- `kdePackages.spectacle`
- `komikku`
- `libretranslate`
- `liteparse`
- `lue`
- `manga-cli`
- `mcomix.tests.version`
- `mcomix`
- `newelle`
- `ocrmypdf`
- `ocrodjvu`
- `paperless-ngx.tests.paperless`
- `paperless-ngx`
- `pdfsandwich`
- `perlPackages.ImageOCRTesseract` = `perl5Packages.ImageOCRTesseract`
- `pgsrip`
- `pipeworld-wrapped`
- `plakativ`
- `prio-wrapped`
- `python313Packages.argos-translate-files`
- `python313Packages.cardimpose`
- `python313Packages.layoutparser`
- `python313Packages.libretranslate`
- `python313Packages.llama-index-readers-file`
- `python313Packages.llama-index-readers-s3`
- `python313Packages.llm-pdf-to-images`
- `python313Packages.ocrmypdf`
- `python313Packages.pdf2docx`
- `python313Packages.pgsrip`
- `python313Packages.pymupdf4llm`
- `python313Packages.pymupdf`
- `python313Packages.pytesseract`
- `python313Packages.svgdigitizer`
- `python313Packages.tesserocr`
- `python313Packages.videocr`
- `python314Packages.argos-translate-files`
- `python314Packages.cardimpose`
- `python314Packages.layoutparser`
- `python314Packages.libretranslate`
- `python314Packages.llama-index-readers-file`
- `python314Packages.llama-index-readers-s3`
- `python314Packages.llm-pdf-to-images`
- `python314Packages.ocrmypdf`
- `python314Packages.pdf2docx`
- `python314Packages.pgsrip`
- `python314Packages.pymupdf4llm`
- `python314Packages.pymupdf`
- `python314Packages.pytesseract`
- `python314Packages.svgdigitizer`
- `python314Packages.tesserocr`
- `python314Packages.videocr`
- `rayforge`
- `rlama`
- `scantpaper`
- `spamassassin`
- `tdarr-node`
- `tdarr-server`
- `tdarr`
- `termpdfpy`
- `tesseract.tests.default` = `tesseract5.tests.default`
- `tesseract` = `tesseract5`
- `textsnatcher`
- `tika.tests.tika`
- `tika`
- `waytator`
- `weblate.tests.weblate`
- `weblate`
- `whisp`
- `wlr-utils`
- `xarcan`
- `zathuraPkgs.zathura_pdf_mupdf`
- `zathura` = `zathuraPkgs.zathuraWrapper`

### `aarch64-darwin`

❌ → ❌ · 8 packages (7 unique)
- `python313Packages.llm-pdf-to-images.tests.llm-pdf-to-images`
- `python313Packages.ocrmypdf`
- `python313Packages.pytikz-allefeld`
- `python314Packages.llm-pdf-to-images.tests.llm-pdf-to-images`
- `python314Packages.pytikz-allefeld`
- `tesseract.tests.default` = `tesseract5.tests.default`
- `typ2docx`

🚫 → 🚫 · 9 packages (8 unique)
- `manga-cli`
- `paperless-ngx.tests.paperless`
- `tdarr-node`
- `tdarr-server`
- `tdarr`
- `unstructured-api`
- `zathuraPkgs.zathura_pdf_mupdf`
- `zathura` = `zathuraPkgs.zathuraWrapper`

✅ → ✅ · 52 packages (51 unique)
- `browsr`
- `cardimpose`
- `ccextractor`
- `censor`
- `invoice2data`
- `libretranslate`
- `lue`
- `mcomix.tests.version`
- `mcomix`
- `ocrmypdf`
- `paperless-ngx`
- `pgsrip`
- `plakativ`
- `python313Packages.argos-translate-files`
- `python313Packages.cardimpose`
- `python313Packages.layoutparser`
- `python313Packages.libretranslate`
- `python313Packages.llama-index-readers-file`
- `python313Packages.llama-index-readers-s3`
- `python313Packages.llm-pdf-to-images`
- `python313Packages.pdf2docx`
- `python313Packages.pgsrip`
- `python313Packages.pymupdf4llm`
- `python313Packages.pymupdf`
- `python313Packages.pytesseract`
- `python313Packages.svgdigitizer`
- `python313Packages.tesserocr`
- `python313Packages.unstructured-inference`
- `python313Packages.videocr`
- `python314Packages.argos-translate-files`
- `python314Packages.cardimpose`
- `python314Packages.layoutparser`
- `python314Packages.libretranslate`
- `python314Packages.llama-index-readers-file`
- `python314Packages.llama-index-readers-s3`
- `python314Packages.llm-pdf-to-images`
- `python314Packages.ocrmypdf`
- `python314Packages.pdf2docx`
- `python314Packages.pgsrip`
- `python314Packages.pymupdf4llm`
- `python314Packages.pymupdf`
- `python314Packages.pytesseract`
- `python314Packages.svgdigitizer`
- `python314Packages.tesserocr`
- `python314Packages.unstructured-inference`
- `python314Packages.videocr`
- `rlama`
- `spamassassin`
- `termpdfpy`
- `tesseract` = `tesseract5`
- `tika`

❔ → ❔ · 4 packages (2 unique)
- `tdarr.tests.nixos` = `tdarr-node.tests.nixos` = `tdarr-server.tests.nixos`
- `tika.tests.tika`
