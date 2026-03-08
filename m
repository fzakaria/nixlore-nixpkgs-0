From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.authlib: 1.6.6 -> 1.6.7
Date: Sun, 08 Mar 2026 13:51:36 +0000
Message-ID: <497852.c4019091167@nixpkgs.nixlore.dev>
In-Reply-To: <497852@nixpkgs.nixlore.dev>
References: <497852@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497852#issuecomment-4019091167
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 497852`
Commit: `bc29fb500cafd663c359461516f7facfc12be045`

---
### `x86_64-linux`

  :x: 21 packages failed to build:

- canaille
- canaille.dist
- fittrackee
- fittrackee.dist
- pretix
- pretix.dist
- python313Packages.txtai
- python313Packages.txtai.dist
- python314Packages.confluent-kafka
- python314Packages.confluent-kafka.dist
- python314Packages.kombu
- python314Packages.kombu.dist
- python314Packages.nameko
- python314Packages.nameko.dist
- python314Packages.pytest-celery
- python314Packages.pytest-celery.dist
- python314Packages.txtai
- python314Packages.txtai.dist
- weblate
- weblate.dist
- weblate.static

  :white_check_mark: 161 packages built:

- dvc (python313Packages.dvc)
- dvc-with-remotes
- dvc-with-remotes.dist
- dvc.dist (python313Packages.dvc.dist)
- froide
- froide-govplan
- froide-govplan.dist
- froide.dist
- glitchtip
- ha-mcp
- ha-mcp.dist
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
- mediagoblin
- mediagoblin.dist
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
- python313Packages.aiohomeconnect
- python313Packages.aiohomeconnect.dist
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
- python313Packages.pysenz
- python313Packages.pysenz.dist
- python313Packages.pytest-celery
- python313Packages.pytest-celery.dist
- python313Packages.pyvicare
- python313Packages.pyvicare.dist
- safety-cli (python313Packages.safety)
- safety-cli.dist (python313Packages.safety.dist)
- python313Packages.smolagents
- python313Packages.smolagents.dist
- python313Packages.swh-export
- python313Packages.swh-export.dist
- python313Packages.swh-journal
- python313Packages.swh-journal.dist
- python313Packages.swh-scheduler
- python313Packages.swh-scheduler.dist
- python313Packages.swh-storage
- python313Packages.swh-storage.dist
- python313Packages.tenant-schemas-celery
- python313Packages.tenant-schemas-celery.dist
- python313Packages.weaviate-client
- python313Packages.weaviate-client.dist
- python314Packages.aiohomeconnect
- python314Packages.aiohomeconnect.dist
- python314Packages.authlib
- python314Packages.authlib.dist
- python314Packages.flask-security
- python314Packages.flask-security.dist
- python314Packages.gradio
- python314Packages.gradio.dist
- python314Packages.kanidm
- python314Packages.kanidm.dist
- python314Packages.pydiscovergy
- python314Packages.pydiscovergy.dist
- python314Packages.pysenz
- python314Packages.pysenz.dist
- python314Packages.pyvicare
- python314Packages.pyvicare.dist
- python314Packages.safety
- python314Packages.safety.dist
- python314Packages.smolagents
- python314Packages.smolagents.dist
- python314Packages.weaviate-client
- python314Packages.weaviate-client.dist
- rembg
- rembg.dist
- swh
- tests.home-assistant-component-tests.discovergy
- tests.home-assistant-component-tests.home_connect
- tests.home-assistant-component-tests.senz
- tests.home-assistant-component-tests.vicare

---

Error logs: `x86_64-linux`

python314Packages.confluent-kafka
<pre>
tests/test_Producer.py::test_produce_batch_api_compatibility
  /build/source/tests/test_Producer.py:945: DeprecationWarning: AvroProducer has been deprecated. Use AvroSerializer instead.
    avro_producer = AvroProducer(

tests/test_log.py::test_logging_avro_consumer
  /build/source/tests/common/schema_registry/__init__.py:35: DeprecationWarning: AvroConsumer has been deprecated. Use AvroDeserializer instead.
    super(TestAvroConsumer, self).__init__(conf, **kwargs)

tests/test_log.py::test_logging_avro_producer
  /build/source/tests/test_log.py:93: DeprecationWarning: AvroProducer has been deprecated. Use AvroSerializer instead.
    p = confluent_kafka.avro.AvroProducer({&#x27;schema.registry.url&#x27;: &#x27;http://example.com&#x27;, &#x27;debug&#x27;: &#x27;all&#x27;}, logger=logger)

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/test_Consumer.py::test_callback_exception_no_system_error - RuntimeError: Test exception from stats_cb
============ 1 failed, 373 passed, 22 warnings in 192.87s (0:03:12) ============
Future exception was never retrieved
future: &lt;Future finished exception=RuntimeError(&#x27;Batch execution failed&#x27;)&gt;
RuntimeError: Batch execution failed</pre>

weblate
<pre>File “/build/source/weblate/locale/km/LC_MESSAGES/djangojs.po” is already compiled and up to date.
File “/build/source/weblate/locale/vi/LC_MESSAGES/djangojs.po” is already compiled and up to date.
File “/build/source/weblate/locale/vi/LC_MESSAGES/django.po” is already compiled and up to date.
File “/build/source/weblate/locale/fi/LC_MESSAGES/djangojs.po” is already compiled and up to date.
File “/build/source/weblate/locale/fi/LC_MESSAGES/django.po” is already compiled and up to date.

471 static files copied to &#x27;/nix/store/514z6ipy6s71i2nnlpi638191zgkd8yp-weblate-5.15.2-static&#x27;.
Compressing... done
Compressed 14 block(s) from 816 template(s) for 6 context(s).
/build/source/dist /build/source
Unpacking to: unpacked/weblate-5.15.2...OK
Repacking wheel as ./weblate-5.15.2-py3-none-any.whl...OK
/build/source
Finished executing pypaBuildPhase
buildPhase completed in 1 minutes 6 seconds
Running phase: pythonRuntimeDepsCheckHook
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for weblate-5.15.2-py3-none-any.whl
  - dateparser&lt;1.3.0,&gt;=1.2.0 not satisfied by version 1.3.0
  - regex&lt;2026,&gt;=2024.11.6 not satisfied by version 2026.1.15</pre>
