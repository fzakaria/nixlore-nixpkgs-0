From: "Hythera" <Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] tree-sitter-grammars: unstable 2026-04-28 updates
Date: Tue, 28 Apr 2026 05:35:07 +0000
Message-ID: <514242.c4332621085@nixpkgs.nixlore.dev>
In-Reply-To: <514242@nixpkgs.nixlore.dev>
References: <514242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514242#issuecomment-4332621085
X-GitHub-Login: Hythera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 514242`
Commit: [`b3788e4c81e0bee12ce67b82b9090ede569dfd06`](https://github.com/NixOS/nixpkgs/commit/b3788e4c81e0bee12ce67b82b9090ede569dfd06) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/b3788e4c81e0bee12ce67b82b9090ede569dfd06..pull/514242/head))
Merge: [`c7e3c14c8e2aeea2e9b81abe3daca2a15b6b93f2`](https://github.com/NixOS/nixpkgs/commit/c7e3c14c8e2aeea2e9b81abe3daca2a15b6b93f2)

Logs: https://github.com/Hythera/nixpkgs-review-gha/actions/runs/25023881273

---
### `x86_64-linux`

  :x: 4 packages failed to build:

- python313Packages.tree-sitter-grammars.tree-sitter-git-rebase
- python313Packages.tree-sitter-grammars.tree-sitter-git-rebase.dist
- python314Packages.tree-sitter-grammars.tree-sitter-git-rebase
- python314Packages.tree-sitter-grammars.tree-sitter-git-rebase.dist

  :white_check_mark: 85 packages built:

- diffsitter
- evil-helix
- helix
- python313Packages.tree-sitter-grammars.tree-sitter-blueprint
- python313Packages.tree-sitter-grammars.tree-sitter-blueprint.dist
- python313Packages.tree-sitter-grammars.tree-sitter-caddyfile
- python313Packages.tree-sitter-grammars.tree-sitter-caddyfile.dist
- python313Packages.tree-sitter-grammars.tree-sitter-cel
- python313Packages.tree-sitter-grammars.tree-sitter-cel.dist
- python313Packages.tree-sitter-grammars.tree-sitter-dart
- python313Packages.tree-sitter-grammars.tree-sitter-dart.dist
- python313Packages.tree-sitter-grammars.tree-sitter-fga
- python313Packages.tree-sitter-grammars.tree-sitter-fga.dist
- python313Packages.tree-sitter-grammars.tree-sitter-groovy
- python313Packages.tree-sitter-grammars.tree-sitter-groovy.dist
- python313Packages.tree-sitter-grammars.tree-sitter-ledger
- python313Packages.tree-sitter-grammars.tree-sitter-ledger.dist
- python313Packages.tree-sitter-grammars.tree-sitter-llvm
- python313Packages.tree-sitter-grammars.tree-sitter-llvm.dist
- python313Packages.tree-sitter-grammars.tree-sitter-mail
- python313Packages.tree-sitter-grammars.tree-sitter-mail.dist
- python313Packages.tree-sitter-grammars.tree-sitter-mojo
- python313Packages.tree-sitter-grammars.tree-sitter-mojo.dist
- python313Packages.tree-sitter-grammars.tree-sitter-nu
- python313Packages.tree-sitter-grammars.tree-sitter-nu.dist
- python313Packages.tree-sitter-grammars.tree-sitter-razor
- python313Packages.tree-sitter-grammars.tree-sitter-razor.dist
- python313Packages.tree-sitter-grammars.tree-sitter-rego
- python313Packages.tree-sitter-grammars.tree-sitter-rego.dist
- python313Packages.tree-sitter-grammars.tree-sitter-slint
- python313Packages.tree-sitter-grammars.tree-sitter-slint.dist
- python313Packages.tree-sitter-grammars.tree-sitter-typespec
- python313Packages.tree-sitter-grammars.tree-sitter-typespec.dist
- python313Packages.tree-sitter-grammars.tree-sitter-vento
- python313Packages.tree-sitter-grammars.tree-sitter-vento.dist
- python314Packages.tree-sitter-grammars.tree-sitter-blueprint
- python314Packages.tree-sitter-grammars.tree-sitter-blueprint.dist
- python314Packages.tree-sitter-grammars.tree-sitter-caddyfile
- python314Packages.tree-sitter-grammars.tree-sitter-caddyfile.dist
- python314Packages.tree-sitter-grammars.tree-sitter-cel
- python314Packages.tree-sitter-grammars.tree-sitter-cel.dist
- python314Packages.tree-sitter-grammars.tree-sitter-dart
- python314Packages.tree-sitter-grammars.tree-sitter-dart.dist
- python314Packages.tree-sitter-grammars.tree-sitter-fga
- python314Packages.tree-sitter-grammars.tree-sitter-fga.dist
- python314Packages.tree-sitter-grammars.tree-sitter-groovy
- python314Packages.tree-sitter-grammars.tree-sitter-groovy.dist
- python314Packages.tree-sitter-grammars.tree-sitter-ledger
- python314Packages.tree-sitter-grammars.tree-sitter-ledger.dist
- python314Packages.tree-sitter-grammars.tree-sitter-llvm
- python314Packages.tree-sitter-grammars.tree-sitter-llvm.dist
- python314Packages.tree-sitter-grammars.tree-sitter-mail
- python314Packages.tree-sitter-grammars.tree-sitter-mail.dist
- python314Packages.tree-sitter-grammars.tree-sitter-mojo
- python314Packages.tree-sitter-grammars.tree-sitter-mojo.dist
- python314Packages.tree-sitter-grammars.tree-sitter-nu
- python314Packages.tree-sitter-grammars.tree-sitter-nu.dist
- python314Packages.tree-sitter-grammars.tree-sitter-razor
- python314Packages.tree-sitter-grammars.tree-sitter-razor.dist
- python314Packages.tree-sitter-grammars.tree-sitter-rego
- python314Packages.tree-sitter-grammars.tree-sitter-rego.dist
- python314Packages.tree-sitter-grammars.tree-sitter-slint
- python314Packages.tree-sitter-grammars.tree-sitter-slint.dist
- python314Packages.tree-sitter-grammars.tree-sitter-typespec
- python314Packages.tree-sitter-grammars.tree-sitter-typespec.dist
- python314Packages.tree-sitter-grammars.tree-sitter-vento
- python314Packages.tree-sitter-grammars.tree-sitter-vento.dist
- steelix
- tree-sitter-grammars.tree-sitter-blueprint
- tree-sitter-grammars.tree-sitter-caddyfile
- tree-sitter-grammars.tree-sitter-cel
- tree-sitter-grammars.tree-sitter-dart
- tree-sitter-grammars.tree-sitter-fga
- tree-sitter-grammars.tree-sitter-git-rebase
- tree-sitter-grammars.tree-sitter-groovy
- tree-sitter-grammars.tree-sitter-ledger
- tree-sitter-grammars.tree-sitter-llvm
- tree-sitter-grammars.tree-sitter-mail
- tree-sitter-grammars.tree-sitter-mojo
- tree-sitter-grammars.tree-sitter-nu
- tree-sitter-grammars.tree-sitter-razor
- tree-sitter-grammars.tree-sitter-rego
- tree-sitter-grammars.tree-sitter-slint
- tree-sitter-grammars.tree-sitter-typespec
- tree-sitter-grammars.tree-sitter-vento

---

Error logs: `x86_64-linux`

python313Packages.tree-sitter-grammars.tree-sitter-git-rebase
<pre>
        # Massage each grammar&#x27;s path into an absolute path so later code
        # can find queries, etc.
&gt;       conf = TreeSitterConfig.model_validate_json(json_path.read_text())
               ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
E       pydantic_core._pydantic_core.ValidationError: 1 validation error for TreeSitterConfig
E       metadata.links.funding
E         Input should be a valid URL, input is empty [type=url_parsing, input_value=&#x27;&#x27;, input_type=str]
E           For further information visit https://errors.pydantic.dev/2.12/v/url_parsing

/nix/store/q76m4s711azwvy7n7m28d7yghzh9yc9a-python3.13-python-tree-sitter-git-rebase-1.0.0/lib/python3.13/site-packages/tree_sitter_git_rebase/__init__.py:24: ValidationError
=============================== warnings summary ===============================
tests/test_language.py::test_language
  /build/python-tree-sitter-git-rebase-source/tests/test_language.py:11: DeprecationWarning: int argument support is deprecated
    lang = Language(language())

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/test_language.py::test_config - pydantic_core._pydantic_core.ValidationError: 1 validation error for TreeSi...
==================== 1 failed, 1 passed, 1 warning in 0.73s ====================</pre>

python314Packages.tree-sitter-grammars.tree-sitter-git-rebase
<pre>
        # Massage each grammar&#x27;s path into an absolute path so later code
        # can find queries, etc.
&gt;       conf = TreeSitterConfig.model_validate_json(json_path.read_text())
               ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
E       pydantic_core._pydantic_core.ValidationError: 1 validation error for TreeSitterConfig
E       metadata.links.funding
E         Input should be a valid URL, input is empty [type=url_parsing, input_value=&#x27;&#x27;, input_type=str]
E           For further information visit https://errors.pydantic.dev/2.12/v/url_parsing

/nix/store/571l3cr3n08kdhb1vh66wyjx7ccin9nk-python3.14-python-tree-sitter-git-rebase-1.0.0/lib/python3.14/site-packages/tree_sitter_git_rebase/__init__.py:24: ValidationError
=============================== warnings summary ===============================
tests/test_language.py::test_language
  /build/python-tree-sitter-git-rebase-source/tests/test_language.py:11: DeprecationWarning: int argument support is deprecated
    lang = Language(language())

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/test_language.py::test_config - pydantic_core._pydantic_core.ValidationError: 1 validation error for TreeSi...
==================== 1 failed, 1 passed, 1 warning in 0.34s ====================</pre>

---
### `aarch64-linux`

  :x: 4 packages failed to build:

- python313Packages.tree-sitter-grammars.tree-sitter-git-rebase
- python313Packages.tree-sitter-grammars.tree-sitter-git-rebase.dist
- python314Packages.tree-sitter-grammars.tree-sitter-git-rebase
- python314Packages.tree-sitter-grammars.tree-sitter-git-rebase.dist

  :white_check_mark: 85 packages built:

- diffsitter
- evil-helix
- helix
- python313Packages.tree-sitter-grammars.tree-sitter-blueprint
- python313Packages.tree-sitter-grammars.tree-sitter-blueprint.dist
- python313Packages.tree-sitter-grammars.tree-sitter-caddyfile
- python313Packages.tree-sitter-grammars.tree-sitter-caddyfile.dist
- python313Packages.tree-sitter-grammars.tree-sitter-cel
- python313Packages.tree-sitter-grammars.tree-sitter-cel.dist
- python313Packages.tree-sitter-grammars.tree-sitter-dart
- python313Packages.tree-sitter-grammars.tree-sitter-dart.dist
- python313Packages.tree-sitter-grammars.tree-sitter-fga
- python313Packages.tree-sitter-grammars.tree-sitter-fga.dist
- python313Packages.tree-sitter-grammars.tree-sitter-groovy
- python313Packages.tree-sitter-grammars.tree-sitter-groovy.dist
- python313Packages.tree-sitter-grammars.tree-sitter-ledger
- python313Packages.tree-sitter-grammars.tree-sitter-ledger.dist
- python313Packages.tree-sitter-grammars.tree-sitter-llvm
- python313Packages.tree-sitter-grammars.tree-sitter-llvm.dist
- python313Packages.tree-sitter-grammars.tree-sitter-mail
- python313Packages.tree-sitter-grammars.tree-sitter-mail.dist
- python313Packages.tree-sitter-grammars.tree-sitter-mojo
- python313Packages.tree-sitter-grammars.tree-sitter-mojo.dist
- python313Packages.tree-sitter-grammars.tree-sitter-nu
- python313Packages.tree-sitter-grammars.tree-sitter-nu.dist
- python313Packages.tree-sitter-grammars.tree-sitter-razor
- python313Packages.tree-sitter-grammars.tree-sitter-razor.dist
- python313Packages.tree-sitter-grammars.tree-sitter-rego
- python313Packages.tree-sitter-grammars.tree-sitter-rego.dist
- python313Packages.tree-sitter-grammars.tree-sitter-slint
- python313Packages.tree-sitter-grammars.tree-sitter-slint.dist
- python313Packages.tree-sitter-grammars.tree-sitter-typespec
- python313Packages.tree-sitter-grammars.tree-sitter-typespec.dist
- python313Packages.tree-sitter-grammars.tree-sitter-vento
- python313Packages.tree-sitter-grammars.tree-sitter-vento.dist
- python314Packages.tree-sitter-grammars.tree-sitter-blueprint
- python314Packages.tree-sitter-grammars.tree-sitter-blueprint.dist
- python314Packages.tree-sitter-grammars.tree-sitter-caddyfile
- python314Packages.tree-sitter-grammars.tree-sitter-caddyfile.dist
- python314Packages.tree-sitter-grammars.tree-sitter-cel
- python314Packages.tree-sitter-grammars.tree-sitter-cel.dist
- python314Packages.tree-sitter-grammars.tree-sitter-dart
- python314Packages.tree-sitter-grammars.tree-sitter-dart.dist
- python314Packages.tree-sitter-grammars.tree-sitter-fga
- python314Packages.tree-sitter-grammars.tree-sitter-fga.dist
- python314Packages.tree-sitter-grammars.tree-sitter-groovy
- python314Packages.tree-sitter-grammars.tree-sitter-groovy.dist
- python314Packages.tree-sitter-grammars.tree-sitter-ledger
- python314Packages.tree-sitter-grammars.tree-sitter-ledger.dist
- python314Packages.tree-sitter-grammars.tree-sitter-llvm
- python314Packages.tree-sitter-grammars.tree-sitter-llvm.dist
- python314Packages.tree-sitter-grammars.tree-sitter-mail
- python314Packages.tree-sitter-grammars.tree-sitter-mail.dist
- python314Packages.tree-sitter-grammars.tree-sitter-mojo
- python314Packages.tree-sitter-grammars.tree-sitter-mojo.dist
- python314Packages.tree-sitter-grammars.tree-sitter-nu
- python314Packages.tree-sitter-grammars.tree-sitter-nu.dist
- python314Packages.tree-sitter-grammars.tree-sitter-razor
- python314Packages.tree-sitter-grammars.tree-sitter-razor.dist
- python314Packages.tree-sitter-grammars.tree-sitter-rego
- python314Packages.tree-sitter-grammars.tree-sitter-rego.dist
- python314Packages.tree-sitter-grammars.tree-sitter-slint
- python314Packages.tree-sitter-grammars.tree-sitter-slint.dist
- python314Packages.tree-sitter-grammars.tree-sitter-typespec
- python314Packages.tree-sitter-grammars.tree-sitter-typespec.dist
- python314Packages.tree-sitter-grammars.tree-sitter-vento
- python314Packages.tree-sitter-grammars.tree-sitter-vento.dist
- steelix
- tree-sitter-grammars.tree-sitter-blueprint
- tree-sitter-grammars.tree-sitter-caddyfile
- tree-sitter-grammars.tree-sitter-cel
- tree-sitter-grammars.tree-sitter-dart
- tree-sitter-grammars.tree-sitter-fga
- tree-sitter-grammars.tree-sitter-git-rebase
- tree-sitter-grammars.tree-sitter-groovy
- tree-sitter-grammars.tree-sitter-ledger
- tree-sitter-grammars.tree-sitter-llvm
- tree-sitter-grammars.tree-sitter-mail
- tree-sitter-grammars.tree-sitter-mojo
- tree-sitter-grammars.tree-sitter-nu
- tree-sitter-grammars.tree-sitter-razor
- tree-sitter-grammars.tree-sitter-rego
- tree-sitter-grammars.tree-sitter-slint
- tree-sitter-grammars.tree-sitter-typespec
- tree-sitter-grammars.tree-sitter-vento

---

Error logs: `aarch64-linux`

python313Packages.tree-sitter-grammars.tree-sitter-git-rebase
<pre>
        # Massage each grammar&#x27;s path into an absolute path so later code
        # can find queries, etc.
&gt;       conf = TreeSitterConfig.model_validate_json(json_path.read_text())
               ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
E       pydantic_core._pydantic_core.ValidationError: 1 validation error for TreeSitterConfig
E       metadata.links.funding
E         Input should be a valid URL, input is empty [type=url_parsing, input_value=&#x27;&#x27;, input_type=str]
E           For further information visit https://errors.pydantic.dev/2.12/v/url_parsing

/nix/store/07zfqiy9s327h81zfx9cs4s7sb0c010q-python3.13-python-tree-sitter-git-rebase-1.0.0/lib/python3.13/site-packages/tree_sitter_git_rebase/__init__.py:24: ValidationError
=============================== warnings summary ===============================
tests/test_language.py::test_language
  /build/python-tree-sitter-git-rebase-source/tests/test_language.py:11: DeprecationWarning: int argument support is deprecated
    lang = Language(language())

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/test_language.py::test_config - pydantic_core._pydantic_core.ValidationError: 1 validation error for TreeSi...
==================== 1 failed, 1 passed, 1 warning in 0.23s ====================</pre>

python314Packages.tree-sitter-grammars.tree-sitter-git-rebase
<pre>
        # Massage each grammar&#x27;s path into an absolute path so later code
        # can find queries, etc.
&gt;       conf = TreeSitterConfig.model_validate_json(json_path.read_text())
               ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
E       pydantic_core._pydantic_core.ValidationError: 1 validation error for TreeSitterConfig
E       metadata.links.funding
E         Input should be a valid URL, input is empty [type=url_parsing, input_value=&#x27;&#x27;, input_type=str]
E           For further information visit https://errors.pydantic.dev/2.12/v/url_parsing

/nix/store/96knaj7i5r88l7h8lw43zhlzqbrya525-python3.14-python-tree-sitter-git-rebase-1.0.0/lib/python3.14/site-packages/tree_sitter_git_rebase/__init__.py:24: ValidationError
=============================== warnings summary ===============================
tests/test_language.py::test_language
  /build/python-tree-sitter-git-rebase-source/tests/test_language.py:11: DeprecationWarning: int argument support is deprecated
    lang = Language(language())

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/test_language.py::test_config - pydantic_core._pydantic_core.ValidationError: 1 validation error for TreeSi...
==================== 1 failed, 1 passed, 1 warning in 0.24s ====================</pre>

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 4 packages failed to build:

- python313Packages.tree-sitter-grammars.tree-sitter-git-rebase
- python313Packages.tree-sitter-grammars.tree-sitter-git-rebase.dist
- python314Packages.tree-sitter-grammars.tree-sitter-git-rebase
- python314Packages.tree-sitter-grammars.tree-sitter-git-rebase.dist

  :white_check_mark: 85 packages built:

- diffsitter
- evil-helix
- helix
- python313Packages.tree-sitter-grammars.tree-sitter-blueprint
- python313Packages.tree-sitter-grammars.tree-sitter-blueprint.dist
- python313Packages.tree-sitter-grammars.tree-sitter-caddyfile
- python313Packages.tree-sitter-grammars.tree-sitter-caddyfile.dist
- python313Packages.tree-sitter-grammars.tree-sitter-cel
- python313Packages.tree-sitter-grammars.tree-sitter-cel.dist
- python313Packages.tree-sitter-grammars.tree-sitter-dart
- python313Packages.tree-sitter-grammars.tree-sitter-dart.dist
- python313Packages.tree-sitter-grammars.tree-sitter-fga
- python313Packages.tree-sitter-grammars.tree-sitter-fga.dist
- python313Packages.tree-sitter-grammars.tree-sitter-groovy
- python313Packages.tree-sitter-grammars.tree-sitter-groovy.dist
- python313Packages.tree-sitter-grammars.tree-sitter-ledger
- python313Packages.tree-sitter-grammars.tree-sitter-ledger.dist
- python313Packages.tree-sitter-grammars.tree-sitter-llvm
- python313Packages.tree-sitter-grammars.tree-sitter-llvm.dist
- python313Packages.tree-sitter-grammars.tree-sitter-mail
- python313Packages.tree-sitter-grammars.tree-sitter-mail.dist
- python313Packages.tree-sitter-grammars.tree-sitter-mojo
- python313Packages.tree-sitter-grammars.tree-sitter-mojo.dist
- python313Packages.tree-sitter-grammars.tree-sitter-nu
- python313Packages.tree-sitter-grammars.tree-sitter-nu.dist
- python313Packages.tree-sitter-grammars.tree-sitter-razor
- python313Packages.tree-sitter-grammars.tree-sitter-razor.dist
- python313Packages.tree-sitter-grammars.tree-sitter-rego
- python313Packages.tree-sitter-grammars.tree-sitter-rego.dist
- python313Packages.tree-sitter-grammars.tree-sitter-slint
- python313Packages.tree-sitter-grammars.tree-sitter-slint.dist
- python313Packages.tree-sitter-grammars.tree-sitter-typespec
- python313Packages.tree-sitter-grammars.tree-sitter-typespec.dist
- python313Packages.tree-sitter-grammars.tree-sitter-vento
- python313Packages.tree-sitter-grammars.tree-sitter-vento.dist
- python314Packages.tree-sitter-grammars.tree-sitter-blueprint
- python314Packages.tree-sitter-grammars.tree-sitter-blueprint.dist
- python314Packages.tree-sitter-grammars.tree-sitter-caddyfile
- python314Packages.tree-sitter-grammars.tree-sitter-caddyfile.dist
- python314Packages.tree-sitter-grammars.tree-sitter-cel
- python314Packages.tree-sitter-grammars.tree-sitter-cel.dist
- python314Packages.tree-sitter-grammars.tree-sitter-dart
- python314Packages.tree-sitter-grammars.tree-sitter-dart.dist
- python314Packages.tree-sitter-grammars.tree-sitter-fga
- python314Packages.tree-sitter-grammars.tree-sitter-fga.dist
- python314Packages.tree-sitter-grammars.tree-sitter-groovy
- python314Packages.tree-sitter-grammars.tree-sitter-groovy.dist
- python314Packages.tree-sitter-grammars.tree-sitter-ledger
- python314Packages.tree-sitter-grammars.tree-sitter-ledger.dist
- python314Packages.tree-sitter-grammars.tree-sitter-llvm
- python314Packages.tree-sitter-grammars.tree-sitter-llvm.dist
- python314Packages.tree-sitter-grammars.tree-sitter-mail
- python314Packages.tree-sitter-grammars.tree-sitter-mail.dist
- python314Packages.tree-sitter-grammars.tree-sitter-mojo
- python314Packages.tree-sitter-grammars.tree-sitter-mojo.dist
- python314Packages.tree-sitter-grammars.tree-sitter-nu
- python314Packages.tree-sitter-grammars.tree-sitter-nu.dist
- python314Packages.tree-sitter-grammars.tree-sitter-razor
- python314Packages.tree-sitter-grammars.tree-sitter-razor.dist
- python314Packages.tree-sitter-grammars.tree-sitter-rego
- python314Packages.tree-sitter-grammars.tree-sitter-rego.dist
- python314Packages.tree-sitter-grammars.tree-sitter-slint
- python314Packages.tree-sitter-grammars.tree-sitter-slint.dist
- python314Packages.tree-sitter-grammars.tree-sitter-typespec
- python314Packages.tree-sitter-grammars.tree-sitter-typespec.dist
- python314Packages.tree-sitter-grammars.tree-sitter-vento
- python314Packages.tree-sitter-grammars.tree-sitter-vento.dist
- steelix
- tree-sitter-grammars.tree-sitter-blueprint
- tree-sitter-grammars.tree-sitter-caddyfile
- tree-sitter-grammars.tree-sitter-cel
- tree-sitter-grammars.tree-sitter-dart
- tree-sitter-grammars.tree-sitter-fga
- tree-sitter-grammars.tree-sitter-git-rebase
- tree-sitter-grammars.tree-sitter-groovy
- tree-sitter-grammars.tree-sitter-ledger
- tree-sitter-grammars.tree-sitter-llvm
- tree-sitter-grammars.tree-sitter-mail
- tree-sitter-grammars.tree-sitter-mojo
- tree-sitter-grammars.tree-sitter-nu
- tree-sitter-grammars.tree-sitter-razor
- tree-sitter-grammars.tree-sitter-rego
- tree-sitter-grammars.tree-sitter-slint
- tree-sitter-grammars.tree-sitter-typespec
- tree-sitter-grammars.tree-sitter-vento

---

Error logs: `x86_64-darwin`

python313Packages.tree-sitter-grammars.tree-sitter-git-rebase
<pre>
        # Massage each grammar&#x27;s path into an absolute path so later code
        # can find queries, etc.
&gt;       conf = TreeSitterConfig.model_validate_json(json_path.read_text())
               ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
E       pydantic_core._pydantic_core.ValidationError: 1 validation error for TreeSitterConfig
E       metadata.links.funding
E         Input should be a valid URL, input is empty [type=url_parsing, input_value=&#x27;&#x27;, input_type=str]
E           For further information visit https://errors.pydantic.dev/2.12/v/url_parsing

/nix/store/09cdkdw12w6w0f9aww5adzzxly3r8cws-python3.13-python-tree-sitter-git-rebase-1.0.0/lib/python3.13/site-packages/tree_sitter_git_rebase/__init__.py:24: ValidationError
=============================== warnings summary ===============================
tests/test_language.py::test_language
  /nix/build/nix-7676-4213235176/python-tree-sitter-git-rebase-source/tests/test_language.py:11: DeprecationWarning: int argument support is deprecated
    lang = Language(language())

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/test_language.py::test_config - pydantic_core._pydantic_core.ValidationError: 1 validation error for TreeSi...
==================== 1 failed, 1 passed, 1 warning in 0.34s ====================</pre>

python314Packages.tree-sitter-grammars.tree-sitter-git-rebase
<pre>
        # Massage each grammar&#x27;s path into an absolute path so later code
        # can find queries, etc.
&gt;       conf = TreeSitterConfig.model_validate_json(json_path.read_text())
               ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
E       pydantic_core._pydantic_core.ValidationError: 1 validation error for TreeSitterConfig
E       metadata.links.funding
E         Input should be a valid URL, input is empty [type=url_parsing, input_value=&#x27;&#x27;, input_type=str]
E           For further information visit https://errors.pydantic.dev/2.12/v/url_parsing

/nix/store/liwx89wcslxr3x3vnf2g2fi7lhcs1wcg-python3.14-python-tree-sitter-git-rebase-1.0.0/lib/python3.14/site-packages/tree_sitter_git_rebase/__init__.py:24: ValidationError
=============================== warnings summary ===============================
tests/test_language.py::test_language
  /nix/build/nix-7676-4213235177/python-tree-sitter-git-rebase-source/tests/test_language.py:11: DeprecationWarning: int argument support is deprecated
    lang = Language(language())

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/test_language.py::test_config - pydantic_core._pydantic_core.ValidationError: 1 validation error for TreeSi...
==================== 1 failed, 1 passed, 1 warning in 0.39s ====================</pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 4 packages failed to build:

- python313Packages.tree-sitter-grammars.tree-sitter-git-rebase
- python313Packages.tree-sitter-grammars.tree-sitter-git-rebase.dist
- python314Packages.tree-sitter-grammars.tree-sitter-git-rebase
- python314Packages.tree-sitter-grammars.tree-sitter-git-rebase.dist

  :white_check_mark: 85 packages built:

- diffsitter
- evil-helix
- helix
- python313Packages.tree-sitter-grammars.tree-sitter-blueprint
- python313Packages.tree-sitter-grammars.tree-sitter-blueprint.dist
- python313Packages.tree-sitter-grammars.tree-sitter-caddyfile
- python313Packages.tree-sitter-grammars.tree-sitter-caddyfile.dist
- python313Packages.tree-sitter-grammars.tree-sitter-cel
- python313Packages.tree-sitter-grammars.tree-sitter-cel.dist
- python313Packages.tree-sitter-grammars.tree-sitter-dart
- python313Packages.tree-sitter-grammars.tree-sitter-dart.dist
- python313Packages.tree-sitter-grammars.tree-sitter-fga
- python313Packages.tree-sitter-grammars.tree-sitter-fga.dist
- python313Packages.tree-sitter-grammars.tree-sitter-groovy
- python313Packages.tree-sitter-grammars.tree-sitter-groovy.dist
- python313Packages.tree-sitter-grammars.tree-sitter-ledger
- python313Packages.tree-sitter-grammars.tree-sitter-ledger.dist
- python313Packages.tree-sitter-grammars.tree-sitter-llvm
- python313Packages.tree-sitter-grammars.tree-sitter-llvm.dist
- python313Packages.tree-sitter-grammars.tree-sitter-mail
- python313Packages.tree-sitter-grammars.tree-sitter-mail.dist
- python313Packages.tree-sitter-grammars.tree-sitter-mojo
- python313Packages.tree-sitter-grammars.tree-sitter-mojo.dist
- python313Packages.tree-sitter-grammars.tree-sitter-nu
- python313Packages.tree-sitter-grammars.tree-sitter-nu.dist
- python313Packages.tree-sitter-grammars.tree-sitter-razor
- python313Packages.tree-sitter-grammars.tree-sitter-razor.dist
- python313Packages.tree-sitter-grammars.tree-sitter-rego
- python313Packages.tree-sitter-grammars.tree-sitter-rego.dist
- python313Packages.tree-sitter-grammars.tree-sitter-slint
- python313Packages.tree-sitter-grammars.tree-sitter-slint.dist
- python313Packages.tree-sitter-grammars.tree-sitter-typespec
- python313Packages.tree-sitter-grammars.tree-sitter-typespec.dist
- python313Packages.tree-sitter-grammars.tree-sitter-vento
- python313Packages.tree-sitter-grammars.tree-sitter-vento.dist
- python314Packages.tree-sitter-grammars.tree-sitter-blueprint
- python314Packages.tree-sitter-grammars.tree-sitter-blueprint.dist
- python314Packages.tree-sitter-grammars.tree-sitter-caddyfile
- python314Packages.tree-sitter-grammars.tree-sitter-caddyfile.dist
- python314Packages.tree-sitter-grammars.tree-sitter-cel
- python314Packages.tree-sitter-grammars.tree-sitter-cel.dist
- python314Packages.tree-sitter-grammars.tree-sitter-dart
- python314Packages.tree-sitter-grammars.tree-sitter-dart.dist
- python314Packages.tree-sitter-grammars.tree-sitter-fga
- python314Packages.tree-sitter-grammars.tree-sitter-fga.dist
- python314Packages.tree-sitter-grammars.tree-sitter-groovy
- python314Packages.tree-sitter-grammars.tree-sitter-groovy.dist
- python314Packages.tree-sitter-grammars.tree-sitter-ledger
- python314Packages.tree-sitter-grammars.tree-sitter-ledger.dist
- python314Packages.tree-sitter-grammars.tree-sitter-llvm
- python314Packages.tree-sitter-grammars.tree-sitter-llvm.dist
- python314Packages.tree-sitter-grammars.tree-sitter-mail
- python314Packages.tree-sitter-grammars.tree-sitter-mail.dist
- python314Packages.tree-sitter-grammars.tree-sitter-mojo
- python314Packages.tree-sitter-grammars.tree-sitter-mojo.dist
- python314Packages.tree-sitter-grammars.tree-sitter-nu
- python314Packages.tree-sitter-grammars.tree-sitter-nu.dist
- python314Packages.tree-sitter-grammars.tree-sitter-razor
- python314Packages.tree-sitter-grammars.tree-sitter-razor.dist
- python314Packages.tree-sitter-grammars.tree-sitter-rego
- python314Packages.tree-sitter-grammars.tree-sitter-rego.dist
- python314Packages.tree-sitter-grammars.tree-sitter-slint
- python314Packages.tree-sitter-grammars.tree-sitter-slint.dist
- python314Packages.tree-sitter-grammars.tree-sitter-typespec
- python314Packages.tree-sitter-grammars.tree-sitter-typespec.dist
- python314Packages.tree-sitter-grammars.tree-sitter-vento
- python314Packages.tree-sitter-grammars.tree-sitter-vento.dist
- steelix
- tree-sitter-grammars.tree-sitter-blueprint
- tree-sitter-grammars.tree-sitter-caddyfile
- tree-sitter-grammars.tree-sitter-cel
- tree-sitter-grammars.tree-sitter-dart
- tree-sitter-grammars.tree-sitter-fga
- tree-sitter-grammars.tree-sitter-git-rebase
- tree-sitter-grammars.tree-sitter-groovy
- tree-sitter-grammars.tree-sitter-ledger
- tree-sitter-grammars.tree-sitter-llvm
- tree-sitter-grammars.tree-sitter-mail
- tree-sitter-grammars.tree-sitter-mojo
- tree-sitter-grammars.tree-sitter-nu
- tree-sitter-grammars.tree-sitter-razor
- tree-sitter-grammars.tree-sitter-rego
- tree-sitter-grammars.tree-sitter-slint
- tree-sitter-grammars.tree-sitter-typespec
- tree-sitter-grammars.tree-sitter-vento

---

Error logs: `aarch64-darwin`

python313Packages.tree-sitter-grammars.tree-sitter-git-rebase
<pre>
        # Massage each grammar&#x27;s path into an absolute path so later code
        # can find queries, etc.
&gt;       conf = TreeSitterConfig.model_validate_json(json_path.read_text())
               ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
E       pydantic_core._pydantic_core.ValidationError: 1 validation error for TreeSitterConfig
E       metadata.links.funding
E         Input should be a valid URL, input is empty [type=url_parsing, input_value=&#x27;&#x27;, input_type=str]
E           For further information visit https://errors.pydantic.dev/2.12/v/url_parsing

/nix/store/rwbgb511njbky1qwqwfdx45rmw4c8b8r-python3.13-python-tree-sitter-git-rebase-1.0.0/lib/python3.13/site-packages/tree_sitter_git_rebase/__init__.py:24: ValidationError
=============================== warnings summary ===============================
tests/test_language.py::test_language
  /nix/build/nix-6193-1566086815/python-tree-sitter-git-rebase-source/tests/test_language.py:11: DeprecationWarning: int argument support is deprecated
    lang = Language(language())

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/test_language.py::test_config - pydantic_core._pydantic_core.ValidationError: 1 validation error for TreeSi...
==================== 1 failed, 1 passed, 1 warning in 0.30s ====================</pre>

python314Packages.tree-sitter-grammars.tree-sitter-git-rebase
<pre>
        # Massage each grammar&#x27;s path into an absolute path so later code
        # can find queries, etc.
&gt;       conf = TreeSitterConfig.model_validate_json(json_path.read_text())
               ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
E       pydantic_core._pydantic_core.ValidationError: 1 validation error for TreeSitterConfig
E       metadata.links.funding
E         Input should be a valid URL, input is empty [type=url_parsing, input_value=&#x27;&#x27;, input_type=str]
E           For further information visit https://errors.pydantic.dev/2.12/v/url_parsing

/nix/store/9i8n582p5lbn0icgplqqqxpr74hzmmhi-python3.14-python-tree-sitter-git-rebase-1.0.0/lib/python3.14/site-packages/tree_sitter_git_rebase/__init__.py:24: ValidationError
=============================== warnings summary ===============================
tests/test_language.py::test_language
  /nix/build/nix-6193-1566086819/python-tree-sitter-git-rebase-source/tests/test_language.py:11: DeprecationWarning: int argument support is deprecated
    lang = Language(language())

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/test_language.py::test_config - pydantic_core._pydantic_core.ValidationError: 1 validation error for TreeSi...
==================== 1 failed, 1 passed, 1 warning in 0.33s ====================</pre>
