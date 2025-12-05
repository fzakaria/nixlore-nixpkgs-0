From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.authlib: 1.6.3 -> 1.6.5
Date: Fri, 05 Dec 2025 04:05:14 +0000
Message-ID: <467988.c3615213563@nixpkgs.nixlore.dev>
In-Reply-To: <467988@nixpkgs.nixlore.dev>
References: <467988@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467988#issuecomment-3615213563
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 467988`
Commit: `d42b4d8deef4ef5017f765142cca6383484778d3`

---
### `x86_64-linux`

  :x: 13 packages failed to build:

- fittrackee
- fittrackee.dist
- pretix
- pretix.dist
- python313Packages.swh-export
- python313Packages.swh-export.dist
- python313Packages.swh-journal
- python313Packages.swh-journal.dist
- python313Packages.swh-scheduler
- python313Packages.swh-scheduler.dist
- python313Packages.swh-storage
- python313Packages.swh-storage.dist
- swh

  :white_check_mark: 221 packages built:

- dvc (python313Packages.dvc)
- dvc-with-remotes
- dvc-with-remotes.dist
- dvc.dist (python313Packages.dvc.dist)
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
- mcp-nixos
- mcp-nixos.dist
- mealie
- mealie.dist
- open-webui
- open-webui.dist
- oterm
- oterm.dist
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
- python312Packages.celery-redbeat
- python312Packages.celery-redbeat.dist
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
- python312Packages.django-lasuite
- python312Packages.django-lasuite.dist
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
- python312Packages.swh-export
- python312Packages.swh-export.dist
- python312Packages.swh-journal
- python312Packages.swh-journal.dist
- python312Packages.swh-scheduler
- python312Packages.swh-scheduler.dist
- python312Packages.swh-storage
- python312Packages.swh-storage.dist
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
- python313Packages.celery-redbeat
- python313Packages.celery-redbeat.dist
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
- python313Packages.django-lasuite
- python313Packages.django-lasuite.dist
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
- python313Packages.fastmcp
- python313Packages.fastmcp.dist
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

fittrackee
<pre>no configure script, doing nothing
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
Executing pypaBuildPhase
Creating a wheel...
pypa build flags: --no-isolation --outdir dist/ --wheel
* Getting build dependencies for wheel...
* Building wheel...
Successfully built fittrackee-0.11.2-py3-none-any.whl
Finished creating a wheel...
/build/source/dist /build/source
Unpacking to: unpacked/fittrackee-0.11.2...OK
Repacking wheel as ./fittrackee-0.11.2-py3-none-any.whl...OK
/build/source
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRuntimeDepsCheckHook&quot; }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for fittrackee-0.11.2-py3-none-any.whl
  - xmltodict&lt;0.15.0,&gt;=0.14.2 not satisfied by version 1.0.2</pre>

pretix
<pre>adding &#x27;pretix-2025.10.0.dist-info/licenses/LICENSE&#x27;
adding &#x27;pretix-2025.10.0.dist-info/METADATA&#x27;
adding &#x27;pretix-2025.10.0.dist-info/WHEEL&#x27;
adding &#x27;pretix-2025.10.0.dist-info/entry_points.txt&#x27;
adding &#x27;pretix-2025.10.0.dist-info/top_level.txt&#x27;
adding &#x27;pretix-2025.10.0.dist-info/RECORD&#x27;
removing build/bdist.linux-x86_64/wheel
Successfully built pretix-2025.10.0-py3-none-any.whl
Finished creating a wheel...
/build/source/dist /build/source
Unpacking to: unpacked/pretix-2025.10.0...OK
Repacking wheel as ./pretix-2025.10.0-py3-none-any.whl...OK
/build/source
Finished executing pypaBuildPhase
buildPhase completed in 1 minutes 43 seconds
Running phase: pythonRuntimeDepsCheckHook
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRuntimeDepsCheckHook&quot; }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for pretix-2025.10.0-py3-none-any.whl
  - bleach==6.2.* not satisfied by version 6.3.0</pre>

python313Packages.swh-journal
<pre>        # Retrieve messages
        consumed_messages = consume_messages(consumer, kafka_prefix, expected_messages)

        releases = dict(consumed_messages[&quot;release&quot;])
&gt;       assert releases[removed_release_key] is None
E       AssertionError: assert {&#x27;author&#x27;: {&#x27;email&#x27;: b&#x27;&#x27;, &#x27;fullname&#x27;: b&#x27;foo&#x27;, &#x27;name&#x27;: b&#x27;foo&#x27;}, &#x27;date&#x27;: {&#x27;offset_bytes&#x27;: b&#x27;+0200&#x27;, &#x27;timestamp&#x27;: {&#x27;micro...&#x27;: 1234567890}}, &#x27;id&#x27;: b&#x27;\x80Y\xdcN\x17\xfc\xd0\xe5\x1c\xa3\xbc\xd6\xb8\x0fEw\xd2\x81\xfd\x08&#x27;, &#x27;message&#x27;: b&#x27;foo&#x27;, ...} is None

swh/journal/tests/test_kafka_writer.py:266: AssertionError
---------------------------- Captured stderr setup -----------------------------
%5|1764906009.745|MOCK|rdkafka#producer-104| [thrd:app]: Mock cluster enabled: original bootstrap.servers and security.protocol ignored and replaced with 127.0.0.1:42609
=============================== warnings summary ===============================
../../nix/store/1amh23481gd0d8604d5mlxj3fiba3sg3-python3.13-pytest-8.4.2/lib/python3.13/site-packages/_pytest/config/__init__.py:1474
  /nix/store/1amh23481gd0d8604d5mlxj3fiba3sg3-python3.13-pytest-8.4.2/lib/python3.13/site-packages/_pytest/config/__init__.py:1474: PytestConfigWarning: Unknown config option: asyncio_mode

    self._warn_or_fail_if_strict(f&quot;Unknown config option: {key}\n&quot;)

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED swh/journal/tests/test_kafka_writer.py::test_kafka_writer_delete - AssertionError: assert {&#x27;author&#x27;: {&#x27;email&#x27;: b&#x27;&#x27;, &#x27;fullname&#x27;: b&#x27;foo&#x27;, &#x27;name&#x27;: b&#x27;foo&#x27;}, &#x27;date&#x27;: {&#x27;offset_bytes&#x27;: b&#x27;+0200&#x27;, &#x27;timestamp&#x27;: {&#x27;micro...&#x27;: 1234567890}}, &#x27;id&#x27;: b&#x27;\x80Y\xdcN\x17\xfc\xd0\xe5\x1c\xa3\xbc\xd6\xb8\x0fEw\xd2\x81\xfd\x08&#x27;, &#x27;message&#x27;: b&#x27;foo&#x27;, ...} is None
============= 1 failed, 60 passed, 1 warning in 234.88s (0:03:54) ==============</pre>
