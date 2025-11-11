From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] valkey: 8.1.4 -> 9.0.1
Date: Tue, 11 Nov 2025 07:48:59 +0000
Message-ID: <457386.c3515397585@nixpkgs.nixlore.dev>
In-Reply-To: <457386@nixpkgs.nixlore.dev>
References: <457386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457386#issuecomment-3515397585
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 457386`
Commit: `71f9ef889fde272254626c111cbcd44a8e1d7533`

---
### `x86_64-linux`

  :fast_forward: 3 packages marked as broken and skipped:

- apache-airflow
- apache-airflow.dist
- netbox_4_2

  :x: 137 packages failed to build:

- faraday-agent-dispatcher
- faraday-agent-dispatcher.dist
- fittrackee
- fittrackee.dist
- irrd
- irrd.dist
- python312Packages.aioambient
- python312Packages.aioambient.dist
- python312Packages.aioaudiobookshelf
- python312Packages.aioaudiobookshelf.dist
- python312Packages.beetcamp
- python312Packages.beetcamp.dist
- python312Packages.beets
- python312Packages.beets-audible
- python312Packages.beets-audible.dist
- python312Packages.beets.dist
- python312Packages.beets.doc
- python312Packages.beets.man
- python312Packages.bumps
- python312Packages.bumps.dist
- python312Packages.django-tasks
- python312Packages.django-tasks.dist
- python312Packages.dm-sonnet
- python312Packages.dm-sonnet.dist
- python312Packages.dockerflow
- python312Packages.dockerflow.dist
- python312Packages.fakeredis
- python312Packages.fakeredis.dist
- python312Packages.fastapi-mail
- python312Packages.fastapi-mail.dist
- python312Packages.flask-limiter
- python312Packages.flask-limiter.dist
- python312Packages.flask-socketio
- python312Packages.flask-socketio.dist
- python312Packages.gitingest
- python312Packages.gitingest.dist
- python312Packages.langgraph
- python312Packages.langgraph-cli
- python312Packages.langgraph-cli.dist
- python312Packages.langgraph-runtime-inmem
- python312Packages.langgraph-runtime-inmem.dist
- python312Packages.langgraph.dist
- python312Packages.libretranslate
- python312Packages.libretranslate.dist
- python312Packages.librosa
- python312Packages.librosa.dist
- python312Packages.limits
- python312Packages.limits.dist
- python312Packages.locust
- python312Packages.locust-cloud
- python312Packages.locust-cloud.dist
- python312Packages.locust.dist
- python312Packages.logutils
- python312Packages.logutils.dist
- python312Packages.mlcroissant
- python312Packages.mlcroissant.dist
- python312Packages.nicegui
- python312Packages.nicegui-highcharts
- python312Packages.nicegui-highcharts.dist
- python312Packages.nicegui.dist
- python312Packages.opentelemetry-instrumentation-redis
- python312Packages.opentelemetry-instrumentation-redis.dist
- python312Packages.optuna
- python312Packages.optuna-dashboard
- python312Packages.optuna-dashboard.dist
- python312Packages.optuna.dist
- python312Packages.piano-transcription-inference
- python312Packages.piano-transcription-inference.dist
- python312Packages.pyannote-audio
- python312Packages.pyannote-audio.dist
- python312Packages.pyannote-pipeline
- python312Packages.pyannote-pipeline.dist
- python312Packages.python-socketio
- python312Packages.python-socketio.dist
- python312Packages.reflex
- python312Packages.reflex-chakra
- python312Packages.reflex-chakra.dist
- python312Packages.reflex.dist
- python312Packages.resampy
- python312Packages.resampy.dist
- python312Packages.sasmodels
- python312Packages.sasmodels.dist
- python312Packages.slowapi
- python312Packages.slowapi.dist
- python312Packages.swh-auth
- python312Packages.swh-auth.dist
- python312Packages.swh-scanner
- python312Packages.swh-scanner.dist
- python312Packages.swh-web-client
- python312Packages.swh-web-client.dist
- python312Packages.tago
- python312Packages.tago.dist
- python312Packages.tagoio-sdk
- python312Packages.tagoio-sdk.dist
- python312Packages.tensorflow-datasets
- python312Packages.tensorflow-datasets.dist
- python312Packages.tinygrad
- python312Packages.tinygrad.dist
- python312Packages.torch-audiomentations
- python312Packages.torch-audiomentations.dist
- python312Packages.torchcrepe
- python312Packages.torchcrepe.dist
- python312Packages.torchlibrosa
- python312Packages.torchlibrosa.dist
- python312Packages.uptime-kuma-api
- python312Packages.uptime-kuma-api.dist
- python312Packages.valkey
- python312Packages.valkey.dist
- python312Packages.wagtail
- python312Packages.wagtail-factories
- python312Packages.wagtail-factories.dist
- python312Packages.wagtail-localize
- python312Packages.wagtail-localize.dist
- python312Packages.wagtail-modeladmin
- python312Packages.wagtail-modeladmin.dist
- python312Packages.wagtail.dist
- python312Packages.whisperx
- python312Packages.whisperx.dist
- python312Packages.yalexs
- python312Packages.yalexs.dist
- python313Packages.django-tasks
- python313Packages.django-tasks.dist
- python313Packages.swh-auth
- python313Packages.swh-auth.dist
- python313Packages.swh-scanner
- python313Packages.swh-scanner.dist
- python313Packages.swh-web-client
- python313Packages.swh-web-client.dist
- python313Packages.wagtail
- python313Packages.wagtail-factories
- python313Packages.wagtail-factories.dist
- python313Packages.wagtail-localize
- python313Packages.wagtail-localize.dist
- python313Packages.wagtail-modeladmin
- python313Packages.wagtail-modeladmin.dist
- python313Packages.wagtail.dist
- swh

  :white_check_mark: 306 packages built:

- appdaemon
- appdaemon.dist
- beets (python313Packages.beets)
- beets.dist (python313Packages.beets.dist)
- beets.doc (python313Packages.beets.doc)
- beets.man (python313Packages.beets.man)
- calibre
- calibre-web
- calibre-web.dist
- changedetection-io
- changedetection-io.dist
- dnsrecon
- dnsrecon.dist
- exo
- exo.dist
- frigate
- gdbgui
- gdbgui.dist
- gitingest (python313Packages.gitingest)
- gitingest.dist (python313Packages.gitingest.dist)
- glitchtip
- haskellPackages.haskell-bee-redis
- haskellPackages.haskell-bee-redis.doc
- home-assistant-component-tests.ambient_network
- home-assistant-component-tests.ambient_station
- home-assistant-component-tests.august
- home-assistant-component-tests.permobil
- home-assistant-component-tests.playstation_network
- home-assistant-component-tests.roborock
- home-assistant-component-tests.yale
- immich-machine-learning
- immich-machine-learning.dist
- langgraph-cli (python313Packages.langgraph-cli)
- langgraph-cli.dist (python313Packages.langgraph-cli.dist)
- lasuite-docs
- lasuite-docs.dist
- lasuite-meet
- lasuite-meet.dist
- libretranslate (python313Packages.libretranslate)
- libretranslate.dist (python313Packages.libretranslate.dist)
- litellm
- litellm.dist
- lutris
- lutris-free
- lutris-unwrapped
- mailman-web (mailmanPackages.web)
- mailman-web.dist (mailmanPackages.web.dist)
- mailmanPackages.hyperkitty
- mailmanPackages.hyperkitty.dist
- netbox (netbox_4_3)
- octoprint
- octoprint.dist
- onionshare
- onionshare-gui
- onionshare-gui.dist
- onionshare.dist
- open-webui
- open-webui.dist
- paperless-ngx
- paperless-ngx.dist
- pgadmin4
- pgadmin4-desktopmode
- pgadmin4-desktopmode.dist
- pgadmin4.dist
- pianotrans
- pianotrans.dist
- piper-tts
- piper-tts.dist
- pitivi
- powerdns-admin
- powerhub
- powerhub.dist
- pretix
- pretix.dist
- prometheus-redis-exporter
- pyload-ng
- pyload-ng.dist
- python312Packages.aiocache
- python312Packages.aiocache.dist
- python312Packages.django-cachalot
- python312Packages.django-cachalot.dist
- python312Packages.django-cacheops
- python312Packages.django-cacheops.dist
- python312Packages.django-q2
- python312Packages.django-q2.dist
- python312Packages.django-ratelimit
- python312Packages.django-ratelimit.dist
- python312Packages.django-redis
- python312Packages.django-redis.dist
- python312Packages.django-rq
- python312Packages.django-rq.dist
- python312Packages.flask-session
- python312Packages.flask-session-captcha
- python312Packages.flask-session-captcha.dist
- python312Packages.flask-session.dist
- python312Packages.flask-session2
- python312Packages.flask-session2.dist
- python312Packages.graphite-web
- python312Packages.graphite-web.dist
- python312Packages.mocket
- python312Packages.mocket.dist
- python312Packages.moddb
- python312Packages.moddb.dist
- python312Packages.mypermobil
- python312Packages.mypermobil.dist
- python312Packages.netbox-bgp
- python312Packages.netbox-bgp.dist
- python312Packages.netbox-documents
- python312Packages.netbox-documents.dist
- python312Packages.netbox-interface-synchronization
- python312Packages.netbox-interface-synchronization.dist
- python312Packages.netbox-plugin-prometheus-sd
- python312Packages.netbox-plugin-prometheus-sd.dist
- python312Packages.netbox-qrcode
- python312Packages.netbox-qrcode.dist
- python312Packages.netbox-reorder-rack
- python312Packages.netbox-reorder-rack.dist
- python312Packages.netbox-routing
- python312Packages.netbox-routing.dist
- python312Packages.psnawp
- python312Packages.psnawp.dist
- python312Packages.pyrate-limiter
- python312Packages.pyrate-limiter.dist
- python312Packages.python-redis-lock
- python312Packages.python-redis-lock.dist
- python312Packages.python-roborock
- python312Packages.python-roborock.dist
- python312Packages.rq
- python312Packages.rq.dist
- python312Packages.walrus
- python312Packages.walrus.dist
- python313Packages.aioambient
- python313Packages.aioambient.dist
- python313Packages.aioaudiobookshelf
- python313Packages.aioaudiobookshelf.dist
- python313Packages.aiocache
- python313Packages.aiocache.dist
- python313Packages.beetcamp
- python313Packages.beetcamp.dist
- python313Packages.beets-audible
- python313Packages.beets-audible.dist
- python313Packages.bumps
- python313Packages.bumps.dist
- python313Packages.django-cachalot
- python313Packages.django-cachalot.dist
- python313Packages.django-cacheops
- python313Packages.django-cacheops.dist
- python313Packages.django-q2
- python313Packages.django-q2.dist
- python313Packages.django-ratelimit
- python313Packages.django-ratelimit.dist
- python313Packages.django-redis
- python313Packages.django-redis.dist
- python313Packages.django-rq
- python313Packages.django-rq.dist
- python313Packages.dm-sonnet
- python313Packages.dm-sonnet.dist
- python313Packages.dockerflow
- python313Packages.dockerflow.dist
- python313Packages.fakeredis
- python313Packages.fakeredis.dist
- python313Packages.fastapi-mail
- python313Packages.fastapi-mail.dist
- python313Packages.flask-limiter
- python313Packages.flask-limiter.dist
- python313Packages.flask-session
- python313Packages.flask-session-captcha
- python313Packages.flask-session-captcha.dist
- python313Packages.flask-session.dist
- python313Packages.flask-session2
- python313Packages.flask-session2.dist
- python313Packages.flask-socketio
- python313Packages.flask-socketio.dist
- python313Packages.graphite-web
- python313Packages.graphite-web.dist
- python313Packages.langgraph
- python313Packages.langgraph-runtime-inmem
- python313Packages.langgraph-runtime-inmem.dist
- python313Packages.langgraph.dist
- python313Packages.librosa
- python313Packages.librosa.dist
- python313Packages.limits
- python313Packages.limits.dist
- python313Packages.locust
- python313Packages.locust-cloud
- python313Packages.locust-cloud.dist
- python313Packages.locust.dist
- python313Packages.logutils
- python313Packages.logutils.dist
- python313Packages.mlcroissant
- python313Packages.mlcroissant.dist
- python313Packages.mocket
- python313Packages.mocket.dist
- python313Packages.moddb
- python313Packages.moddb.dist
- python313Packages.mypermobil
- python313Packages.mypermobil.dist
- python313Packages.netbox-attachments
- python313Packages.netbox-attachments.dist
- python313Packages.netbox-bgp
- python313Packages.netbox-bgp.dist
- python313Packages.netbox-contract
- python313Packages.netbox-contract.dist
- python313Packages.netbox-documents
- python313Packages.netbox-documents.dist
- python313Packages.netbox-floorplan-plugin
- python313Packages.netbox-floorplan-plugin.dist
- python313Packages.netbox-interface-synchronization
- python313Packages.netbox-interface-synchronization.dist
- python313Packages.netbox-napalm-plugin
- python313Packages.netbox-napalm-plugin.dist
- python313Packages.netbox-plugin-prometheus-sd
- python313Packages.netbox-plugin-prometheus-sd.dist
- python313Packages.netbox-qrcode
- python313Packages.netbox-qrcode.dist
- python313Packages.netbox-reorder-rack
- python313Packages.netbox-reorder-rack.dist
- python313Packages.netbox-routing
- python313Packages.netbox-routing.dist
- python313Packages.netbox-topology-views
- python313Packages.netbox-topology-views.dist
- python313Packages.nicegui
- python313Packages.nicegui-highcharts
- python313Packages.nicegui-highcharts.dist
- python313Packages.nicegui.dist
- python313Packages.opentelemetry-instrumentation-redis
- python313Packages.opentelemetry-instrumentation-redis.dist
- python313Packages.optuna
- python313Packages.optuna-dashboard
- python313Packages.optuna-dashboard.dist
- python313Packages.optuna.dist
- python313Packages.piano-transcription-inference
- python313Packages.piano-transcription-inference.dist
- python313Packages.psnawp
- python313Packages.psnawp.dist
- python313Packages.pyannote-audio
- python313Packages.pyannote-audio.dist
- python313Packages.pyannote-pipeline
- python313Packages.pyannote-pipeline.dist
- python313Packages.pyrate-limiter
- python313Packages.pyrate-limiter.dist
- python313Packages.python-redis-lock
- python313Packages.python-redis-lock.dist
- python313Packages.python-roborock
- python313Packages.python-roborock.dist
- python313Packages.python-socketio
- python313Packages.python-socketio.dist
- python313Packages.reflex
- python313Packages.reflex-chakra
- python313Packages.reflex-chakra.dist
- python313Packages.reflex.dist
- python313Packages.resampy
- python313Packages.resampy.dist
- python313Packages.rq
- python313Packages.rq.dist
- python313Packages.sasmodels
- python313Packages.sasmodels.dist
- python313Packages.slowapi
- python313Packages.slowapi.dist
- python313Packages.tago
- python313Packages.tago.dist
- python313Packages.tagoio-sdk
- python313Packages.tagoio-sdk.dist
- python313Packages.tensorflow-datasets
- python313Packages.tensorflow-datasets.dist
- python313Packages.tinygrad
- python313Packages.tinygrad.dist
- python313Packages.torch-audiomentations
- python313Packages.torch-audiomentations.dist
- python313Packages.torchcrepe
- python313Packages.torchcrepe.dist
- python313Packages.torchlibrosa
- python313Packages.torchlibrosa.dist
- python313Packages.uptime-kuma-api
- python313Packages.uptime-kuma-api.dist
- python313Packages.valkey
- python313Packages.valkey.dist
- python313Packages.walrus
- python313Packages.walrus.dist
- whisperx (python313Packages.whisperx)
- whisperx.dist (python313Packages.whisperx.dist)
- python313Packages.yalexs
- python313Packages.yalexs.dist
- recon-ng
- recon-ng.dist
- redisTestHook
- searxng
- searxng.dist
- supergee
- suricata
- theharvester
- theharvester.dist
- tts
- tts.dist
- unbook
- valkey
- wapiti
- wapiti.dist
- weblate
- weblate.dist
- weblate.static
- whisper-ctranslate2
- whisper-ctranslate2.dist
- wyoming-piper
- wyoming-piper.dist
- zammad

---

Error logs: `x86_64-linux`

fittrackee
<pre>fittrackee/tests/oauth2/test_oauth2_routes.py::TestOAuthIssueRefreshToken::test_it_returns_new_token_when_grant_is_refresh_token_and_user_is_suspended
fittrackee/tests/oauth2/test_oauth2_routes.py::TestOAuthIssueRefreshToken::test_it_revokes_old_token
  /build/source/fittrackee/oauth2/grants.py:69: LegacyAPIWarning: The Query.get() method is considered legacy as of the 1.x series of SQLAlchemy and becomes a legacy construct in 2.0. The method is now available as Session.get() (deprecated since: 2.0) (Background on SQLAlchemy 2.0 at: https://sqlalche.me/e/b8d9)
    return User.query.get(credential.user_id)

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED fittrackee/tests/users/test_users_commands.py::TestCliUserUpdate::test_it_displays_error_when_set_admin_and_set_role_are_used_together - AssertionError: assert &#x27;--set-admin and --set-role can not be used together...
========= 1 failed, 4345 passed, 11745 warnings in 2290.55s (0:38:10) ==========
stopping postgresql
waiting for server to shut down...2025-11-11 07:47:39.868 UTC [987] LOG:  received fast shutdown request
.2025-11-11 07:47:39.871 UTC [987] LOG:  aborting any active transactions
2025-11-11 07:47:39.882 UTC [987] LOG:  background worker &quot;logical replication launcher&quot; (PID 993) exited with exit code 1
...2025-11-11 07:47:43.095 UTC [988] LOG:  checkpoint complete: wrote 4940 buffers (30.2%); 0 WAL file(s) added, 0 removed, 29 recycled; write=179.721 s, sync=0.312 s, total=182.855 s; sync files=18770, longest=0.014 s, average=0.001 s; distance=477654 kB, estimate=534875 kB; lsn=1/21CBB600, redo lsn=1/1C2DB730
2025-11-11 07:47:43.097 UTC [988] LOG:  shutting down
2025-11-11 07:47:43.098 UTC [988] LOG:  checkpoint starting: shutdown immediate
2025-11-11 07:47:43.551 UTC [988] LOG:  checkpoint complete: wrote 365 buffers (2.2%); 0 WAL file(s) added, 0 removed, 5 recycled; write=0.019 s, sync=0.041 s, total=0.454 s; sync files=46, longest=0.004 s, average=0.001 s; distance=92031 kB, estimate=490591 kB; lsn=1/21CBB678, redo lsn=1/21CBB678
2025-11-11 07:47:43.591 UTC [987] LOG:  database system is shut down
 done
server stopped</pre>

irrd
<pre>    obj = model_class(*args, **kwargs)

irrd/scripts/tests/test_irrd_control.py::TestUserMfaClear::test_valid
  /nix/store/wlhjp8b40aj0v6fak3jcjj09ykw7bkfz-python3.13-factory-boy-3.3.3/lib/python3.13/site-packages/factory/alchemy.py:122: SAWarning: relationship &#x27;AuthPermission.mntner&#x27; will copy column auth_mntner.pk to column auth_permission.mntner_id, which conflicts with relationship(s): &#x27;AuthMntner.users&#x27; (copies auth_mntner.pk to auth_permission.mntner_id), &#x27;AuthUser.mntners&#x27; (copies auth_mntner.pk to auth_permission.mntner_id), &#x27;AuthUser.mntners_no_user_management&#x27; (copies auth_mntner.pk to auth_permission.mntner_id), &#x27;AuthUser.mntners_user_management&#x27; (copies auth_mntner.pk to auth_permission.mntner_id). If this is not the intention, consider if these relationships should be linked with back_populates, or if viewonly=True should be applied to one or more if they are read-only. For the less common case that foreign key constraints are partially overlapping, the orm.foreign() annotation can be used to isolate the columns that should be written towards.   To silence this warning, add the parameter &#x27;overlaps=&quot;mntners,mntners_no_user_management,mntners_user_management,users&quot;&#x27; to the &#x27;AuthPermission.mntner&#x27; relationship. (Background on this error at: https://sqlalche.me/e/14/qzyx)
    obj = model_class(*args, **kwargs)

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED irrd/scripts/tests/test_irrd_control.py::test_cli - assert 2 == 0
============ 1 failed, 771 passed, 60 warnings in 166.85s (0:02:46) ============
stopping postgresql
2025-11-11 07:09:48.026 UTC [1197] LOG:  received fast shutdown request
waiting for server to shut down....2025-11-11 07:09:48.027 UTC [1197] LOG:  aborting any active transactions
2025-11-11 07:09:48.037 UTC [1197] LOG:  background worker &quot;logical replication launcher&quot; (PID 1203) exited with exit code 1
2025-11-11 07:09:48.039 UTC [1198] LOG:  shutting down
2025-11-11 07:09:48.040 UTC [1198] LOG:  checkpoint starting: shutdown immediate
...2025-11-11 07:09:51.412 UTC [1198] LOG:  checkpoint complete: wrote 332 buffers (2.0%); 0 WAL file(s) added, 0 removed, 1 recycled; write=0.039 s, sync=1.779 s, total=3.373 s; sync files=22345, longest=0.009 s, average=0.001 s; distance=21638 kB, estimate=21638 kB; lsn=0/2E372C0, redo lsn=0/2E372C0
2025-11-11 07:09:51.426 UTC [1197] LOG:  database system is shut down
 done
server stopped</pre>

python312Packages.valkey
<pre>                pool = ConnectionPool(**url_args)
            return Valkey.from_pool(pool)

        called = 0

        def mock_disconnect(_):
            nonlocal called
            called += 1

        with patch.object(ConnectionPool, &quot;disconnect&quot;, mock_disconnect):
            with get_valkey_connection() as r1:
                assert r1.auto_close_connection_pool is True

&gt;       assert called == 1
E       assert 2 == 1

tests/test_connection.py:297: AssertionError
=========================== short test summary info ============================
FAILED tests/test_connection.py::test_valkey_from_pool[from_url] - assert 2 == 1
= 1 failed, 1962 passed, 485 skipped, 615 deselected, 1 xfailed, 22 xpassed in 93.16s (0:01:33) =</pre>

python313Packages.django-tasks
<pre>    def test_kill(self) -&gt; None:
        # Required to keep mypy happy
        assert hasattr(signal, &quot;SIGKILL&quot;)

        result = test_tasks.hang.enqueue()

        process = self.start_worker()

        # Make sure the task is running by now
        time.sleep(self.WORKER_STARTUP_TIME)

        result.refresh()
&gt;       self.assertEqual(result.status, ResultStatus.RUNNING)
E       AssertionError: ResultStatus.READY != ResultStatus.RUNNING

tests/tests/test_database_backend.py:1562: AssertionError
=========================== short test summary info ============================
FAILED tests/tests/test_database_backend.py::DatabaseWorkerProcessTestCase::test_interrupt_signals - subprocess.TimeoutExpired: Command &#x27;[&#x27;/nix/store/cfapjd2rvqrpry4grb0kljnp8b...
FAILED tests/tests/test_database_backend.py::DatabaseWorkerProcessTestCase::test_kill - AssertionError: ResultStatus.READY != ResultStatus.RUNNING
=========== 2 failed, 198 passed, 6 skipped, 5 deselected in 42.97s ============</pre>
