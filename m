From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python313Packages.authlib: 1.6.1 -> 1.6.3
Date: Fri, 12 Sep 2025 07:16:27 +0000
Message-ID: <442153.c3284065656@nixpkgs.nixlore.dev>
In-Reply-To: <442153@nixpkgs.nixlore.dev>
References: <442153@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442153#issuecomment-3284065656
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 442153`
Commit: `6457cecef4d3bd03c2c50e132aeeff10eaeff0c2`

---
### `x86_64-linux`

  :x: 19 packages failed to build:

- authentik
- mcp-nixos
- mcp-nixos.dist
- oterm
- oterm.dist
- python312Packages.celery-redbeat
- python312Packages.celery-redbeat.dist
- python312Packages.swh-export
- python312Packages.swh-export.dist
- python312Packages.swh-journal
- python312Packages.swh-journal.dist
- python312Packages.swh-scheduler
- python312Packages.swh-scheduler.dist
- python312Packages.swh-storage
- python312Packages.swh-storage.dist
- python313Packages.celery-redbeat
- python313Packages.celery-redbeat.dist
- python313Packages.fastmcp
- python313Packages.fastmcp.dist

  :white_check_mark: 205 packages built:

- dvc (python313Packages.dvc)
- dvc-with-remotes
- dvc-with-remotes.dist
- dvc.dist (python313Packages.dvc.dist)
- fittrackee
- fittrackee.dist
- froide (python313Packages.froide)
- froide-govplan
- froide-govplan.dist
- froide.dist (python313Packages.froide.dist)
- glitchtip
- home-assistant-component-tests.discovergy
- home-assistant-component-tests.home_connect
- home-assistant-component-tests.senz
- home-assistant-component-tests.vicare
- lasuite-docs
- lasuite-docs.dist
- lasuite-meet
- lasuite-meet.dist
- matrix-synapse
- matrix-synapse-plugins.matrix-synapse-ldap3
- matrix-synapse-plugins.matrix-synapse-ldap3.dist
- matrix-synapse-plugins.matrix-synapse-mjolnir-antispam
- matrix-synapse-plugins.matrix-synapse-mjolnir-antispam.dist
- matrix-synapse-plugins.matrix-synapse-s3-storage-provider
- matrix-synapse-plugins.matrix-synapse-s3-storage-provider.dist
- matrix-synapse-plugins.matrix-synapse-shared-secret-auth
- matrix-synapse-plugins.matrix-synapse-shared-secret-auth.dist
- matrix-synapse-plugins.synapse-http-antispam
- matrix-synapse-plugins.synapse-http-antispam.dist
- matrix-synapse-unwrapped
- matrix-synapse-unwrapped.dist
- mealie
- mealie.dist
- open-webui
- open-webui.dist
- paperless-ngx
- paperless-ngx.dist
- pgadmin4
- pgadmin4-desktopmode
- pgadmin4-desktopmode.dist
- pgadmin4.dist
- poetryPlugins.poetry-audit-plugin
- poetryPlugins.poetry-audit-plugin.dist
- powerdns-admin
- pretalx
- pretalx.dist
- pretalx.static
- pretix
- pretix.dist
- python312Packages.aiohomeconnect
- python312Packages.aiohomeconnect.dist
- python312Packages.aiosenz
- python312Packages.aiosenz.dist
- python312Packages.authlib
- python312Packages.authlib.dist
- python312Packages.bytewax
- python312Packages.bytewax.dist
- python312Packages.celery
- python312Packages.celery-batches
- python312Packages.celery-batches.dist
- python312Packages.celery-singleton
- python312Packages.celery-singleton.dist
- python312Packages.celery.dist
- python312Packages.confluent-kafka
- python312Packages.confluent-kafka.dist
- python312Packages.django-celery-beat
- python312Packages.django-celery-beat.dist
- python312Packages.django-celery-email
- python312Packages.django-celery-email.dist
- python312Packages.django-celery-results
- python312Packages.django-celery-results.dist
- python312Packages.django-filingcabinet
- python312Packages.django-filingcabinet.dist
- python312Packages.django-google-analytics-app
- python312Packages.django-google-analytics-app.dist
- python312Packages.django-health-check
- python312Packages.django-health-check.dist
- python312Packages.django-raster
- python312Packages.django-raster.dist
- python312Packages.djmail
- python312Packages.djmail.dist
- python312Packages.dvc
- python312Packages.dvc-hdfs
- python312Packages.dvc-hdfs.dist
- python312Packages.dvc-task
- python312Packages.dvc-task.dist
- python312Packages.dvc.dist
- python312Packages.dvclive
- python312Packages.dvclive.dist
- python312Packages.fastmcp
- python312Packages.fastmcp.dist
- python312Packages.flask-security
- python312Packages.flask-security.dist
- python312Packages.flower
- python312Packages.flower.dist
- python312Packages.froide
- python312Packages.froide.dist
- python312Packages.gradio
- python312Packages.gradio.dist
- python312Packages.kanidm
- python312Packages.kanidm.dist
- python312Packages.kombu
- python312Packages.kombu.dist
- python312Packages.mmcv
- python312Packages.mmcv.dist
- python312Packages.mmengine
- python312Packages.mmengine.dist
- python312Packages.nameko
- python312Packages.nameko.dist
- python312Packages.opentelemetry-instrumentation-celery
- python312Packages.opentelemetry-instrumentation-celery.dist
- python312Packages.pydiscovergy
- python312Packages.pydiscovergy.dist
- python312Packages.pytest-celery
- python312Packages.pytest-celery.dist
- python312Packages.pyvicare
- python312Packages.pyvicare.dist
- python312Packages.safety
- python312Packages.safety.dist
- python312Packages.smolagents
- python312Packages.smolagents.dist
- python312Packages.tenant-schemas-celery
- python312Packages.tenant-schemas-celery.dist
- python312Packages.txtai
- python312Packages.txtai.dist
- python312Packages.weaviate-client
- python312Packages.weaviate-client.dist
- python313Packages.aiohomeconnect
- python313Packages.aiohomeconnect.dist
- python313Packages.aiosenz
- python313Packages.aiosenz.dist
- python313Packages.authlib
- python313Packages.authlib.dist
- python313Packages.celery
- python313Packages.celery-batches
- python313Packages.celery-batches.dist
- python313Packages.celery-singleton
- python313Packages.celery-singleton.dist
- python313Packages.celery.dist
- python313Packages.confluent-kafka
- python313Packages.confluent-kafka.dist
- python313Packages.django-celery-beat
- python313Packages.django-celery-beat.dist
- python313Packages.django-celery-email
- python313Packages.django-celery-email.dist
- python313Packages.django-celery-results
- python313Packages.django-celery-results.dist
- python313Packages.django-filingcabinet
- python313Packages.django-filingcabinet.dist
- python313Packages.django-google-analytics-app
- python313Packages.django-google-analytics-app.dist
- python313Packages.django-health-check
- python313Packages.django-health-check.dist
- python313Packages.django-raster
- python313Packages.django-raster.dist
- python313Packages.djmail
- python313Packages.djmail.dist
- python313Packages.dvc-hdfs
- python313Packages.dvc-hdfs.dist
- python313Packages.dvc-task
- python313Packages.dvc-task.dist
- python313Packages.dvclive
- python313Packages.dvclive.dist
- python313Packages.flask-security
- python313Packages.flask-security.dist
- python313Packages.flower
- python313Packages.flower.dist
- python313Packages.gradio
- python313Packages.gradio.dist
- python313Packages.kanidm
- python313Packages.kanidm.dist
- python313Packages.kombu
- python313Packages.kombu.dist
- python313Packages.mmcv
- python313Packages.mmcv.dist
- python313Packages.mmengine
- python313Packages.mmengine.dist
- python313Packages.nameko
- python313Packages.nameko.dist
- python313Packages.opentelemetry-instrumentation-celery
- python313Packages.opentelemetry-instrumentation-celery.dist
- python313Packages.pydiscovergy
- python313Packages.pydiscovergy.dist
- python313Packages.pytest-celery
- python313Packages.pytest-celery.dist
- python313Packages.pyvicare
- python313Packages.pyvicare.dist
- safety-cli (python313Packages.safety)
- safety-cli.dist (python313Packages.safety.dist)
- python313Packages.smolagents
- python313Packages.smolagents.dist
- python313Packages.swh-journal
- python313Packages.swh-journal.dist
- python313Packages.tenant-schemas-celery
- python313Packages.tenant-schemas-celery.dist
- python313Packages.txtai
- python313Packages.txtai.dist
- python313Packages.weaviate-client
- python313Packages.weaviate-client.dist
- rembg
- rembg.dist
- weblate
- weblate.dist
- weblate.static

---

Error logs: `x86_64-linux`

python312Packages.celery-redbeat
<pre>Traceback (most recent call last):
  File &quot;/build/source/nix_run_setup&quot;, line 8, in &lt;module&gt;
    exec(compile(getattr(tokenize, &#x27;open&#x27;, open)(__file__).read().replace(&#x27;\\r\\n&#x27;, &#x27;\\n&#x27;), __file__, &#x27;exec&#x27;))
  File &quot;setup.py&quot;, line 6, in &lt;module&gt;
    setuptools.setup(setup_requires=[&#x27;pbr&#x27;], pbr=True)
  File &quot;/nix/store/59pcizvg9ihq2kblyvpq1b4qxk0v7c48-python3.12-setuptools-80.9.0/lib/python3.12/site-packages/setuptools/__init__.py&quot;, line 114, in setup
    _install_setup_requires(attrs)
  File &quot;/nix/store/59pcizvg9ihq2kblyvpq1b4qxk0v7c48-python3.12-setuptools-80.9.0/lib/python3.12/site-packages/setuptools/__init__.py&quot;, line 87, in _install_setup_requires
    _fetch_build_eggs(dist)
  File &quot;/nix/store/59pcizvg9ihq2kblyvpq1b4qxk0v7c48-python3.12-setuptools-80.9.0/lib/python3.12/site-packages/setuptools/__init__.py&quot;, line 92, in _fetch_build_eggs
    dist.fetch_build_eggs(dist.setup_requires)
  File &quot;/nix/store/59pcizvg9ihq2kblyvpq1b4qxk0v7c48-python3.12-setuptools-80.9.0/lib/python3.12/site-packages/setuptools/dist.py&quot;, line 766, in fetch_build_eggs
    return _fetch_build_eggs(self, requires)
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;/nix/store/59pcizvg9ihq2kblyvpq1b4qxk0v7c48-python3.12-setuptools-80.9.0/lib/python3.12/site-packages/setuptools/installer.py&quot;, line 54, in _fetch_build_eggs
    resolved_dists = [_fetch_build_egg_no_warn(dist, req) for req in needed_reqs]
                      ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;/nix/store/59pcizvg9ihq2kblyvpq1b4qxk0v7c48-python3.12-setuptools-80.9.0/lib/python3.12/site-packages/setuptools/installer.py&quot;, line 123, in _fetch_build_egg_no_warn
    raise DistutilsError(str(e)) from e
distutils.errors.DistutilsError: Command &#x27;[&#x27;/nix/store/zsbkvanzzx4dd5va9ivsx83rs12d4dsv-python3-3.12.11/bin/python3.12&#x27;, &#x27;-m&#x27;, &#x27;pip&#x27;, &#x27;--disable-pip-version-check&#x27;, &#x27;wheel&#x27;, &#x27;--no-deps&#x27;, &#x27;-w&#x27;, &#x27;/build/tmpyxmpdgke&#x27;, &#x27;--quiet&#x27;, &#x27;pbr&#x27;]&#x27; returned non-zero exit status 1.</pre>

python312Packages.swh-journal
<pre>        # Retrieve messages
        consumed_messages = consume_messages(consumer, kafka_prefix, expected_messages)

        releases = dict(consumed_messages[&quot;release&quot;])
&gt;       assert releases[removed_release_key] is None
E       AssertionError: assert {&#x27;author&#x27;: {&#x27;email&#x27;: b&#x27;&#x27;, &#x27;fullname&#x27;: b&#x27;foo&#x27;, &#x27;name&#x27;: b&#x27;foo&#x27;}, &#x27;date&#x27;: {&#x27;offset_bytes&#x27;: b&#x27;+0200&#x27;, &#x27;timestamp&#x27;: {&#x27;micro...&#x27;: 1234567890}}, &#x27;id&#x27;: b&#x27;\x80Y\xdcN\x17\xfc\xd0\xe5\x1c\xa3\xbc\xd6\xb8\x0fEw\xd2\x81\xfd\x08&#x27;, &#x27;message&#x27;: b&#x27;foo&#x27;, ...} is None

swh/journal/tests/test_kafka_writer.py:266: AssertionError
---------------------------- Captured stderr setup -----------------------------
%5|1757656510.954|MOCK|rdkafka#producer-104| [thrd:app]: Mock cluster enabled: original bootstrap.servers and security.protocol ignored and replaced with 127.0.0.1:43547
=============================== warnings summary ===============================
../../nix/store/1a5mxdmzxc50m7pml6dz3cgijy8qndv7-python3.12-pytest-8.4.1/lib/python3.12/site-packages/_pytest/config/__init__.py:1474
  /nix/store/1a5mxdmzxc50m7pml6dz3cgijy8qndv7-python3.12-pytest-8.4.1/lib/python3.12/site-packages/_pytest/config/__init__.py:1474: PytestConfigWarning: Unknown config option: asyncio_mode

    self._warn_or_fail_if_strict(f&quot;Unknown config option: {key}\n&quot;)

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED swh/journal/tests/test_kafka_writer.py::test_kafka_writer_delete - AssertionError: assert {&#x27;author&#x27;: {&#x27;email&#x27;: b&#x27;&#x27;, &#x27;fullname&#x27;: b&#x27;foo&#x27;, &#x27;name&#x27;: b&#x27;foo&#x27;}, &#x27;date&#x27;: {&#x27;offset_bytes&#x27;: b&#x27;+0200&#x27;, &#x27;timestamp&#x27;: {&#x27;micro...&#x27;: 1234567890}}, &#x27;id&#x27;: b&#x27;\x80Y\xdcN\x17\xfc\xd0\xe5\x1c\xa3\xbc\xd6\xb8\x0fEw\xd2\x81\xfd\x08&#x27;, &#x27;message&#x27;: b&#x27;foo&#x27;, ...} is None
============= 1 failed, 60 passed, 1 warning in 241.34s (0:04:01) ==============</pre>

python313Packages.celery-redbeat
<pre>  File &quot;setup.py&quot;, line 6, in &lt;module&gt;
    setuptools.setup(setup_requires=[&#x27;pbr&#x27;], pbr=True)
    ~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;/nix/store/ybb7fxf4gx0y3yqynh39sr6qhkzp832i-python3.13-setuptools-80.9.0/lib/python3.13/site-packages/setuptools/__init__.py&quot;, line 114, in setup
    _install_setup_requires(attrs)
    ~~~~~~~~~~~~~~~~~~~~~~~^^^^^^^
  File &quot;/nix/store/ybb7fxf4gx0y3yqynh39sr6qhkzp832i-python3.13-setuptools-80.9.0/lib/python3.13/site-packages/setuptools/__init__.py&quot;, line 87, in _install_setup_requires
    _fetch_build_eggs(dist)
    ~~~~~~~~~~~~~~~~~^^^^^^
  File &quot;/nix/store/ybb7fxf4gx0y3yqynh39sr6qhkzp832i-python3.13-setuptools-80.9.0/lib/python3.13/site-packages/setuptools/__init__.py&quot;, line 92, in _fetch_build_eggs
    dist.fetch_build_eggs(dist.setup_requires)
    ~~~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^
  File &quot;/nix/store/ybb7fxf4gx0y3yqynh39sr6qhkzp832i-python3.13-setuptools-80.9.0/lib/python3.13/site-packages/setuptools/dist.py&quot;, line 766, in fetch_build_eggs
    return _fetch_build_eggs(self, requires)
  File &quot;/nix/store/ybb7fxf4gx0y3yqynh39sr6qhkzp832i-python3.13-setuptools-80.9.0/lib/python3.13/site-packages/setuptools/installer.py&quot;, line 54, in _fetch_build_eggs
    resolved_dists = [_fetch_build_egg_no_warn(dist, req) for req in needed_reqs]
                      ~~~~~~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^
  File &quot;/nix/store/ybb7fxf4gx0y3yqynh39sr6qhkzp832i-python3.13-setuptools-80.9.0/lib/python3.13/site-packages/setuptools/installer.py&quot;, line 123, in _fetch_build_egg_no_warn
    raise DistutilsError(str(e)) from e
distutils.errors.DistutilsError: Command &#x27;[&#x27;/nix/store/829wb290i87wngxlh404klwxql5v18p4-python3-3.13.7/bin/python3.13&#x27;, &#x27;-m&#x27;, &#x27;pip&#x27;, &#x27;--disable-pip-version-check&#x27;, &#x27;wheel&#x27;, &#x27;--no-deps&#x27;, &#x27;-w&#x27;, &#x27;/build/tmp6p9ojaco&#x27;, &#x27;--quiet&#x27;, &#x27;pbr&#x27;]&#x27; returned non-zero exit status 1.</pre>

python313Packages.fastmcp
<pre>  /build/source/tests/client/transports/test_uv_transport.py:52: PytestUnknownMarkWarning: Unknown pytest.mark.timeout - is this a typo?  You can register custom marks to avoid this warning - for details, see https://docs.pytest.org/en/stable/how-to/mark.html
    @pytest.mark.timeout(10)

tests/experimental/openapi_parser/server/openapi/test_openapi_performance.py:26
  /build/source/tests/experimental/openapi_parser/server/openapi/test_openapi_performance.py:26: PytestUnknownMarkWarning: Unknown pytest.mark.timeout - is this a typo?  You can register custom marks to avoid this warning - for details, see https://docs.pytest.org/en/stable/how-to/mark.html
    @pytest.mark.timeout(10)

tests/server/auth/test_jwt_provider.py::TestFastMCPBearerAuth::test_unauthorized_access
tests/server/auth/test_jwt_provider.py::TestFastMCPBearerAuth::test_token_with_insufficient_scopes
tests/server/auth/test_jwt_provider.py::TestFastMCPBearerAuth::test_token_with_sufficient_scopes
tests/server/auth/test_workos.py::TestAuthKitProvider::test_unauthorized_access
tests/server/http/test_http_dependencies.py::test_http_headers_resource_shttp
tests/server/http/test_http_dependencies.py::test_http_headers_resource_shttp
  /nix/store/829wb290i87wngxlh404klwxql5v18p4-python3-3.13.7/lib/python3.13/multiprocessing/popen_fork.py:67: DeprecationWarning: This process (pid=551) is multi-threaded, use of fork() may lead to deadlocks in the child.
    self.pid = os.fork()

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/experimental/openapi_parser/server/openapi/test_comprehensive.py::TestOpenAPIComprehensive::test_server_performance_no_latency - assert 0.23857402801513672 &lt; 0.1
= 1 failed, 2370 passed, 27 deselected, 8 xfailed, 1 xpassed, 11 warnings in 187.72s (0:03:07) =</pre>
