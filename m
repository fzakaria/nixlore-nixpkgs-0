From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python313Packages.pypdfium2: 4.30.1 -> 5.0.0
Date: Tue, 26 Aug 2025 02:00:06 +0000
Message-ID: <436330.c3222300214@nixpkgs.nixlore.dev>
In-Reply-To: <436330@nixpkgs.nixlore.dev>
References: <436330@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436330#issuecomment-3222300214
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 436330`
Commit: `05c3afd6d535bea447faf485d6fa7338bd686950`

---
### `x86_64-linux`

  :x: 23 packages failed to build:

- docling-serve (python313Packages.docling-serve)
- docling-serve.dist (python313Packages.docling-serve.dist)
- python312Packages.docling-jobkit
- python312Packages.docling-jobkit.dist
- python312Packages.docling-serve
- python312Packages.docling-serve.dist
- python312Packages.layoutparser
- python312Packages.layoutparser.dist
- python312Packages.pdfplumber
- python312Packages.pdfplumber.dist
- python312Packages.unstructured-inference
- python312Packages.unstructured-inference.dist
- python313Packages.docling-jobkit
- python313Packages.docling-jobkit.dist
- python313Packages.layoutparser
- python313Packages.layoutparser.dist
- python313Packages.pdfplumber
- python313Packages.pdfplumber.dist
- python313Packages.unstructured-inference
- python313Packages.unstructured-inference.dist
- tocpdf
- tocpdf.dist
- unstructured-api

  :white_check_mark: 23 packages built:

- bluebubbles
- bluebubbles.debug
- bluebubbles.pubcache
- butterfly
- butterfly.debug
- butterfly.pubcache
- docling (python313Packages.docling)
- docling.dist (python313Packages.docling.dist)
- pdfium-binaries
- pdfium-binaries-v8
- python312Packages.docling
- python312Packages.docling.dist
- python312Packages.pypdfium2
- python312Packages.pypdfium2.dist
- python312Packages.zebrafy
- python312Packages.zebrafy.dist
- python313Packages.pypdfium2
- python313Packages.pypdfium2.dist
- python313Packages.zebrafy
- python313Packages.zebrafy.dist
- saber
- saber.debug
- saber.pubcache

---
### `aarch64-linux`

  :x: 10 packages failed to build:

- python312Packages.layoutparser
- python312Packages.layoutparser.dist
- python312Packages.pdfplumber
- python312Packages.pdfplumber.dist
- python313Packages.layoutparser
- python313Packages.layoutparser.dist
- python313Packages.pdfplumber
- python313Packages.pdfplumber.dist
- tocpdf
- tocpdf.dist

  :white_check_mark: 19 packages built:

- bluebubbles
- bluebubbles.debug
- bluebubbles.pubcache
- butterfly
- butterfly.debug
- butterfly.pubcache
- pdfium-binaries
- pdfium-binaries-v8
- python312Packages.pypdfium2
- python312Packages.pypdfium2.dist
- python312Packages.zebrafy
- python312Packages.zebrafy.dist
- python313Packages.pypdfium2
- python313Packages.pypdfium2.dist
- python313Packages.zebrafy
- python313Packages.zebrafy.dist
- saber
- saber.debug
- saber.pubcache

---
### `x86_64-darwin`

  :x: 25 packages failed to build:

- docling (python313Packages.docling)
- docling-serve (python313Packages.docling-serve)
- docling-serve.dist (python313Packages.docling-serve.dist)
- docling.dist (python313Packages.docling.dist)
- python312Packages.docling-jobkit
- python312Packages.docling-jobkit.dist
- python312Packages.docling-serve
- python312Packages.docling-serve.dist
- python312Packages.layoutparser
- python312Packages.layoutparser.dist
- python312Packages.pdfplumber
- python312Packages.pdfplumber.dist
- python312Packages.unstructured-inference
- python312Packages.unstructured-inference.dist
- python313Packages.docling-jobkit
- python313Packages.docling-jobkit.dist
- python313Packages.layoutparser
- python313Packages.layoutparser.dist
- python313Packages.pdfplumber
- python313Packages.pdfplumber.dist
- python313Packages.unstructured-inference
- python313Packages.unstructured-inference.dist
- tocpdf
- tocpdf.dist
- unstructured-api

  :white_check_mark: 12 packages built:

- pdfium-binaries
- pdfium-binaries-v8
- python312Packages.docling
- python312Packages.docling.dist
- python312Packages.pypdfium2
- python312Packages.pypdfium2.dist
- python312Packages.zebrafy
- python312Packages.zebrafy.dist
- python313Packages.pypdfium2
- python313Packages.pypdfium2.dist
- python313Packages.zebrafy
- python313Packages.zebrafy.dist

---
### `aarch64-darwin`

  :x: 23 packages failed to build:

- docling-serve (python313Packages.docling-serve)
- docling-serve.dist (python313Packages.docling-serve.dist)
- python312Packages.docling-jobkit
- python312Packages.docling-jobkit.dist
- python312Packages.docling-serve
- python312Packages.docling-serve.dist
- python312Packages.layoutparser
- python312Packages.layoutparser.dist
- python312Packages.pdfplumber
- python312Packages.pdfplumber.dist
- python312Packages.unstructured-inference
- python312Packages.unstructured-inference.dist
- python313Packages.docling-jobkit
- python313Packages.docling-jobkit.dist
- python313Packages.layoutparser
- python313Packages.layoutparser.dist
- python313Packages.pdfplumber
- python313Packages.pdfplumber.dist
- python313Packages.unstructured-inference
- python313Packages.unstructured-inference.dist
- tocpdf
- tocpdf.dist
- unstructured-api

  :white_check_mark: 14 packages built:

- docling (python313Packages.docling)
- docling.dist (python313Packages.docling.dist)
- pdfium-binaries
- pdfium-binaries-v8
- python312Packages.docling
- python312Packages.docling.dist
- python312Packages.pypdfium2
- python312Packages.pypdfium2.dist
- python312Packages.zebrafy
- python312Packages.zebrafy.dist
- python313Packages.pypdfium2
- python313Packages.pypdfium2.dist
- python313Packages.zebrafy
- python313Packages.zebrafy.dist

---

Error logs: `x86_64-linux`

python312Packages.docling-jobkit
<pre>Running phase: updateAutotoolsGnuConfigScriptsPhase
Running phase: configurePhase
no configure script, doing nothing
Running phase: buildPhase
Executing pypaBuildPhase
Creating a wheel...
pypa build flags: --no-isolation --outdir dist/ --wheel
* Getting build dependencies for wheel...
* Building wheel...
Successfully built docling_jobkit-1.2.0-py3-none-any.whl
Finished creating a wheel...
/build/source/dist /build/source
Unpacking to: unpacked/docling_jobkit-1.2.0...OK
Repacking wheel as ./docling_jobkit-1.2.0-py3-none-any.whl...OK
/build/source
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for docling_jobkit-1.2.0-py3-none-any.whl
  - pandas~=2.2.3 not satisfied by version 2.3.1</pre>

---

Error logs: `x86_64-darwin`

python312Packages.docling-jobkit
<pre>Running phase: patchPhase
Running phase: configurePhase
no configure script, doing nothing
Running phase: buildPhase
Executing pypaBuildPhase
Creating a wheel...
pypa build flags: --no-isolation --outdir dist/ --wheel
* Getting build dependencies for wheel...
* Building wheel...
Successfully built docling_jobkit-1.2.0-py3-none-any.whl
Finished creating a wheel...
/nix/var/nix/builds/nix-build-python3.12-docling-jobkit-1.2.0.drv-0/b/source/dist /nix/var/nix/builds/nix-build-python3.12-docling-jobkit-1.2.0.drv-0/b/source
Unpacking to: unpacked/docling_jobkit-1.2.0...OK
Repacking wheel as ./docling_jobkit-1.2.0-py3-none-any.whl...OK
/nix/var/nix/builds/nix-build-python3.12-docling-jobkit-1.2.0.drv-0/b/source
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for docling_jobkit-1.2.0-py3-none-any.whl
  - pandas~=2.2.3 not satisfied by version 2.3.1</pre>

---

Error logs: `aarch64-darwin`

python312Packages.docling-jobkit
<pre>Running phase: updateAutotoolsGnuConfigScriptsPhase
Running phase: configurePhase
no configure script, doing nothing
Running phase: buildPhase
Executing pypaBuildPhase
Creating a wheel...
pypa build flags: --no-isolation --outdir dist/ --wheel
* Getting build dependencies for wheel...
* Building wheel...
Successfully built docling_jobkit-1.2.0-py3-none-any.whl
Finished creating a wheel...
/nix/var/nix/builds/nix-build-python3.12-docling-jobkit-1.2.0.drv-0/b/source/dist /nix/var/nix/builds/nix-build-python3.12-docling-jobkit-1.2.0.drv-0/b/source
Unpacking to: unpacked/docling_jobkit-1.2.0...OK
Repacking wheel as ./docling_jobkit-1.2.0-py3-none-any.whl...OK
/nix/var/nix/builds/nix-build-python3.12-docling-jobkit-1.2.0.drv-0/b/source
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for docling_jobkit-1.2.0-py3-none-any.whl
  - pandas~=2.2.3 not satisfied by version 2.3.1</pre>

python313Packages.docling-jobkit
<pre>Running phase: updateAutotoolsGnuConfigScriptsPhase
Running phase: configurePhase
no configure script, doing nothing
Running phase: buildPhase
Executing pypaBuildPhase
Creating a wheel...
pypa build flags: --no-isolation --outdir dist/ --wheel
* Getting build dependencies for wheel...
* Building wheel...
Successfully built docling_jobkit-1.2.0-py3-none-any.whl
Finished creating a wheel...
/nix/var/nix/builds/nix-build-python3.13-docling-jobkit-1.2.0.drv-0/b/source/dist /nix/var/nix/builds/nix-build-python3.13-docling-jobkit-1.2.0.drv-0/b/source
Unpacking to: unpacked/docling_jobkit-1.2.0...OK
Repacking wheel as ./docling_jobkit-1.2.0-py3-none-any.whl...OK
/nix/var/nix/builds/nix-build-python3.13-docling-jobkit-1.2.0.drv-0/b/source
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for docling_jobkit-1.2.0-py3-none-any.whl
  - pandas~=2.2.3 not satisfied by version 2.3.1</pre>
