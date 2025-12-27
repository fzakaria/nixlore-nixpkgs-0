From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] valkey: 8.1.4 -> 9.0.1
Date: Sat, 27 Dec 2025 13:09:12 +0000
Message-ID: <457386.c3693967569@nixpkgs.nixlore.dev>
In-Reply-To: <457386@nixpkgs.nixlore.dev>
References: <457386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457386#issuecomment-3693967569
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 457386`
Commit: `ad08e4c7100dc607350cc3b80ee1320ce35a476b`

---
### `x86_64-linux`

  :fast_forward: 4 packages marked as broken and skipped:

- apache-airflow
- apache-airflow.dist
- netbox_4_2
- netbox_4_3

  :x: 287 packages failed to build:

- appdaemon
- appdaemon.dist
- calibre-web
- calibre-web.dist
- changedetection-io
- changedetection-io.dist
- dnsrecon
- dnsrecon.dist
- faraday-agent-dispatcher
- faraday-agent-dispatcher.dist
- fittrackee
- fittrackee.dist
- frigate
- gdbgui
- gdbgui.dist
- gitingest (python313Packages.gitingest)
- gitingest.dist (python313Packages.gitingest.dist)
- home-assistant-component-tests.ambient_network
- home-assistant-component-tests.ambient_station
- home-assistant-component-tests.august
- home-assistant-component-tests.yale
- irrd
- irrd.dist
- langgraph-cli (python313Packages.langgraph-cli)
- langgraph-cli.dist (python313Packages.langgraph-cli.dist)
- lasuite-docs
- lasuite-docs.dist
- lasuite-meet
- lasuite-meet.dist
- libretranslate (python313Packages.libretranslate)
- libretranslate.dist (python313Packages.libretranslate.dist)
- mlflow-server
- mlflow-server.dist
- octoprint
- octoprint.dist
- onionshare
- onionshare-gui
- onionshare-gui.dist
- onionshare.dist
- open-webui
- open-webui.dist
- pentestgpt
- pentestgpt.dist
- pgadmin4
- pgadmin4-desktopmode
- pgadmin4-desktopmode.dist
- pgadmin4.dist
- powerhub
- powerhub.dist
- pretix
- pretix.dist
- python312Packages.aioambient
- python312Packages.aioambient.dist
- python312Packages.aioaudiobookshelf
- python312Packages.aioaudiobookshelf.dist
- python312Packages.bumps
- python312Packages.bumps.dist
- python312Packages.databricks-sdk
- python312Packages.databricks-sdk.dist
- python312Packages.django-modelsearch
- python312Packages.django-modelsearch.dist
- python312Packages.django-tasks
- python312Packages.django-tasks.dist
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
- python312Packages.langchain
- python312Packages.langchain-anthropic
- python312Packages.langchain-anthropic.dist
- python312Packages.langchain-azure-dynamic-sessions
- python312Packages.langchain-azure-dynamic-sessions.dist
- python312Packages.langchain-classic
- python312Packages.langchain-classic.dist
- python312Packages.langchain-community
- python312Packages.langchain-community.dist
- python312Packages.langchain-deepseek
- python312Packages.langchain-deepseek.dist
- python312Packages.langchain-experimental
- python312Packages.langchain-experimental.dist
- python312Packages.langchain-mongodb
- python312Packages.langchain-mongodb.dist
- python312Packages.langchain-openai
- python312Packages.langchain-openai.dist
- python312Packages.langchain-xai
- python312Packages.langchain-xai.dist
- python312Packages.langchain.dist
- python312Packages.langgraph
- python312Packages.langgraph-checkpoint-mongodb
- python312Packages.langgraph-checkpoint-mongodb.dist
- python312Packages.langgraph-cli
- python312Packages.langgraph-cli.dist
- python312Packages.langgraph-runtime-inmem
- python312Packages.langgraph-runtime-inmem.dist
- python312Packages.langgraph-store-mongodb
- python312Packages.langgraph-store-mongodb.dist
- python312Packages.langgraph.dist
- python312Packages.libretranslate
- python312Packages.libretranslate.dist
- python312Packages.limits
- python312Packages.limits.dist
- python312Packages.locust
- python312Packages.locust-cloud
- python312Packages.locust-cloud.dist
- python312Packages.locust.dist
- python312Packages.logutils
- python312Packages.logutils.dist
- python312Packages.mlflow
- python312Packages.mlflow.dist
- python312Packages.mmcv
- python312Packages.mmcv.dist
- python312Packages.mmengine
- python312Packages.mmengine.dist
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
- python312Packages.sagemaker-mlflow
- python312Packages.sagemaker-mlflow.dist
- python312Packages.sasmodels
- python312Packages.sasmodels.dist
- python312Packages.slowapi
- python312Packages.slowapi.dist
- python312Packages.tago
- python312Packages.tago.dist
- python312Packages.tagoio-sdk
- python312Packages.tagoio-sdk.dist
- python312Packages.torchtune
- python312Packages.torchtune.dist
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
- python313Packages.aioambient
- python313Packages.aioambient.dist
- python313Packages.aioaudiobookshelf
- python313Packages.aioaudiobookshelf.dist
- python313Packages.bumps
- python313Packages.bumps.dist
- python313Packages.databricks-sdk
- python313Packages.databricks-sdk.dist
- python313Packages.django-modelsearch
- python313Packages.django-modelsearch.dist
- python313Packages.django-tasks
- python313Packages.django-tasks.dist
- python313Packages.dockerflow
- python313Packages.dockerflow.dist
- python313Packages.fakeredis
- python313Packages.fakeredis.dist
- python313Packages.fastapi-mail
- python313Packages.fastapi-mail.dist
- python313Packages.flask-limiter
- python313Packages.flask-limiter.dist
- python313Packages.flask-socketio
- python313Packages.flask-socketio.dist
- python313Packages.langchain
- python313Packages.langchain-anthropic
- python313Packages.langchain-anthropic.dist
- python313Packages.langchain-azure-dynamic-sessions
- python313Packages.langchain-azure-dynamic-sessions.dist
- python313Packages.langchain-classic
- python313Packages.langchain-classic.dist
- python313Packages.langchain-community
- python313Packages.langchain-community.dist
- python313Packages.langchain-deepseek
- python313Packages.langchain-deepseek.dist
- python313Packages.langchain-experimental
- python313Packages.langchain-experimental.dist
- python313Packages.langchain-mongodb
- python313Packages.langchain-mongodb.dist
- python313Packages.langchain-openai
- python313Packages.langchain-openai.dist
- python313Packages.langchain-xai
- python313Packages.langchain-xai.dist
- python313Packages.langchain.dist
- python313Packages.langgraph
- python313Packages.langgraph-checkpoint-mongodb
- python313Packages.langgraph-checkpoint-mongodb.dist
- python313Packages.langgraph-runtime-inmem
- python313Packages.langgraph-runtime-inmem.dist
- python313Packages.langgraph-store-mongodb
- python313Packages.langgraph-store-mongodb.dist
- python313Packages.langgraph.dist
- python313Packages.limits
- python313Packages.limits.dist
- python313Packages.locust
- python313Packages.locust-cloud
- python313Packages.locust-cloud.dist
- python313Packages.locust.dist
- python313Packages.logutils
- python313Packages.logutils.dist
- python313Packages.mlflow
- python313Packages.mlflow.dist
- python313Packages.mmcv
- python313Packages.mmcv.dist
- python313Packages.mmengine
- python313Packages.mmengine.dist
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
- python313Packages.pyannote-audio
- python313Packages.pyannote-audio.dist
- python313Packages.pyannote-pipeline
- python313Packages.pyannote-pipeline.dist
- python313Packages.python-socketio
- python313Packages.python-socketio.dist
- python313Packages.reflex
- python313Packages.reflex-chakra
- python313Packages.reflex-chakra.dist
- python313Packages.reflex.dist
- python313Packages.sagemaker-mlflow
- python313Packages.sagemaker-mlflow.dist
- python313Packages.sasmodels
- python313Packages.sasmodels.dist
- python313Packages.slowapi
- python313Packages.slowapi.dist
- python313Packages.tago
- python313Packages.tago.dist
- python313Packages.tagoio-sdk
- python313Packages.tagoio-sdk.dist
- python313Packages.torchtune
- python313Packages.torchtune.dist
- python313Packages.uptime-kuma-api
- python313Packages.uptime-kuma-api.dist
- python313Packages.valkey
- python313Packages.valkey.dist
- python313Packages.wagtail
- python313Packages.wagtail-factories
- python313Packages.wagtail-factories.dist
- python313Packages.wagtail-localize
- python313Packages.wagtail-localize.dist
- python313Packages.wagtail-modeladmin
- python313Packages.wagtail-modeladmin.dist
- python313Packages.wagtail.dist
- whisperx (python313Packages.whisperx)
- whisperx.dist (python313Packages.whisperx.dist)
- python313Packages.yalexs
- python313Packages.yalexs.dist
- searxng
- searxng.dist
- theharvester
- theharvester.dist
- whisper-ctranslate2
- whisper-ctranslate2.dist

  :white_check_mark: 167 packages built:

- glitchtip
- haskellPackages.haskell-bee-redis
- haskellPackages.haskell-bee-redis.doc
- home-assistant-component-tests.permobil
- home-assistant-component-tests.playstation_network
- home-assistant-component-tests.roborock
- immich-machine-learning
- immich-machine-learning.dist
- litellm
- litellm.dist
- lutris
- lutris-free
- lutris-unwrapped
- mailman-web (mailmanPackages.web)
- mailman-web.dist (mailmanPackages.web.dist)
- mailmanPackages.hyperkitty
- mailmanPackages.hyperkitty.dist
- netbox (netbox_4_4)
- paperless-ngx
- paperless-ngx.dist
- peering-manager
- powerdns-admin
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
- python312Packages.swh-auth
- python312Packages.swh-auth.dist
- python312Packages.swh-scanner
- python312Packages.swh-scanner.dist
- python312Packages.swh-web-client
- python312Packages.swh-web-client.dist
- python312Packages.walrus
- python312Packages.walrus.dist
- python313Packages.aiocache
- python313Packages.aiocache.dist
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
- python313Packages.flask-session
- python313Packages.flask-session-captcha
- python313Packages.flask-session-captcha.dist
- python313Packages.flask-session.dist
- python313Packages.flask-session2
- python313Packages.flask-session2.dist
- python313Packages.graphite-web
- python313Packages.graphite-web.dist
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
- python313Packages.psnawp
- python313Packages.psnawp.dist
- python313Packages.pyrate-limiter
- python313Packages.pyrate-limiter.dist
- python313Packages.python-redis-lock
- python313Packages.python-redis-lock.dist
- python313Packages.python-roborock
- python313Packages.python-roborock.dist
- python313Packages.rq
- python313Packages.rq.dist
- python313Packages.swh-auth
- python313Packages.swh-auth.dist
- python313Packages.swh-scanner
- python313Packages.swh-scanner.dist
- python313Packages.swh-web-client
- python313Packages.swh-web-client.dist
- python313Packages.walrus
- python313Packages.walrus.dist
- recon-ng
- recon-ng.dist
- redisTestHook
- suricata
- swh
- valkey
- wapiti
- wapiti.dist
- weblate
- weblate.dist
- weblate.static
- zammad

---

Error logs: `x86_64-linux`

python312Packages.valkey
<pre>tests/test_sentinel.py ..................
tests/test_timeseries.py ssssssssssssssssssssssssssssssssssssssss

=================================== FAILURES ===================================
________________________ TestValkeyCommands.test_lolwut ________________________

self = &lt;tests.test_commands.TestValkeyCommands object at 0x7ffff480a0c0&gt;
r = &lt;valkey.client.Valkey(&lt;valkey.connection.ConnectionPool(&lt;valkey.connection.Connection(host=localhost,port=6379,db=0)&gt;)&gt;)&gt;

    @pytest.mark.onlynoncluster
    @skip_if_server_version_lt(&quot;5.0.0&quot;)
    def test_lolwut(self, r):
        lolwut = r.lolwut().decode(&quot;utf-8&quot;)
&gt;       assert &quot;Redis ver.&quot; in lolwut
E       assert &#x27;Redis ver.&#x27; in &quot;                                                                                \n                                   ...       \nAscii representation of Julia set with constant -0.30 + -0.86i\nDon&#x27;t forget to have fun! Valkey ver. 9.0.1\n&quot;

tests/test_commands.py:848: AssertionError
=========================== short test summary info ============================
FAILED tests/test_commands.py::TestValkeyCommands::test_lolwut - assert &#x27;Redis ver.&#x27; in &quot;                                                   ...
= 1 failed, 1962 passed, 485 skipped, 615 deselected, 1 xfailed, 22 xpassed in 99.86s (0:01:39) =</pre>

python313Packages.valkey
<pre>tests/test_sentinel.py ..................
tests/test_timeseries.py ssssssssssssssssssssssssssssssssssssssss

=================================== FAILURES ===================================
________________________ TestValkeyCommands.test_lolwut ________________________

self = &lt;tests.test_commands.TestValkeyCommands object at 0x7ffff1780500&gt;
r = &lt;valkey.client.Valkey(&lt;valkey.connection.ConnectionPool(&lt;valkey.connection.Connection(host=localhost,port=6379,db=0)&gt;)&gt;)&gt;

    @pytest.mark.onlynoncluster
    @skip_if_server_version_lt(&quot;5.0.0&quot;)
    def test_lolwut(self, r):
        lolwut = r.lolwut().decode(&quot;utf-8&quot;)
&gt;       assert &quot;Redis ver.&quot; in lolwut
E       assert &#x27;Redis ver.&#x27; in &quot;                                                                                \n                                   ...         \nAscii representation of Julia set with constant 0.46 + 0.38i\nDon&#x27;t forget to have fun! Valkey ver. 9.0.1\n&quot;

tests/test_commands.py:848: AssertionError
=========================== short test summary info ============================
FAILED tests/test_commands.py::TestValkeyCommands::test_lolwut - assert &#x27;Redis ver.&#x27; in &quot;                                                   ...
= 1 failed, 1962 passed, 485 skipped, 615 deselected, 1 xfailed, 22 xpassed in 98.87s (0:01:38) =</pre>
