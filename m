From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.authlib: 1.6.9 -> 1.6.11
Date: Mon, 27 Apr 2026 12:45:46 +0000
Message-ID: <513989.c4327065506@nixpkgs.nixlore.dev>
In-Reply-To: <513989@nixpkgs.nixlore.dev>
References: <513989@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513989#issuecomment-4327065506
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 513989`
Commit: `0093c2a3322e747e7779a7aa86305b54dff1b45d`

---
### `x86_64-linux`

  :fast_forward: 3 packages marked as broken and skipped:

- pretalx
- pretalx.dist
- pretalx.static

  :x: 13 packages failed to build:

- python312Packages.kanidm
- python312Packages.kanidm.dist
- python313Packages.kanidm
- python313Packages.kanidm.dist
- python313Packages.swh-export
- python313Packages.swh-export.dist
- python313Packages.swh-journal
- python313Packages.swh-journal.dist
- python313Packages.swh-scheduler
- python313Packages.swh-scheduler.dist
- python313Packages.swh-storage
- python313Packages.swh-storage.dist
- swh

  :white_check_mark: 218 packages built:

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

python312Packages.kanidm
<pre>
&gt;       if ssh_type and raw.startswith(ssh_type):
                        ^^^^^^^^^^^^^^
E       AttributeError: &#x27;NoneType&#x27; object has no attribute &#x27;startswith&#x27;

/nix/store/b762jdm2qa3a71snxfp78flhmfdy8zph-python3.12-authlib-1.6.11/lib/python3.12/site-packages/authlib/jose/rfc7517/_cryptography_key.py:13: AttributeError
----------------------------- Captured stdout call -----------------------------
{
  &quot;instances&quot;: {
    &quot;&quot;: {
      &quot;keys&quot;: {},
      &quot;tokens&quot;: {
        &quot;idm_admin&quot;: &quot;eyJhbGciOiJFUzI1NiIsImp3ayI6eyJrdHkiOiJFQyIsImNydiI6IlAtMjU2IiwieCI6Im1KQTgtTURfeFRxQXBmSU9nbFptNXJ6RWhoQ3hDdjRxZFNpeGxjV1Q3ZmsiLCJ5IjoiNy0yVkNuY0h3NEF1WVJpYVpYT2FoVXRGMUE2SDd3eUxrUW1FekduS0pKcyIsImFsZyI6IkVTMjU2IiwidXNlIjoic2lnIn0sInR5cCI6IkpXVCJ9.eyJzZXNzaW9uX2lkIjoiMTBmZDJjYzMtM2UxZS00MjM1LTk4NjEtNWQyNjQ3NTAyMmVkIiwiYXV0aF90eXBlIjoiZ2VuZXJhdGVkcGFzc3dvcmQiLCJleHBpcnkiOlsyMDIyLDI2NSwzMzkyMywyOTQyNTQwMDBdLCJ1dWlkIjoiMDAwMDAwMDAtMDAwMC0wMDAwLTAwMDAtMDAwMDAwMDAwMDE4IiwibmFtZSI6ImlkbV9hZG1pbiIsImRpc3BsYXluYW1lIjoiSURNIEFkbWluaXN0cmF0b3IiLCJzcG4iOiJpZG1fYWRtaW5AbG9jYWxob3N0IiwibWFpbF9wcmltYXJ5IjpudWxsLCJsaW1fdWlkeCI6ZmFsc2UsImxpbV9ybWF4IjoxMjgsImxpbV9wbWF4IjoyNTYsImxpbV9mbWF4IjozMn0.rq1y7YNS9iCBWMmAu-FSa4-o4jrSSnMO_18zafgvLRtZFlB7j-Q68CzxceNN9C_1EWnc9uf4fOyeaSNUwGyaIQ&quot;
      }
    }
  }
}
=========================== short test summary info ============================
FAILED tests/test_jwt.py::test_tokenstuff - AttributeError: &#x27;NoneType&#x27; object has no attribute &#x27;startswith&#x27;
================= 1 failed, 23 passed, 22 deselected in 0.69s ==================</pre>

python313Packages.kanidm
<pre>
&gt;       if ssh_type and raw.startswith(ssh_type):
                        ^^^^^^^^^^^^^^
E       AttributeError: &#x27;NoneType&#x27; object has no attribute &#x27;startswith&#x27;

/nix/store/15dr6kh8jis57j31w81xjwldcg5jyzh1-python3.13-authlib-1.6.11/lib/python3.13/site-packages/authlib/jose/rfc7517/_cryptography_key.py:13: AttributeError
----------------------------- Captured stdout call -----------------------------
{
  &quot;instances&quot;: {
    &quot;&quot;: {
      &quot;keys&quot;: {},
      &quot;tokens&quot;: {
        &quot;idm_admin&quot;: &quot;eyJhbGciOiJFUzI1NiIsImp3ayI6eyJrdHkiOiJFQyIsImNydiI6IlAtMjU2IiwieCI6Im1KQTgtTURfeFRxQXBmSU9nbFptNXJ6RWhoQ3hDdjRxZFNpeGxjV1Q3ZmsiLCJ5IjoiNy0yVkNuY0h3NEF1WVJpYVpYT2FoVXRGMUE2SDd3eUxrUW1FekduS0pKcyIsImFsZyI6IkVTMjU2IiwidXNlIjoic2lnIn0sInR5cCI6IkpXVCJ9.eyJzZXNzaW9uX2lkIjoiMTBmZDJjYzMtM2UxZS00MjM1LTk4NjEtNWQyNjQ3NTAyMmVkIiwiYXV0aF90eXBlIjoiZ2VuZXJhdGVkcGFzc3dvcmQiLCJleHBpcnkiOlsyMDIyLDI2NSwzMzkyMywyOTQyNTQwMDBdLCJ1dWlkIjoiMDAwMDAwMDAtMDAwMC0wMDAwLTAwMDAtMDAwMDAwMDAwMDE4IiwibmFtZSI6ImlkbV9hZG1pbiIsImRpc3BsYXluYW1lIjoiSURNIEFkbWluaXN0cmF0b3IiLCJzcG4iOiJpZG1fYWRtaW5AbG9jYWxob3N0IiwibWFpbF9wcmltYXJ5IjpudWxsLCJsaW1fdWlkeCI6ZmFsc2UsImxpbV9ybWF4IjoxMjgsImxpbV9wbWF4IjoyNTYsImxpbV9mbWF4IjozMn0.rq1y7YNS9iCBWMmAu-FSa4-o4jrSSnMO_18zafgvLRtZFlB7j-Q68CzxceNN9C_1EWnc9uf4fOyeaSNUwGyaIQ&quot;
      }
    }
  }
}
=========================== short test summary info ============================
FAILED tests/test_jwt.py::test_tokenstuff - AttributeError: &#x27;NoneType&#x27; object has no attribute &#x27;startswith&#x27;
================= 1 failed, 23 passed, 22 deselected in 1.17s ==================</pre>

python313Packages.swh-journal
<pre>        # Retrieve messages
        consumed_messages = consume_messages(consumer, kafka_prefix, expected_messages)

        releases = dict(consumed_messages[&quot;release&quot;])
&gt;       assert releases[removed_release_key] is None
E       AssertionError: assert {&#x27;author&#x27;: {&#x27;email&#x27;: b&#x27;&#x27;, &#x27;fullname&#x27;: b&#x27;foo&#x27;, &#x27;name&#x27;: b&#x27;foo&#x27;}, &#x27;date&#x27;: {&#x27;offset_bytes&#x27;: b&#x27;+0200&#x27;, &#x27;timestamp&#x27;: {&#x27;micro...&#x27;: 1234567890}}, &#x27;id&#x27;: b&#x27;\x80Y\xdcN\x17\xfc\xd0\xe5\x1c\xa3\xbc\xd6\xb8\x0fEw\xd2\x81\xfd\x08&#x27;, &#x27;message&#x27;: b&#x27;foo&#x27;, ...} is None

swh/journal/tests/test_kafka_writer.py:266: AssertionError
---------------------------- Captured stderr setup -----------------------------
%5|1777292111.440|MOCK|rdkafka#producer-104| [thrd:app]: Mock cluster enabled: original bootstrap.servers and security.protocol ignored and replaced with 127.0.0.1:43065
=============================== warnings summary ===============================
../../nix/store/vj31avmwwzhray5i9ws6c7bblz6ga67g-python3.13-pytest-8.4.2/lib/python3.13/site-packages/_pytest/config/__init__.py:1474
  /nix/store/vj31avmwwzhray5i9ws6c7bblz6ga67g-python3.13-pytest-8.4.2/lib/python3.13/site-packages/_pytest/config/__init__.py:1474: PytestConfigWarning: Unknown config option: asyncio_mode

    self._warn_or_fail_if_strict(f&quot;Unknown config option: {key}\n&quot;)

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED swh/journal/tests/test_kafka_writer.py::test_kafka_writer_delete - AssertionError: assert {&#x27;author&#x27;: {&#x27;email&#x27;: b&#x27;&#x27;, &#x27;fullname&#x27;: b&#x27;foo&#x27;, &#x27;name&#x27;: b&#x27;foo&#x27;}, &#x27;date&#x27;: {&#x27;offset_bytes&#x27;: b&#x27;+0200&#x27;, &#x27;timestamp&#x27;: {&#x27;micro...&#x27;: 1234567890}}, &#x27;id&#x27;: b&#x27;\x80Y\xdcN\x17\xfc\xd0\xe5\x1c\xa3\xbc\xd6\xb8\x0fEw\xd2\x81\xfd\x08&#x27;, &#x27;message&#x27;: b&#x27;foo&#x27;, ...} is None
============= 1 failed, 60 passed, 1 warning in 233.36s (0:03:53) ==============</pre>
