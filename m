From: "MiniHarinn" <MiniHarinn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.assertpy: migrate to pyproject
Date: Wed, 03 Jun 2026 15:27:11 +0000
Message-ID: <527597.c4614022484@nixpkgs.nixlore.dev>
In-Reply-To: <527597@nixpkgs.nixlore.dev>
References: <527597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527597#issuecomment-4614022484
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 527597`
Commit: [`e25bf712f95be9ae10bfe8d59e82145b9c03374b`](https://github.com/NixOS/nixpkgs/commit/e25bf712f95be9ae10bfe8d59e82145b9c03374b) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/e25bf712f95be9ae10bfe8d59e82145b9c03374b..pull/527597/head))
Merge: [`559b76e74f2a631c25cd9167c64416f2d63a28b7`](https://github.com/NixOS/nixpkgs/commit/559b76e74f2a631c25cd9167c64416f2d63a28b7)

Logs: https://github.com/MiniHarinn/nixpkgs-review-gha/actions/runs/26892956917

---
### `x86_64-linux`

  :fast_forward: 2 packages marked as broken and skipped:

- adafruit-nrfutil
- adafruit-nrfutil.dist

  :white_check_mark: 48 packages built:

- behave (python313Packages.behave)
- behave.dist (python313Packages.behave.dist)
- checkov
- checkov.dist
- codechecker
- codechecker.dist
- lue
- lue.dist
- python313Packages.aioswitcher
- python313Packages.aioswitcher.dist
- python313Packages.allure-behave
- python313Packages.allure-behave.dist
- python313Packages.assertpy
- python313Packages.assertpy.dist
- python313Packages.paddleocr
- python313Packages.paddleocr.dist
- python313Packages.pdf2docx
- python313Packages.pdf2docx.dist
- python313Packages.pycep-parser
- python313Packages.pycep-parser.dist
- python313Packages.python-docx
- python313Packages.python-docx.dist
- sarif-tools (python313Packages.sarif-tools)
- sarif-tools.dist (python313Packages.sarif-tools.dist)
- python313Packages.sismic
- python313Packages.sismic.dist
- python314Packages.aioswitcher
- python314Packages.aioswitcher.dist
- python314Packages.allure-behave
- python314Packages.allure-behave.dist
- python314Packages.assertpy
- python314Packages.assertpy.dist
- python314Packages.behave
- python314Packages.behave.dist
- python314Packages.pdf2docx
- python314Packages.pdf2docx.dist
- python314Packages.pycep-parser
- python314Packages.pycep-parser.dist
- python314Packages.python-docx
- python314Packages.python-docx.dist
- python314Packages.sarif-tools
- python314Packages.sarif-tools.dist
- python314Packages.sismic
- python314Packages.sismic.dist
- tests.home-assistant-components.switcher_kis
- typ2docx
- typ2docx.dist
- unstructured-api

---
### `aarch64-linux`

  :fast_forward: 2 packages marked as broken and skipped:

- adafruit-nrfutil
- adafruit-nrfutil.dist

  :white_check_mark: 45 packages built:

- behave (python313Packages.behave)
- behave.dist (python313Packages.behave.dist)
- checkov
- checkov.dist
- codechecker
- codechecker.dist
- lue
- lue.dist
- python313Packages.aioswitcher
- python313Packages.aioswitcher.dist
- python313Packages.allure-behave
- python313Packages.allure-behave.dist
- python313Packages.assertpy
- python313Packages.assertpy.dist
- python313Packages.pdf2docx
- python313Packages.pdf2docx.dist
- python313Packages.pycep-parser
- python313Packages.pycep-parser.dist
- python313Packages.python-docx
- python313Packages.python-docx.dist
- sarif-tools (python313Packages.sarif-tools)
- sarif-tools.dist (python313Packages.sarif-tools.dist)
- python313Packages.sismic
- python313Packages.sismic.dist
- python314Packages.aioswitcher
- python314Packages.aioswitcher.dist
- python314Packages.allure-behave
- python314Packages.allure-behave.dist
- python314Packages.assertpy
- python314Packages.assertpy.dist
- python314Packages.behave
- python314Packages.behave.dist
- python314Packages.pdf2docx
- python314Packages.pdf2docx.dist
- python314Packages.pycep-parser
- python314Packages.pycep-parser.dist
- python314Packages.python-docx
- python314Packages.python-docx.dist
- python314Packages.sarif-tools
- python314Packages.sarif-tools.dist
- python314Packages.sismic
- python314Packages.sismic.dist
- tests.home-assistant-components.switcher_kis
- typ2docx
- typ2docx.dist

---
### `x86_64-darwin` (sandbox = relaxed)

  :fast_forward: 2 packages marked as broken and skipped:

- adafruit-nrfutil
- adafruit-nrfutil.dist

  :x: 6 packages failed to build:

- codechecker
- codechecker.dist
- sarif-tools (python313Packages.sarif-tools)
- sarif-tools.dist (python313Packages.sarif-tools.dist)
- python314Packages.sarif-tools
- python314Packages.sarif-tools.dist

  :white_check_mark: 36 packages built:

- behave (python313Packages.behave)
- behave.dist (python313Packages.behave.dist)
- lue
- lue.dist
- python313Packages.aioswitcher
- python313Packages.aioswitcher.dist
- python313Packages.allure-behave
- python313Packages.allure-behave.dist
- python313Packages.assertpy
- python313Packages.assertpy.dist
- python313Packages.pdf2docx
- python313Packages.pdf2docx.dist
- python313Packages.pycep-parser
- python313Packages.pycep-parser.dist
- python313Packages.python-docx
- python313Packages.python-docx.dist
- python313Packages.sismic
- python313Packages.sismic.dist
- python314Packages.aioswitcher
- python314Packages.aioswitcher.dist
- python314Packages.allure-behave
- python314Packages.allure-behave.dist
- python314Packages.assertpy
- python314Packages.assertpy.dist
- python314Packages.behave
- python314Packages.behave.dist
- python314Packages.pdf2docx
- python314Packages.pdf2docx.dist
- python314Packages.pycep-parser
- python314Packages.pycep-parser.dist
- python314Packages.python-docx
- python314Packages.python-docx.dist
- python314Packages.sismic
- python314Packages.sismic.dist
- typ2docx
- typ2docx.dist

---

Error logs: `x86_64-darwin`

sarif-tools
<pre>  File &quot;/nix/store/kqv48vavpi5kjgcgh6xg9c3iz95h2vv8-python3.13-pluggy-1.6.0/lib/python3.13/site-packages/pluggy/_manager.py&quot;, line 120 in _hookexec
  File &quot;/nix/store/kqv48vavpi5kjgcgh6xg9c3iz95h2vv8-python3.13-pluggy-1.6.0/lib/python3.13/site-packages/pluggy/_hooks.py&quot;, line 512 in __call__
  File &quot;/nix/store/2xqabipipmxak0dj6sqx5bn8kbf46xzg-python3.13-pytest-9.0.3/lib/python3.13/site-packages/_pytest/main.py&quot;, line 396 in pytest_runtestloop
  File &quot;/nix/store/kqv48vavpi5kjgcgh6xg9c3iz95h2vv8-python3.13-pluggy-1.6.0/lib/python3.13/site-packages/pluggy/_callers.py&quot;, line 121 in _multicall
  File &quot;/nix/store/kqv48vavpi5kjgcgh6xg9c3iz95h2vv8-python3.13-pluggy-1.6.0/lib/python3.13/site-packages/pluggy/_manager.py&quot;, line 120 in _hookexec
  File &quot;/nix/store/kqv48vavpi5kjgcgh6xg9c3iz95h2vv8-python3.13-pluggy-1.6.0/lib/python3.13/site-packages/pluggy/_hooks.py&quot;, line 512 in __call__
  File &quot;/nix/store/2xqabipipmxak0dj6sqx5bn8kbf46xzg-python3.13-pytest-9.0.3/lib/python3.13/site-packages/_pytest/main.py&quot;, line 372 in _main
  File &quot;/nix/store/2xqabipipmxak0dj6sqx5bn8kbf46xzg-python3.13-pytest-9.0.3/lib/python3.13/site-packages/_pytest/main.py&quot;, line 318 in wrap_session
  File &quot;/nix/store/2xqabipipmxak0dj6sqx5bn8kbf46xzg-python3.13-pytest-9.0.3/lib/python3.13/site-packages/_pytest/main.py&quot;, line 365 in pytest_cmdline_main
  File &quot;/nix/store/kqv48vavpi5kjgcgh6xg9c3iz95h2vv8-python3.13-pluggy-1.6.0/lib/python3.13/site-packages/pluggy/_callers.py&quot;, line 121 in _multicall
  File &quot;/nix/store/kqv48vavpi5kjgcgh6xg9c3iz95h2vv8-python3.13-pluggy-1.6.0/lib/python3.13/site-packages/pluggy/_manager.py&quot;, line 120 in _hookexec
  File &quot;/nix/store/kqv48vavpi5kjgcgh6xg9c3iz95h2vv8-python3.13-pluggy-1.6.0/lib/python3.13/site-packages/pluggy/_hooks.py&quot;, line 512 in __call__
  File &quot;/nix/store/2xqabipipmxak0dj6sqx5bn8kbf46xzg-python3.13-pytest-9.0.3/lib/python3.13/site-packages/_pytest/config/__init__.py&quot;, line 199 in main
  File &quot;/nix/store/2xqabipipmxak0dj6sqx5bn8kbf46xzg-python3.13-pytest-9.0.3/lib/python3.13/site-packages/_pytest/config/__init__.py&quot;, line 223 in console_main
  File &quot;/nix/store/2xqabipipmxak0dj6sqx5bn8kbf46xzg-python3.13-pytest-9.0.3/lib/python3.13/site-packages/pytest/__main__.py&quot;, line 9 in &lt;module&gt;
  File &quot;&lt;frozen runpy&gt;&quot;, line 88 in _run_code
  File &quot;&lt;frozen runpy&gt;&quot;, line 198 in _run_module_as_main

Extension modules: yaml._yaml, markupsafe._speedups, numpy._core._multiarray_umath, numpy.linalg._umath_linalg, PIL._imaging, kiwisolver._cext, lxml._elementpath, lxml.etree, matplotlib.backends._macosx (total: 9)
/nix/store/9s3chbv8g8jn6dj0m0ghhbmbbfagnzjv-pytest-check-hook/nix-support/setup-hook: line 23: 31309 Segmentation fault: 11     /nix/store/fyyi8b1dpk3xpjnn52rznnpvlyivds97-python3-3.13.13/bin/python3.13 &quot;${flagsArray[@]}&quot;</pre>

python314Packages.sarif-tools
<pre>  Binary file &quot;/System/Library/Frameworks/AppKit.framework/Versions/C/AppKit&quot;, at -[NSApplication(NSApplicationAppearance_Internal) _registerForAppearanceNotifications]+0x22 [0x7ff808d4a1e4]
  Binary file &quot;/System/Library/Frameworks/AppKit.framework/Versions/C/AppKit&quot;, at -[NSApplication init]+0x3a4 [0x7ff808d47d10]
  Binary file &quot;/System/Library/Frameworks/AppKit.framework/Versions/C/AppKit&quot;, at +[NSApplication sharedApplication]+0x78 [0x7ff808d4774a]
  Binary file &quot;/nix/store/v7nm7fz7a5zbvrf6jsm2yygf0pkzy4ww-python3.14-matplotlib-3.10.9/lib/python3.14/site-packages/matplotlib/backends/_macosx.cpython-314-darwin.so&quot;, at FigureCanvas_new+0x35 [0x111318dd5]
  Binary file &quot;/nix/store/jcdipgz053jzsn8j9409d5r751gzh2m2-python3-3.14.4/lib/libpython3.14.dylib&quot;, at type_call+0x44 [0x10ba4fbc4]
  Binary file &quot;/nix/store/jcdipgz053jzsn8j9409d5r751gzh2m2-python3-3.14.4/lib/libpython3.14.dylib&quot;, at _PyObject_MakeTpCall+0x138 [0x10b9a1e58]
  Binary file &quot;/nix/store/jcdipgz053jzsn8j9409d5r751gzh2m2-python3-3.14.4/lib/libpython3.14.dylib&quot;, at _PyEval_EvalFrameDefault+0x27cc [0x10bb2bf1c]
  Binary file &quot;/nix/store/jcdipgz053jzsn8j9409d5r751gzh2m2-python3-3.14.4/lib/libpython3.14.dylib&quot;, at _PyEval_Vector+0x335 [0x10bb294e5]
  Binary file &quot;/nix/store/jcdipgz053jzsn8j9409d5r751gzh2m2-python3-3.14.4/lib/libpython3.14.dylib&quot;, at _PyObject_VectorcallPrepend+0xb2 [0x10b9a4192]
  Binary file &quot;/nix/store/jcdipgz053jzsn8j9409d5r751gzh2m2-python3-3.14.4/lib/libpython3.14.dylib&quot;, at _PyVectorcall_Call+0x86 [0x10b9a26d6]
  Binary file &quot;/nix/store/jcdipgz053jzsn8j9409d5r751gzh2m2-python3-3.14.4/lib/libpython3.14.dylib&quot;, at _PyEval_EvalFrameDefault+0x4348 [0x10bb2da98]
  Binary file &quot;/nix/store/jcdipgz053jzsn8j9409d5r751gzh2m2-python3-3.14.4/lib/libpython3.14.dylib&quot;, at _PyEval_Vector+0x335 [0x10bb294e5]
  Binary file &quot;/nix/store/jcdipgz053jzsn8j9409d5r751gzh2m2-python3-3.14.4/lib/libpython3.14.dylib&quot;, at _PyObject_VectorcallDictTstate+0xab [0x10b9a1bdb]
  Binary file &quot;/nix/store/jcdipgz053jzsn8j9409d5r751gzh2m2-python3-3.14.4/lib/libpython3.14.dylib&quot;, at slot_tp_call+0x10d [0x10ba57b0d]
  Binary file &quot;/nix/store/jcdipgz053jzsn8j9409d5r751gzh2m2-python3-3.14.4/lib/libpython3.14.dylib&quot;, at _PyObject_MakeTpCall+0x138 [0x10b9a1e58]
  Binary file &quot;/nix/store/jcdipgz053jzsn8j9409d5r751gzh2m2-python3-3.14.4/lib/libpython3.14.dylib&quot;, at _PyEval_EvalFrameDefault+0x57f5 [0x10bb2ef45]
  &lt;truncated rest of calls&gt;

Extension modules: yaml._yaml, markupsafe._speedups, numpy._core._multiarray_umath, numpy.linalg._umath_linalg, PIL._imaging, kiwisolver._cext, lxml._elementpath, lxml.etree, matplotlib.backends._macosx (total: 9)
/nix/store/r27f0ajchi14h14cx075yshv2g62pjfg-pytest-check-hook/nix-support/setup-hook: line 23: 33053 Segmentation fault: 11     /nix/store/jcdipgz053jzsn8j9409d5r751gzh2m2-python3-3.14.4/bin/python3.14 &quot;${flagsArray[@]}&quot;</pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :fast_forward: 2 packages marked as broken and skipped:

- adafruit-nrfutil
- adafruit-nrfutil.dist

  :x: 6 packages failed to build:

- codechecker
- codechecker.dist
- sarif-tools (python313Packages.sarif-tools)
- sarif-tools.dist (python313Packages.sarif-tools.dist)
- python314Packages.sarif-tools
- python314Packages.sarif-tools.dist

  :white_check_mark: 41 packages built:

- behave (python313Packages.behave)
- behave.dist (python313Packages.behave.dist)
- checkov
- checkov.dist
- lue
- lue.dist
- python313Packages.aioswitcher
- python313Packages.aioswitcher.dist
- python313Packages.allure-behave
- python313Packages.allure-behave.dist
- python313Packages.assertpy
- python313Packages.assertpy.dist
- python313Packages.paddleocr
- python313Packages.paddleocr.dist
- python313Packages.pdf2docx
- python313Packages.pdf2docx.dist
- python313Packages.pycep-parser
- python313Packages.pycep-parser.dist
- python313Packages.python-docx
- python313Packages.python-docx.dist
- python313Packages.sismic
- python313Packages.sismic.dist
- python314Packages.aioswitcher
- python314Packages.aioswitcher.dist
- python314Packages.allure-behave
- python314Packages.allure-behave.dist
- python314Packages.assertpy
- python314Packages.assertpy.dist
- python314Packages.behave
- python314Packages.behave.dist
- python314Packages.pdf2docx
- python314Packages.pdf2docx.dist
- python314Packages.pycep-parser
- python314Packages.pycep-parser.dist
- python314Packages.python-docx
- python314Packages.python-docx.dist
- python314Packages.sismic
- python314Packages.sismic.dist
- typ2docx
- typ2docx.dist
- unstructured-api

---

Error logs: `aarch64-darwin`

sarif-tools
<pre>  File &quot;/nix/store/6qcrnl3mh81yc6q37ln3cd4lsal94pcb-python3.13-pluggy-1.6.0/lib/python3.13/site-packages/pluggy/_manager.py&quot;, line 120 in _hookexec
  File &quot;/nix/store/6qcrnl3mh81yc6q37ln3cd4lsal94pcb-python3.13-pluggy-1.6.0/lib/python3.13/site-packages/pluggy/_hooks.py&quot;, line 512 in __call__
  File &quot;/nix/store/bx9hk4sq4gl0zknirz31kfknkzdfnlf2-python3.13-pytest-9.0.3/lib/python3.13/site-packages/_pytest/main.py&quot;, line 396 in pytest_runtestloop
  File &quot;/nix/store/6qcrnl3mh81yc6q37ln3cd4lsal94pcb-python3.13-pluggy-1.6.0/lib/python3.13/site-packages/pluggy/_callers.py&quot;, line 121 in _multicall
  File &quot;/nix/store/6qcrnl3mh81yc6q37ln3cd4lsal94pcb-python3.13-pluggy-1.6.0/lib/python3.13/site-packages/pluggy/_manager.py&quot;, line 120 in _hookexec
  File &quot;/nix/store/6qcrnl3mh81yc6q37ln3cd4lsal94pcb-python3.13-pluggy-1.6.0/lib/python3.13/site-packages/pluggy/_hooks.py&quot;, line 512 in __call__
  File &quot;/nix/store/bx9hk4sq4gl0zknirz31kfknkzdfnlf2-python3.13-pytest-9.0.3/lib/python3.13/site-packages/_pytest/main.py&quot;, line 372 in _main
  File &quot;/nix/store/bx9hk4sq4gl0zknirz31kfknkzdfnlf2-python3.13-pytest-9.0.3/lib/python3.13/site-packages/_pytest/main.py&quot;, line 318 in wrap_session
  File &quot;/nix/store/bx9hk4sq4gl0zknirz31kfknkzdfnlf2-python3.13-pytest-9.0.3/lib/python3.13/site-packages/_pytest/main.py&quot;, line 365 in pytest_cmdline_main
  File &quot;/nix/store/6qcrnl3mh81yc6q37ln3cd4lsal94pcb-python3.13-pluggy-1.6.0/lib/python3.13/site-packages/pluggy/_callers.py&quot;, line 121 in _multicall
  File &quot;/nix/store/6qcrnl3mh81yc6q37ln3cd4lsal94pcb-python3.13-pluggy-1.6.0/lib/python3.13/site-packages/pluggy/_manager.py&quot;, line 120 in _hookexec
  File &quot;/nix/store/6qcrnl3mh81yc6q37ln3cd4lsal94pcb-python3.13-pluggy-1.6.0/lib/python3.13/site-packages/pluggy/_hooks.py&quot;, line 512 in __call__
  File &quot;/nix/store/bx9hk4sq4gl0zknirz31kfknkzdfnlf2-python3.13-pytest-9.0.3/lib/python3.13/site-packages/_pytest/config/__init__.py&quot;, line 199 in main
  File &quot;/nix/store/bx9hk4sq4gl0zknirz31kfknkzdfnlf2-python3.13-pytest-9.0.3/lib/python3.13/site-packages/_pytest/config/__init__.py&quot;, line 223 in console_main
  File &quot;/nix/store/bx9hk4sq4gl0zknirz31kfknkzdfnlf2-python3.13-pytest-9.0.3/lib/python3.13/site-packages/pytest/__main__.py&quot;, line 9 in &lt;module&gt;
  File &quot;&lt;frozen runpy&gt;&quot;, line 88 in _run_code
  File &quot;&lt;frozen runpy&gt;&quot;, line 198 in _run_module_as_main

Extension modules: yaml._yaml, markupsafe._speedups, numpy._core._multiarray_umath, numpy.linalg._umath_linalg, PIL._imaging, kiwisolver._cext, lxml._elementpath, lxml.etree, matplotlib.backends._macosx (total: 9)
/nix/store/s27rmz52h7m2lamw3gp1iykmnc44zqyv-pytest-check-hook/nix-support/setup-hook: line 23: 46656 Abort trap: 6              /nix/store/ygxqin6ydzjfawywqpp5pal8wv6sf5bh-python3-3.13.13/bin/python3.13 &quot;${flagsArray[@]}&quot;</pre>

python314Packages.sarif-tools
<pre>  Binary file &quot;/System/Library/Frameworks/AppKit.framework/Versions/C/AppKit&quot;, at +[NSAppearance _aquaAppearance]+0x3c [0x195541170]
  Binary file &quot;/System/Library/Frameworks/AppKit.framework/Versions/C/AppKit&quot;, at +[NSAppearance appearanceNamed:]+0x20 [0x19551fc14]
  Binary file &quot;/System/Library/Frameworks/AppKit.framework/Versions/C/AppKit&quot;, at -[NSSystemAppearanceProxy init]+0x7c [0x19551f264]
  Binary file &quot;/System/Library/Frameworks/AppKit.framework/Versions/C/AppKit&quot;, at __38+[NSSystemAppearanceProxy systemProxy]_block_invoke+0x18 [0x19551f1d8]
  Binary file &quot;/usr/lib/system/libdispatch.dylib&quot;, at _dispatch_client_callout+0x10 [0x1913a985c]
  Binary file &quot;/usr/lib/system/libdispatch.dylib&quot;, at _dispatch_once_callout+0x20 [0x191392a28]
  Binary file &quot;/System/Library/Frameworks/AppKit.framework/Versions/C/AppKit&quot;, at +[NSSystemAppearanceProxy systemProxy]+0x3c [0x19551f1b4]
  Binary file &quot;/System/Library/Frameworks/AppKit.framework/Versions/C/AppKit&quot;, at -[NSApplication(NSApplicationAppearance_Internal) _registerForAppearanceNotifications]+0x20 [0x19551f144]
  Binary file &quot;/System/Library/Frameworks/AppKit.framework/Versions/C/AppKit&quot;, at -[NSApplication init]+0x38c [0x19551cd9c]
  Binary file &quot;/System/Library/Frameworks/AppKit.framework/Versions/C/AppKit&quot;, at +[NSApplication sharedApplication]+0x80 [0x19551c844]
  Binary file &quot;/nix/store/fwrzn3sybwq01krlry6xphhs4srwgm7p-python3.14-matplotlib-3.10.9/lib/python3.14/site-packages/matplotlib/backends/_macosx.cpython-314-darwin.so&quot;, at FigureCanvas_new+0x3c [0x106ef2bc8]
  Binary file &quot;/nix/store/aqilljq85wr5srwy6a9qj0q6qzgb72kn-python3-3.14.4/lib/libpython3.14.dylib&quot;, at type_call+0x54 [0x103779e28]
  Binary file &quot;/nix/store/aqilljq85wr5srwy6a9qj0q6qzgb72kn-python3-3.14.4/lib/libpython3.14.dylib&quot;, at _PyObject_MakeTpCall+0x168 [0x1036bdfd8]
  Binary file &quot;/nix/store/aqilljq85wr5srwy6a9qj0q6qzgb72kn-python3-3.14.4/lib/libpython3.14.dylib&quot;, at _PyEval_EvalFrameDefault+0x2130 [0x1038519d0]
  Binary file &quot;/nix/store/aqilljq85wr5srwy6a9qj0q6qzgb72kn-python3-3.14.4/lib/libpython3.14.dylib&quot;, at _PyEval_Vector+0x2d4 [0x10384f5a8]
  Binary file &quot;/nix/store/aqilljq85wr5srwy6a9qj0q6qzgb72kn-python3-3.14.4/lib/libpython3.14.dylib&quot;, at _PyObject_VectorcallPrepend+0xa8 [0x1036c053c]
  &lt;truncated rest of calls&gt;

Extension modules: yaml._yaml, markupsafe._speedups, numpy._core._multiarray_umath, numpy.linalg._umath_linalg, PIL._imaging, kiwisolver._cext, lxml._elementpath, lxml.etree, matplotlib.backends._macosx (total: 9)
/nix/store/qk23jn8xsncnnd5vp0fq64lc5w9dqhra-pytest-check-hook/nix-support/setup-hook: line 23: 53197 Abort trap: 6              /nix/store/aqilljq85wr5srwy6a9qj0q6qzgb72kn-python3-3.14.4/bin/python3.14 &quot;${flagsArray[@]}&quot;</pre>
