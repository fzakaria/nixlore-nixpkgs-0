From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.coverage: 7.13.0 -> 7.13.1
Date: Tue, 30 Dec 2025 08:15:36 +0000
Message-ID: <475042.c3698621092@nixpkgs.nixlore.dev>
In-Reply-To: <475042@nixpkgs.nixlore.dev>
References: <475042@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475042#issuecomment-3698621092
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 475042`
Commit: [`d533b92464709a1264d210e6b2432b768dbf12a9`](https://github.com/NixOS/nixpkgs/commit/d533b92464709a1264d210e6b2432b768dbf12a9) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/d533b92464709a1264d210e6b2432b768dbf12a9..pull/475042/head))
Merge: [`d7f0d29e843a10657b0e91023f01ffa55f27207e`](https://github.com/NixOS/nixpkgs/commit/d7f0d29e843a10657b0e91023f01ffa55f27207e)

Logs: https://github.com/Aleksanaa/nixpkgs-review-gha/actions/runs/20588894121

---
### `aarch64-linux`

  :x: 32 packages failed to build:

- py-wacz (python313Packages.wacz)
- py-wacz.dist (python313Packages.wacz.dist)
- python313Packages.fastapi-mcp
- python313Packages.fastapi-mcp.dist
- python313Packages.txtai
- python313Packages.txtai.dist
- python314Packages.colcon-coveragepy-result
- python314Packages.colcon-coveragepy-result.dist
- python314Packages.fastapi-mcp
- python314Packages.fastapi-mcp.dist
- python314Packages.guidance
- python314Packages.guidance.dist
- python314Packages.hvplot
- python314Packages.hvplot.dist
- python314Packages.intake
- python314Packages.intake.dist
- python314Packages.lifelines
- python314Packages.lifelines.dist
- python314Packages.neurokit2
- python314Packages.neurokit2.dist
- python314Packages.sanic-ext
- python314Packages.sanic-ext.dist
- python314Packages.sphinx-markdown-builder
- python314Packages.sphinx-markdown-builder.dist
- python314Packages.sunpy
- python314Packages.sunpy.dist
- python314Packages.txtai
- python314Packages.txtai.dist
- snowflake-cli
- snowflake-cli.dist
- unblob
- unblob.dist

  :white_check_mark: 217 packages built:

- asn1editor
- asn1editor.dist
- calibre-web
- calibre-web.dist
- codechecker
- codechecker.dist
- dput-ng
- dput-ng.dist
- fastcov
- fastcov.dist
- gcp-scanner
- gcp-scanner.dist
- git-buildpackage
- git-buildpackage.dist
- joycond-cemuhook
- joycond-cemuhook.dist
- kolla
- kolla.dist
- passExtensions.pass-audit
- passExtensions.pass-audit.dist
- passExtensions.pass-audit.man
- python313Packages.aplpy
- python313Packages.aplpy.dist
- python313Packages.astroquery
- python313Packages.astroquery.dist
- python313Packages.asyncpraw
- python313Packages.asyncpraw.dist
- python313Packages.atproto
- python313Packages.atproto.dist
- python313Packages.autograd
- python313Packages.autograd-gamma
- python313Packages.autograd-gamma.dist
- python313Packages.autograd.dist
- python313Packages.ax-platform
- python313Packages.ax-platform.dist
- python313Packages.bokeh-sampledata
- python313Packages.bokeh-sampledata.dist
- python313Packages.colcon-coveragepy-result
- python313Packages.colcon-coveragepy-result.dist
- python313Packages.coverage
- python313Packages.coverage.dist
- python313Packages.coveralls
- python313Packages.coveralls.dist
- python313Packages.deform
- python313Packages.deform.dist
- python313Packages.django-registration
- python313Packages.django-registration.dist
- python313Packages.flask-dance
- python313Packages.flask-dance.dist
- python313Packages.green
- python313Packages.green.dist
- python313Packages.guidance
- python313Packages.guidance-stitch
- python313Packages.guidance-stitch.dist
- python313Packages.guidance.dist
- python313Packages.gwcs
- python313Packages.gwcs.dist
- python313Packages.hvplot
- python313Packages.hvplot.dist
- python313Packages.intake
- python313Packages.intake.dist
- python313Packages.ipydatawidgets
- python313Packages.ipydatawidgets.dist
- python313Packages.kbcstorage
- python313Packages.kbcstorage.dist
- python313Packages.lifelines
- python313Packages.lifelines.dist
- python313Packages.meep
- python313Packages.miss-hit
- python313Packages.miss-hit-core
- python313Packages.miss-hit-core.dist
- python313Packages.miss-hit.dist
- python313Packages.nbval
- python313Packages.nbval.dist
- python313Packages.neurokit2
- python313Packages.neurokit2.dist
- python313Packages.plopp
- python313Packages.plopp.dist
- python313Packages.plyara
- python313Packages.plyara.dist
- python313Packages.pvextractor
- python313Packages.pvextractor.dist
- python313Packages.pyairtable
- python313Packages.pyairtable.dist
- python313Packages.pyghmi
- python313Packages.pyghmi.dist
- python313Packages.pymanopt
- python313Packages.pymanopt.dist
- python313Packages.pymoo
- python313Packages.pymoo.dist
- python313Packages.pyprecice
- python313Packages.pyprecice.dist
- python313Packages.pyquerylist
- python313Packages.pyquerylist.dist
- python313Packages.pyregion
- python313Packages.pyregion.dist
- python313Packages.pytest-astropy
- python313Packages.pytest-astropy.dist
- python313Packages.pytest-cov
- python313Packages.pytest-cov.dist
- python313Packages.pytest-testmon
- python313Packages.pytest-testmon.dist
- python313Packages.pythreejs
- python313Packages.pythreejs.dist
- python313Packages.pyvo
- python313Packages.pyvo.dist
- python313Packages.radio-beam
- python313Packages.radio-beam.dist
- python313Packages.reproject
- python313Packages.reproject.dist
- python313Packages.sanic-ext
- python313Packages.sanic-ext.dist
- python313Packages.schemdraw
- python313Packages.schemdraw.dist
- python313Packages.session-info2
- python313Packages.session-info2.dist
- python313Packages.setuptools-git-versioning
- python313Packages.setuptools-git-versioning.dist
- python313Packages.spectral-cube
- python313Packages.spectral-cube.dist
- python313Packages.sphinx-markdown-builder
- python313Packages.sphinx-markdown-builder.dist
- python313Packages.sunpy
- python313Packages.sunpy.dist
- python313Packages.syne-tune
- python313Packages.syne-tune.dist
- python313Packages.ziafont
- python313Packages.ziafont.dist
- python313Packages.ziamath
- python313Packages.ziamath.dist
- python314Packages.aplpy
- python314Packages.aplpy.dist
- python314Packages.astroquery
- python314Packages.astroquery.dist
- python314Packages.asyncpraw
- python314Packages.asyncpraw.dist
- python314Packages.atproto
- python314Packages.atproto.dist
- python314Packages.autograd
- python314Packages.autograd-gamma
- python314Packages.autograd-gamma.dist
- python314Packages.autograd.dist
- python314Packages.bokeh-sampledata
- python314Packages.bokeh-sampledata.dist
- python314Packages.coverage
- python314Packages.coverage.dist
- python314Packages.coveralls
- python314Packages.coveralls.dist
- python314Packages.deform
- python314Packages.deform.dist
- python314Packages.django-registration
- python314Packages.django-registration.dist
- python314Packages.flask-dance
- python314Packages.flask-dance.dist
- python314Packages.green
- python314Packages.green.dist
- python314Packages.guidance-stitch
- python314Packages.guidance-stitch.dist
- python314Packages.gwcs
- python314Packages.gwcs.dist
- python314Packages.ipydatawidgets
- python314Packages.ipydatawidgets.dist
- python314Packages.kbcstorage
- python314Packages.kbcstorage.dist
- python314Packages.meep
- python314Packages.miss-hit
- python314Packages.miss-hit-core
- python314Packages.miss-hit-core.dist
- python314Packages.miss-hit.dist
- python314Packages.nbval
- python314Packages.nbval.dist
- python314Packages.plyara
- python314Packages.plyara.dist
- python314Packages.pvextractor
- python314Packages.pvextractor.dist
- python314Packages.pyairtable
- python314Packages.pyairtable.dist
- python314Packages.pyghmi
- python314Packages.pyghmi.dist
- python314Packages.pyprecice
- python314Packages.pyprecice.dist
- python314Packages.pyquerylist
- python314Packages.pyquerylist.dist
- python314Packages.pyregion
- python314Packages.pyregion.dist
- python314Packages.pytest-astropy
- python314Packages.pytest-astropy.dist
- python314Packages.pytest-cov
- python314Packages.pytest-cov.dist
- python314Packages.pytest-testmon
- python314Packages.pytest-testmon.dist
- python314Packages.pythreejs
- python314Packages.pythreejs.dist
- python314Packages.pyvo
- python314Packages.pyvo.dist
- python314Packages.radio-beam
- python314Packages.radio-beam.dist
- python314Packages.reproject
- python314Packages.reproject.dist
- python314Packages.schemdraw
- python314Packages.schemdraw.dist
- python314Packages.session-info2
- python314Packages.session-info2.dist
- python314Packages.setuptools-git-versioning
- python314Packages.setuptools-git-versioning.dist
- python314Packages.spectral-cube
- python314Packages.spectral-cube.dist
- python314Packages.ziafont
- python314Packages.ziafont.dist
- python314Packages.ziamath
- python314Packages.ziamath.dist
- scriv
- scriv.dist
- sphinx-lint
- sphinx-lint.dist
- tuir
- tuir.dist

---

Error logs: `aarch64-linux`

snowflake-cli
<pre>    ...
    Enter key length [2048]: 4096
  - Enter private key passphrase []:
  + Enter private key passphrase:
    +- Error ----------------------------------------------------------------------+
    ...
    &#x27;&#x27;&#x27;
FAILED tests/auth/test_auth.py::test_rotate_other_public_key_set_options[KEY-KEY] - AssertionError: assert [+ received] == [- snapshot]
    &#x27;&#x27;&#x27;
    Enter key length [2048]: 4096
  - Enter private key passphrase []:
  + Enter private key passphrase:
    Rotate completed.
    ...
    &#x27;&#x27;&#x27;
ERROR tests/test_project_definition_generate_json_schema.py::test_generated_json_correspond_to_project_definition_model - TypeError: ProjectDefinitionGenerateJsonSchema.__init__() got an unexpected keyword argument &#x27;union_format&#x27;
ERROR tests/test_project_definition_generate_json_schema.py::test_generated_json_contains_properties_generated_from_references - TypeError: ProjectDefinitionGenerateJsonSchema.__init__() got an unexpected keyword argument &#x27;union_format&#x27;
!!!!!!!!!!!!!!!!!!!!!!!!!! stopping after 15 failures !!!!!!!!!!!!!!!!!!!!!!!!!!
!!!!!!!!!!!! xdist.dsession.Interrupted: stopping after 10 failures !!!!!!!!!!!!
= 13 failed, 1960 passed, 19 skipped, 1 xfailed, 58656 warnings, 2 errors in 131.06s (0:02:11) =</pre>

unblob
<pre>=============================== warnings summary ===============================
tests/test_handlers.py: 1560 warnings
  /nix/store/y88crn50yx35fiiwcjx6xqwi6ahk7mlq-python3-3.13.11/lib/python3.13/multiprocessing/popen_fork.py:67: DeprecationWarning: This process (pid=1630) is multi-threaded, use of fork() may lead to deadlocks in the child.
    self.pid = os.fork()

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/test_handlers.py::test_all_handlers[archive.cpio.cpio_portable_ascii] - Failed:
FAILED tests/test_handlers.py::test_all_handlers[archive.cpio.cpio_portable_ascii_crc] - Failed:
FAILED tests/test_handlers.py::test_all_handlers[archive.cpio.cpio_portable_old_ascii] - Failed:
FAILED tests/test_handlers.py::test_all_handlers[archive.engeniustech.engenius] - Failed:
FAILED tests/test_handlers.py::test_all_handlers[archive.partclone] - Failed:
FAILED tests/test_handlers.py::test_all_handlers[archive.tar] - Failed:
FAILED tests/test_handlers.py::test_all_handlers[executable.elf.elf32] - Failed:
FAILED tests/test_handlers.py::test_all_handlers[executable.elf.elf64] - Failed:
FAILED tests/test_handlers.py::test_all_handlers[filesystem.android.erofs] - Failed:
FAILED tests/test_handlers.py::test_all_handlers[filesystem.iso9660] - Failed:
FAILED tests/test_handlers.py::test_all_handlers[filesystem.ntfs] - Failed:
FAILED tests/test_handlers.py::test_all_handlers[filesystem.yaffs] - Failed:
= 12 failed, 936 passed, 1 skipped, 1 deselected, 1560 warnings in 75.56s (0:01:15) =</pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 80 packages failed to build:

- py-wacz (python313Packages.wacz)
- py-wacz.dist (python313Packages.wacz.dist)
- python313Packages.aplpy
- python313Packages.aplpy.dist
- python313Packages.ax-platform
- python313Packages.ax-platform.dist
- python313Packages.fastapi-mcp
- python313Packages.fastapi-mcp.dist
- python313Packages.guidance
- python313Packages.guidance.dist
- python313Packages.hvplot
- python313Packages.hvplot.dist
- python313Packages.intake
- python313Packages.intake.dist
- python313Packages.lifelines
- python313Packages.lifelines.dist
- python313Packages.neurokit2
- python313Packages.neurokit2.dist
- python313Packages.pvextractor
- python313Packages.pvextractor.dist
- python313Packages.pymoo
- python313Packages.pymoo.dist
- python313Packages.reproject
- python313Packages.reproject.dist
- python313Packages.sanic-ext
- python313Packages.sanic-ext.dist
- python313Packages.schemdraw
- python313Packages.schemdraw.dist
- python313Packages.session-info2
- python313Packages.session-info2.dist
- python313Packages.spectral-cube
- python313Packages.spectral-cube.dist
- python313Packages.sunpy
- python313Packages.sunpy.dist
- python313Packages.syne-tune
- python313Packages.syne-tune.dist
- python313Packages.ziafont
- python313Packages.ziafont.dist
- python313Packages.ziamath
- python313Packages.ziamath.dist
- python314Packages.aplpy
- python314Packages.aplpy.dist
- python314Packages.colcon-coveragepy-result
- python314Packages.colcon-coveragepy-result.dist
- python314Packages.fastapi-mcp
- python314Packages.fastapi-mcp.dist
- python314Packages.guidance
- python314Packages.guidance.dist
- python314Packages.hvplot
- python314Packages.hvplot.dist
- python314Packages.intake
- python314Packages.intake.dist
- python314Packages.lifelines
- python314Packages.lifelines.dist
- python314Packages.neurokit2
- python314Packages.neurokit2.dist
- python314Packages.pvextractor
- python314Packages.pvextractor.dist
- python314Packages.reproject
- python314Packages.reproject.dist
- python314Packages.sanic-ext
- python314Packages.sanic-ext.dist
- python314Packages.schemdraw
- python314Packages.schemdraw.dist
- python314Packages.session-info2
- python314Packages.session-info2.dist
- python314Packages.spectral-cube
- python314Packages.spectral-cube.dist
- python314Packages.sphinx-markdown-builder
- python314Packages.sphinx-markdown-builder.dist
- python314Packages.sunpy
- python314Packages.sunpy.dist
- python314Packages.ziafont
- python314Packages.ziafont.dist
- python314Packages.ziamath
- python314Packages.ziamath.dist
- snowflake-cli
- snowflake-cli.dist
- tuir
- tuir.dist

  :white_check_mark: 152 packages built:

- asn1editor
- asn1editor.dist
- calibre-web
- calibre-web.dist
- codechecker
- codechecker.dist
- gcp-scanner
- gcp-scanner.dist
- git-buildpackage
- git-buildpackage.dist
- kolla
- kolla.dist
- python313Packages.astroquery
- python313Packages.astroquery.dist
- python313Packages.asyncpraw
- python313Packages.asyncpraw.dist
- python313Packages.atproto
- python313Packages.atproto.dist
- python313Packages.autograd
- python313Packages.autograd-gamma
- python313Packages.autograd-gamma.dist
- python313Packages.autograd.dist
- python313Packages.bokeh-sampledata
- python313Packages.bokeh-sampledata.dist
- python313Packages.colcon-coveragepy-result
- python313Packages.colcon-coveragepy-result.dist
- python313Packages.coverage
- python313Packages.coverage.dist
- python313Packages.coveralls
- python313Packages.coveralls.dist
- python313Packages.deform
- python313Packages.deform.dist
- python313Packages.django-registration
- python313Packages.django-registration.dist
- python313Packages.flask-dance
- python313Packages.flask-dance.dist
- python313Packages.green
- python313Packages.green.dist
- python313Packages.guidance-stitch
- python313Packages.guidance-stitch.dist
- python313Packages.gwcs
- python313Packages.gwcs.dist
- python313Packages.ipydatawidgets
- python313Packages.ipydatawidgets.dist
- python313Packages.kbcstorage
- python313Packages.kbcstorage.dist
- python313Packages.miss-hit
- python313Packages.miss-hit-core
- python313Packages.miss-hit-core.dist
- python313Packages.miss-hit.dist
- python313Packages.nbval
- python313Packages.nbval.dist
- python313Packages.plyara
- python313Packages.plyara.dist
- python313Packages.pyairtable
- python313Packages.pyairtable.dist
- python313Packages.pyghmi
- python313Packages.pyghmi.dist
- python313Packages.pymanopt
- python313Packages.pymanopt.dist
- python313Packages.pyprecice
- python313Packages.pyprecice.dist
- python313Packages.pyquerylist
- python313Packages.pyquerylist.dist
- python313Packages.pyregion
- python313Packages.pyregion.dist
- python313Packages.pytest-astropy
- python313Packages.pytest-astropy.dist
- python313Packages.pytest-cov
- python313Packages.pytest-cov.dist
- python313Packages.pytest-testmon
- python313Packages.pytest-testmon.dist
- python313Packages.pythreejs
- python313Packages.pythreejs.dist
- python313Packages.pyvo
- python313Packages.pyvo.dist
- python313Packages.radio-beam
- python313Packages.radio-beam.dist
- python313Packages.setuptools-git-versioning
- python313Packages.setuptools-git-versioning.dist
- python313Packages.sphinx-markdown-builder
- python313Packages.sphinx-markdown-builder.dist
- python314Packages.astroquery
- python314Packages.astroquery.dist
- python314Packages.asyncpraw
- python314Packages.asyncpraw.dist
- python314Packages.atproto
- python314Packages.atproto.dist
- python314Packages.autograd
- python314Packages.autograd-gamma
- python314Packages.autograd-gamma.dist
- python314Packages.autograd.dist
- python314Packages.bokeh-sampledata
- python314Packages.bokeh-sampledata.dist
- python314Packages.coverage
- python314Packages.coverage.dist
- python314Packages.coveralls
- python314Packages.coveralls.dist
- python314Packages.deform
- python314Packages.deform.dist
- python314Packages.django-registration
- python314Packages.django-registration.dist
- python314Packages.flask-dance
- python314Packages.flask-dance.dist
- python314Packages.green
- python314Packages.green.dist
- python314Packages.guidance-stitch
- python314Packages.guidance-stitch.dist
- python314Packages.gwcs
- python314Packages.gwcs.dist
- python314Packages.ipydatawidgets
- python314Packages.ipydatawidgets.dist
- python314Packages.kbcstorage
- python314Packages.kbcstorage.dist
- python314Packages.miss-hit
- python314Packages.miss-hit-core
- python314Packages.miss-hit-core.dist
- python314Packages.miss-hit.dist
- python314Packages.nbval
- python314Packages.nbval.dist
- python314Packages.plyara
- python314Packages.plyara.dist
- python314Packages.pyairtable
- python314Packages.pyairtable.dist
- python314Packages.pyghmi
- python314Packages.pyghmi.dist
- python314Packages.pyprecice
- python314Packages.pyprecice.dist
- python314Packages.pyquerylist
- python314Packages.pyquerylist.dist
- python314Packages.pyregion
- python314Packages.pyregion.dist
- python314Packages.pytest-astropy
- python314Packages.pytest-astropy.dist
- python314Packages.pytest-cov
- python314Packages.pytest-cov.dist
- python314Packages.pytest-testmon
- python314Packages.pytest-testmon.dist
- python314Packages.pythreejs
- python314Packages.pythreejs.dist
- python314Packages.pyvo
- python314Packages.pyvo.dist
- python314Packages.radio-beam
- python314Packages.radio-beam.dist
- python314Packages.setuptools-git-versioning
- python314Packages.setuptools-git-versioning.dist
- scriv
- scriv.dist
- sphinx-lint
- sphinx-lint.dist
- unblob
- unblob.dist

---

Error logs: `aarch64-darwin`

python313Packages.sanic-ext
<pre>FAILED tests/extra/test_validation.py::test_literal_3_10[_dataclass_spec] - PermissionError: [Errno 1] Operation not permitted
FAILED tests/extra/test_validation.py::test_literal_3_10[_attrs_spec] - PermissionError: [Errno 1] Operation not permitted
FAILED tests/extra/test_validation.py::test_literal_3_10[_msgspec_spec] - PermissionError: [Errno 1] Operation not permitted
FAILED tests/extra/test_validation.py::test_literal_3_10[_pydantic_spec] - PermissionError: [Errno 1] Operation not permitted
FAILED tests/extra/test_validation_attrs.py::test_validate_json - PermissionError: [Errno 1] Operation not permitted
FAILED tests/extra/test_validation_attrs.py::test_validate_form - PermissionError: [Errno 1] Operation not permitted
FAILED tests/extra/test_validation_attrs.py::test_validate_query - PermissionError: [Errno 1] Operation not permitted
FAILED tests/extra/test_validation_dataclass.py::test_validate_json - PermissionError: [Errno 1] Operation not permitted
FAILED tests/extra/test_validation_dataclass.py::test_validate_form - PermissionError: [Errno 1] Operation not permitted
FAILED tests/extra/test_validation_dataclass.py::test_validate_query - PermissionError: [Errno 1] Operation not permitted
FAILED tests/extra/test_validation_msgspec.py::test_validate_json - PermissionError: [Errno 1] Operation not permitted
FAILED tests/extra/test_validation_msgspec.py::test_validate_form - PermissionError: [Errno 1] Operation not permitted
FAILED tests/extra/test_validation_msgspec.py::test_validate_query - PermissionError: [Errno 1] Operation not permitted
FAILED tests/extra/test_validation_multiple.py::test_both_body_and_query - PermissionError: [Errno 1] Operation not permitted
FAILED tests/extra/test_validation_pydantic.py::test_validate_json - PermissionError: [Errno 1] Operation not permitted
FAILED tests/extra/test_validation_pydantic.py::test_validate_form - PermissionError: [Errno 1] Operation not permitted
FAILED tests/extra/test_validation_pydantic.py::test_validate_query - PermissionError: [Errno 1] Operation not permitted
FAILED tests/extra/test_validation_pydantic.py::test_success_validate_form_custom_message - PermissionError: [Errno 1] Operation not permitted
FAILED tests/extra/test_validation_pydantic.py::test_error_validate_form_custom_message - PermissionError: [Errno 1] Operation not permitted
========== 151 failed, 368 passed, 3 deselected, 4 warnings in 7.63s ===========</pre>

python313Packages.session-info2
<pre>    ~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^
  File &quot;/nix/store/48ak878425b9wyrkwd826d2043m3ii36-python3-3.13.11/lib/python3.13/contextlib.py&quot;, line 619, in __exit__
    raise exc
  File &quot;/nix/store/48ak878425b9wyrkwd826d2043m3ii36-python3-3.13.11/lib/python3.13/contextlib.py&quot;, line 604, in __exit__
    if cb(*exc_details):
       ~~^^^^^^^^^^^^^^
  File &quot;/nix/store/48ak878425b9wyrkwd826d2043m3ii36-python3-3.13.11/lib/python3.13/contextlib.py&quot;, line 482, in _exit_wrapper
    callback(*args, **kwds)
    ~~~~~~~~^^^^^^^^^^^^^^^
  File &quot;/nix/store/8nzrba003xq0pw25d6vm9154nfn5xm7c-python3.13-pytest-8.4.2/lib/python3.13/site-packages/_pytest/unraisableexception.py&quot;, line 95, in cleanup
    collect_unraisable(config)
    ~~~~~~~~~~~~~~~~~~^^^^^^^^
  File &quot;/nix/store/8nzrba003xq0pw25d6vm9154nfn5xm7c-python3.13-pytest-8.4.2/lib/python3.13/site-packages/_pytest/unraisableexception.py&quot;, line 79, in collect_unraisable
    raise errors[0]
  File &quot;/nix/store/8nzrba003xq0pw25d6vm9154nfn5xm7c-python3.13-pytest-8.4.2/lib/python3.13/site-packages/_pytest/unraisableexception.py&quot;, line 67, in collect_unraisable
    warnings.warn(pytest.PytestUnraisableExceptionWarning(msg))
    ~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
pytest.PytestUnraisableExceptionWarning: Exception ignored in: &lt;socket.socket fd=17, family=2, type=1, proto=0, laddr=(&#x27;0.0.0.0&#x27;, 0)&gt;
Enable tracemalloc to get traceback where the object was allocated.
See https://docs.pytest.org/en/stable/how-to/capture-warnings.html#resource-warnings for more info.</pre>

python313Packages.ziafont
<pre>ERROR test/testgpos.ipynb::Cell 4 - PermissionError: [Errno 1] Operation not permitted
ERROR test/testgpos.ipynb::Cell 5 - PermissionError: [Errno 1] Operation not permitted
ERROR test/testgpos.ipynb::Cell 6 - PermissionError: [Errno 1] Operation not permitted
ERROR test/testgpos.ipynb::Cell 7 - PermissionError: [Errno 1] Operation not permitted
ERROR test/testgpos.ipynb::Cell 8 - PermissionError: [Errno 1] Operation not permitted
ERROR test/testgsub.ipynb::Cell 0 - PermissionError: [Errno 1] Operation not permitted
ERROR test/testgsub.ipynb::Cell 1 - PermissionError: [Errno 1] Operation not permitted
ERROR test/testgsub.ipynb::Cell 2 - PermissionError: [Errno 1] Operation not permitted
ERROR test/testgsub.ipynb::Cell 3 - PermissionError: [Errno 1] Operation not permitted
ERROR test/testgsub.ipynb::Cell 4 - PermissionError: [Errno 1] Operation not permitted
ERROR test/testgsub.ipynb::Cell 5 - PermissionError: [Errno 1] Operation not permitted
ERROR test/testgsub.ipynb::Cell 6 - PermissionError: [Errno 1] Operation not permitted
ERROR test/testgsub.ipynb::Cell 7 - PermissionError: [Errno 1] Operation not permitted
ERROR test/testgsub.ipynb::Cell 8 - PermissionError: [Errno 1] Operation not permitted
ERROR test/testgsub.ipynb::Cell 9 - PermissionError: [Errno 1] Operation not permitted
ERROR test/testgsub.ipynb::Cell 10 - PermissionError: [Errno 1] Operation not permitted
ERROR test/testgsub.ipynb::Cell 11 - PermissionError: [Errno 1] Operation not permitted
ERROR test/testgsub.ipynb::Cell 12 - PermissionError: [Errno 1] Operation not permitted
ERROR test/testgsub.ipynb::Cell 13 - PermissionError: [Errno 1] Operation not permitted
============================= 95 errors in 15.47s ==============================</pre>

python314Packages.session-info2
<pre>    self.__exit__(None, None, None)
    ~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^
  File &quot;/nix/store/0iw3akzx6ygiqzpxi9s422sc2fl6190g-python3-3.14.2/lib/python3.14/contextlib.py&quot;, line 619, in __exit__
    raise exc
  File &quot;/nix/store/0iw3akzx6ygiqzpxi9s422sc2fl6190g-python3-3.14.2/lib/python3.14/contextlib.py&quot;, line 604, in __exit__
    if cb(*exc_details):
       ~~^^^^^^^^^^^^^^
  File &quot;/nix/store/0iw3akzx6ygiqzpxi9s422sc2fl6190g-python3-3.14.2/lib/python3.14/contextlib.py&quot;, line 482, in _exit_wrapper
    callback(*args, **kwds)
    ~~~~~~~~^^^^^^^^^^^^^^^
  File &quot;/nix/store/hbyxhww3zmaqqf44rpif52pphiprrp1f-python3.14-pytest-8.4.2/lib/python3.14/site-packages/_pytest/unraisableexception.py&quot;, line 95, in cleanup
    collect_unraisable(config)
    ~~~~~~~~~~~~~~~~~~^^^^^^^^
  File &quot;/nix/store/hbyxhww3zmaqqf44rpif52pphiprrp1f-python3.14-pytest-8.4.2/lib/python3.14/site-packages/_pytest/unraisableexception.py&quot;, line 79, in collect_unraisable
    raise errors[0]
  File &quot;/nix/store/hbyxhww3zmaqqf44rpif52pphiprrp1f-python3.14-pytest-8.4.2/lib/python3.14/site-packages/_pytest/unraisableexception.py&quot;, line 67, in collect_unraisable
    warnings.warn(pytest.PytestUnraisableExceptionWarning(msg))
    ~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
pytest.PytestUnraisableExceptionWarning: Exception ignored while finalizing socket &lt;socket.socket fd=14, family=2, type=1, proto=0, laddr=(&#x27;0.0.0.0&#x27;, 0)&gt;: None
</pre>

python314Packages.ziafont
<pre>ERROR test/testgpos.ipynb::Cell 4 - PermissionError: [Errno 1] Operation not permitted
ERROR test/testgpos.ipynb::Cell 5 - PermissionError: [Errno 1] Operation not permitted
ERROR test/testgpos.ipynb::Cell 6 - PermissionError: [Errno 1] Operation not permitted
ERROR test/testgpos.ipynb::Cell 7 - PermissionError: [Errno 1] Operation not permitted
ERROR test/testgpos.ipynb::Cell 8 - PermissionError: [Errno 1] Operation not permitted
ERROR test/testgsub.ipynb::Cell 0 - PermissionError: [Errno 1] Operation not permitted
ERROR test/testgsub.ipynb::Cell 1 - PermissionError: [Errno 1] Operation not permitted
ERROR test/testgsub.ipynb::Cell 2 - PermissionError: [Errno 1] Operation not permitted
ERROR test/testgsub.ipynb::Cell 3 - PermissionError: [Errno 1] Operation not permitted
ERROR test/testgsub.ipynb::Cell 4 - PermissionError: [Errno 1] Operation not permitted
ERROR test/testgsub.ipynb::Cell 5 - PermissionError: [Errno 1] Operation not permitted
ERROR test/testgsub.ipynb::Cell 6 - PermissionError: [Errno 1] Operation not permitted
ERROR test/testgsub.ipynb::Cell 7 - PermissionError: [Errno 1] Operation not permitted
ERROR test/testgsub.ipynb::Cell 8 - PermissionError: [Errno 1] Operation not permitted
ERROR test/testgsub.ipynb::Cell 9 - PermissionError: [Errno 1] Operation not permitted
ERROR test/testgsub.ipynb::Cell 10 - PermissionError: [Errno 1] Operation not permitted
ERROR test/testgsub.ipynb::Cell 11 - PermissionError: [Errno 1] Operation not permitted
ERROR test/testgsub.ipynb::Cell 12 - PermissionError: [Errno 1] Operation not permitted
ERROR test/testgsub.ipynb::Cell 13 - PermissionError: [Errno 1] Operation not permitted
============================= 95 errors in 24.19s ==============================</pre>

snowflake-cli
<pre>  + | --format                       [table|json|json_ext|  Specifies the output   |
  - |                                CSV]                   format.                |
  + |                                csv]                   format.                |
    |                                                       [default: TABLE]       |
    ...
    &#x27;&#x27;&#x27;
FAILED tests/api/commands/test_snow_typer.py::test_command_with_connection_options - AssertionError: assert [+ received] == [- snapshot]
    &#x27;&#x27;&#x27;
    ...
    +- Arguments ------------------------------------------------------------------+
  - | *    name      TEXT  [default: None] [required]                              |
  + | *    name      TEXT  [required]                                              |
    +------------------------------------------------------------------------------+
    ...
    ......
ERROR tests/test_project_definition_generate_json_schema.py::test_generated_json_correspond_to_project_definition_model - TypeError: ProjectDefinitionGenerateJsonSchema.__init__() got an unexpected keyword argument &#x27;union_format&#x27;
ERROR tests/test_project_definition_generate_json_schema.py::test_generated_json_contains_properties_generated_from_references - TypeError: ProjectDefinitionGenerateJsonSchema.__init__() got an unexpected keyword argument &#x27;union_format&#x27;
!!!!!!!!!!!!!!!!!!!!!!!!!! stopping after 10 failures !!!!!!!!!!!!!!!!!!!!!!!!!!
!!!!!!!!!!!! xdist.dsession.Interrupted: stopping after 10 failures !!!!!!!!!!!!
= 8 failed, 3060 passed, 1 skipped, 46738 warnings, 2 errors in 230.73s (0:03:50) =</pre>

tuir
<pre>  Assuming this really is an XML document, what you&#x27;re doing might work, but you should know that using an XML parser will be more reliable. To parse this document as XML, make sure you have the Python package &#x27;lxml&#x27; installed, and pass the keyword argument `features=&quot;xml&quot;` into the BeautifulSoup constructor.

  If you want or need to use an HTML parser on this document, you can make this warning go away by filtering it. To do that, run this code before calling the BeautifulSoup constructor:

      from bs4 import XMLParsedAsHTMLWarning
      import warnings

      warnings.filterwarnings(&quot;ignore&quot;, category=XMLParsedAsHTMLWarning)

    soup = BeautifulSoup(page.content, &#x27;html.parser&#x27;)

tests/test_subreddit.py: 20 warnings
  /nix/build/nix-4467-1613679200/source/tuir/subreddit_page.py:52: DeprecationWarning: &#x27;maxsplit&#x27; is passed as positional argument
    format_list = re.split(r&#x27;(%.|[\n&#x27; + re.escape(self.FORMAT_SEP) + &#x27;])&#x27;,

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/test_objects.py::test_objects_load_screen_initial_delay[True] - AssertionError: assert not True
FAILED tests/test_objects.py::test_objects_load_screen_initial_delay[False] - AssertionError: assert not True
= 2 failed, 327 passed, 2 skipped, 3 deselected, 1 xfailed, 12055 warnings in 110.69s (0:01:50) =</pre>
