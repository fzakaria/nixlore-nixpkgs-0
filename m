From: "MiniHarinn" <MiniHarinn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.boolean-py: migrate to pyproject
Date: Sat, 06 Jun 2026 15:42:42 +0000
Message-ID: <528832.c4639494700@nixpkgs.nixlore.dev>
In-Reply-To: <528832@nixpkgs.nixlore.dev>
References: <528832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528832#issuecomment-4639494700
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 528832`
Commit: [`e5e1c6acd43cf79b59f9d08cca24dddfd6e208d4`](https://github.com/NixOS/nixpkgs/commit/e5e1c6acd43cf79b59f9d08cca24dddfd6e208d4) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/e5e1c6acd43cf79b59f9d08cca24dddfd6e208d4..pull/528832/head))
Merge: [`5e89e9860ab73722f606521231caadd95f2cacba`](https://github.com/NixOS/nixpkgs/commit/5e89e9860ab73722f606521231caadd95f2cacba)

Logs: https://github.com/MiniHarinn/nixpkgs-review-gha/actions/runs/27065838511

---
### `x86_64-linux`

  :fast_forward: 2 packages marked as broken and skipped:

- checkov
- checkov.dist

  :white_check_mark: 73 packages built:

- amberol
- cyclonedx-python
- cyclonedx-python.dist
- pip-audit
- pip-audit.dist
- python313Packages.boolean-py
- python313Packages.boolean-py.dist
- python313Packages.coincidence
- python313Packages.coincidence.dist
- python313Packages.cyclonedx-python-lib
- python313Packages.cyclonedx-python-lib.dist
- python313Packages.dict2css
- python313Packages.dict2css.dist
- python313Packages.license-expression
- python313Packages.license-expression.dist
- python313Packages.pyproject-parser
- python313Packages.pyproject-parser.dist
- reuse (python313Packages.reuse)
- reuse.dist (python313Packages.reuse.dist)
- reuse.doc (python313Packages.reuse.doc)
- reuse.man (python313Packages.reuse.man)
- python313Packages.scancode-toolkit
- python313Packages.scancode-toolkit.dist
- python313Packages.sdjson
- python313Packages.sdjson.dist
- python313Packages.spdx-tools
- python313Packages.spdx-tools.dist
- python313Packages.sphinx-jinja2-compat
- python313Packages.sphinx-jinja2-compat.dist
- python313Packages.sphinx-toolbox
- python313Packages.sphinx-toolbox.dist
- python313Packages.tern
- python313Packages.tern.dist
- python313Packages.whey
- python313Packages.whey-pth
- python313Packages.whey-pth.dist
- python313Packages.whey.dist
- python314Packages.boolean-py
- python314Packages.boolean-py.dist
- python314Packages.coincidence
- python314Packages.coincidence.dist
- python314Packages.cyclonedx-python-lib
- python314Packages.cyclonedx-python-lib.dist
- python314Packages.dict2css
- python314Packages.dict2css.dist
- python314Packages.license-expression
- python314Packages.license-expression.dist
- python314Packages.pyproject-parser
- python314Packages.pyproject-parser.dist
- python314Packages.reuse
- python314Packages.reuse.dist
- python314Packages.reuse.doc
- python314Packages.reuse.man
- python314Packages.scancode-toolkit
- python314Packages.scancode-toolkit.dist
- python314Packages.sdjson
- python314Packages.sdjson.dist
- python314Packages.spdx-tools
- python314Packages.spdx-tools.dist
- python314Packages.sphinx-jinja2-compat
- python314Packages.sphinx-jinja2-compat.dist
- python314Packages.sphinx-toolbox
- python314Packages.sphinx-toolbox.dist
- python314Packages.tern
- python314Packages.tern.dist
- python314Packages.whey
- python314Packages.whey-pth
- python314Packages.whey-pth.dist
- python314Packages.whey.dist
- sbomnix
- sbomnix.dist
- strictdoc
- strictdoc.dist

---
### `aarch64-linux`

  :fast_forward: 2 packages marked as broken and skipped:

- checkov
- checkov.dist

  :white_check_mark: 73 packages built:

- amberol
- cyclonedx-python
- cyclonedx-python.dist
- pip-audit
- pip-audit.dist
- python313Packages.boolean-py
- python313Packages.boolean-py.dist
- python313Packages.coincidence
- python313Packages.coincidence.dist
- python313Packages.cyclonedx-python-lib
- python313Packages.cyclonedx-python-lib.dist
- python313Packages.dict2css
- python313Packages.dict2css.dist
- python313Packages.license-expression
- python313Packages.license-expression.dist
- python313Packages.pyproject-parser
- python313Packages.pyproject-parser.dist
- reuse (python313Packages.reuse)
- reuse.dist (python313Packages.reuse.dist)
- reuse.doc (python313Packages.reuse.doc)
- reuse.man (python313Packages.reuse.man)
- python313Packages.scancode-toolkit
- python313Packages.scancode-toolkit.dist
- python313Packages.sdjson
- python313Packages.sdjson.dist
- python313Packages.spdx-tools
- python313Packages.spdx-tools.dist
- python313Packages.sphinx-jinja2-compat
- python313Packages.sphinx-jinja2-compat.dist
- python313Packages.sphinx-toolbox
- python313Packages.sphinx-toolbox.dist
- python313Packages.tern
- python313Packages.tern.dist
- python313Packages.whey
- python313Packages.whey-pth
- python313Packages.whey-pth.dist
- python313Packages.whey.dist
- python314Packages.boolean-py
- python314Packages.boolean-py.dist
- python314Packages.coincidence
- python314Packages.coincidence.dist
- python314Packages.cyclonedx-python-lib
- python314Packages.cyclonedx-python-lib.dist
- python314Packages.dict2css
- python314Packages.dict2css.dist
- python314Packages.license-expression
- python314Packages.license-expression.dist
- python314Packages.pyproject-parser
- python314Packages.pyproject-parser.dist
- python314Packages.reuse
- python314Packages.reuse.dist
- python314Packages.reuse.doc
- python314Packages.reuse.man
- python314Packages.scancode-toolkit
- python314Packages.scancode-toolkit.dist
- python314Packages.sdjson
- python314Packages.sdjson.dist
- python314Packages.spdx-tools
- python314Packages.spdx-tools.dist
- python314Packages.sphinx-jinja2-compat
- python314Packages.sphinx-jinja2-compat.dist
- python314Packages.sphinx-toolbox
- python314Packages.sphinx-toolbox.dist
- python314Packages.tern
- python314Packages.tern.dist
- python314Packages.whey
- python314Packages.whey-pth
- python314Packages.whey-pth.dist
- python314Packages.whey.dist
- sbomnix
- sbomnix.dist
- strictdoc
- strictdoc.dist

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 66 packages built:

- cyclonedx-python
- cyclonedx-python.dist
- pip-audit
- pip-audit.dist
- python313Packages.boolean-py
- python313Packages.boolean-py.dist
- python313Packages.coincidence
- python313Packages.coincidence.dist
- python313Packages.cyclonedx-python-lib
- python313Packages.cyclonedx-python-lib.dist
- python313Packages.dict2css
- python313Packages.dict2css.dist
- python313Packages.license-expression
- python313Packages.license-expression.dist
- python313Packages.pyproject-parser
- python313Packages.pyproject-parser.dist
- reuse (python313Packages.reuse)
- reuse.dist (python313Packages.reuse.dist)
- reuse.doc (python313Packages.reuse.doc)
- reuse.man (python313Packages.reuse.man)
- python313Packages.sdjson
- python313Packages.sdjson.dist
- python313Packages.spdx-tools
- python313Packages.spdx-tools.dist
- python313Packages.sphinx-jinja2-compat
- python313Packages.sphinx-jinja2-compat.dist
- python313Packages.sphinx-toolbox
- python313Packages.sphinx-toolbox.dist
- python313Packages.tern
- python313Packages.tern.dist
- python313Packages.whey
- python313Packages.whey-pth
- python313Packages.whey-pth.dist
- python313Packages.whey.dist
- python314Packages.boolean-py
- python314Packages.boolean-py.dist
- python314Packages.coincidence
- python314Packages.coincidence.dist
- python314Packages.cyclonedx-python-lib
- python314Packages.cyclonedx-python-lib.dist
- python314Packages.dict2css
- python314Packages.dict2css.dist
- python314Packages.license-expression
- python314Packages.license-expression.dist
- python314Packages.pyproject-parser
- python314Packages.pyproject-parser.dist
- python314Packages.reuse
- python314Packages.reuse.dist
- python314Packages.reuse.doc
- python314Packages.reuse.man
- python314Packages.sdjson
- python314Packages.sdjson.dist
- python314Packages.spdx-tools
- python314Packages.spdx-tools.dist
- python314Packages.sphinx-jinja2-compat
- python314Packages.sphinx-jinja2-compat.dist
- python314Packages.sphinx-toolbox
- python314Packages.sphinx-toolbox.dist
- python314Packages.tern
- python314Packages.tern.dist
- python314Packages.whey
- python314Packages.whey-pth
- python314Packages.whey-pth.dist
- python314Packages.whey.dist
- sbomnix
- sbomnix.dist

---
### `aarch64-darwin` (sandbox = relaxed)

  :fast_forward: 2 packages marked as broken and skipped:

- checkov
- checkov.dist

  :white_check_mark: 66 packages built:

- cyclonedx-python
- cyclonedx-python.dist
- pip-audit
- pip-audit.dist
- python313Packages.boolean-py
- python313Packages.boolean-py.dist
- python313Packages.coincidence
- python313Packages.coincidence.dist
- python313Packages.cyclonedx-python-lib
- python313Packages.cyclonedx-python-lib.dist
- python313Packages.dict2css
- python313Packages.dict2css.dist
- python313Packages.license-expression
- python313Packages.license-expression.dist
- python313Packages.pyproject-parser
- python313Packages.pyproject-parser.dist
- reuse (python313Packages.reuse)
- reuse.dist (python313Packages.reuse.dist)
- reuse.doc (python313Packages.reuse.doc)
- reuse.man (python313Packages.reuse.man)
- python313Packages.sdjson
- python313Packages.sdjson.dist
- python313Packages.spdx-tools
- python313Packages.spdx-tools.dist
- python313Packages.sphinx-jinja2-compat
- python313Packages.sphinx-jinja2-compat.dist
- python313Packages.sphinx-toolbox
- python313Packages.sphinx-toolbox.dist
- python313Packages.tern
- python313Packages.tern.dist
- python313Packages.whey
- python313Packages.whey-pth
- python313Packages.whey-pth.dist
- python313Packages.whey.dist
- python314Packages.boolean-py
- python314Packages.boolean-py.dist
- python314Packages.coincidence
- python314Packages.coincidence.dist
- python314Packages.cyclonedx-python-lib
- python314Packages.cyclonedx-python-lib.dist
- python314Packages.dict2css
- python314Packages.dict2css.dist
- python314Packages.license-expression
- python314Packages.license-expression.dist
- python314Packages.pyproject-parser
- python314Packages.pyproject-parser.dist
- python314Packages.reuse
- python314Packages.reuse.dist
- python314Packages.reuse.doc
- python314Packages.reuse.man
- python314Packages.sdjson
- python314Packages.sdjson.dist
- python314Packages.spdx-tools
- python314Packages.spdx-tools.dist
- python314Packages.sphinx-jinja2-compat
- python314Packages.sphinx-jinja2-compat.dist
- python314Packages.sphinx-toolbox
- python314Packages.sphinx-toolbox.dist
- python314Packages.tern
- python314Packages.tern.dist
- python314Packages.whey
- python314Packages.whey-pth
- python314Packages.whey-pth.dist
- python314Packages.whey.dist
- sbomnix
- sbomnix.dist
