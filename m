From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] valkey: 8.1.4 -> 9.0.1
Date: Tue, 11 Nov 2025 06:43:58 +0000
Message-ID: <457386.c3515221470@nixpkgs.nixlore.dev>
In-Reply-To: <457386@nixpkgs.nixlore.dev>
References: <457386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457386#issuecomment-3515221470
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 457386`
Commit: `10335f10f58f2f48482046e168fb122d9d7b7707`

---
### `x86_64-linux`

  :fast_forward: 3 packages marked as broken and skipped:

- apache-airflow
- apache-airflow.dist
- netbox_4_2

  :x: 204 packages failed to build:

- beets (python313Packages.beets)
- beets.dist (python313Packages.beets.dist)
- beets.doc (python313Packages.beets.doc)
- beets.man (python313Packages.beets.man)
- calibre
- calibre-web
- calibre-web.dist
- dnsrecon
- dnsrecon.dist
- exo
- exo.dist
- fittrackee
- fittrackee.dist
- frigate
- gitingest (python313Packages.gitingest)
- gitingest.dist (python313Packages.gitingest.dist)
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
- octoprint
- octoprint.dist
- open-webui
- open-webui.dist
- pianotrans
- pianotrans.dist
- piper-tts
- piper-tts.dist
- pitivi
- pretix
- pretix.dist
- python312Packages.beetcamp
- python312Packages.beetcamp.dist
- python312Packages.beets
- python312Packages.beets-audible
- python312Packages.beets-audible.dist
- python312Packages.beets.dist
- python312Packages.beets.doc
- python312Packages.beets.man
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
- python312Packages.logutils
- python312Packages.logutils.dist
- python312Packages.mlcroissant
- python312Packages.mlcroissant.dist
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
- python312Packages.resampy
- python312Packages.resampy.dist
- python312Packages.slowapi
- python312Packages.slowapi.dist
- python312Packages.swh-auth
- python312Packages.swh-auth.dist
- python312Packages.swh-scanner
- python312Packages.swh-scanner.dist
- python312Packages.swh-web-client
- python312Packages.swh-web-client.dist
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
- python313Packages.beetcamp
- python313Packages.beetcamp.dist
- python313Packages.beets-audible
- python313Packages.beets-audible.dist
- python313Packages.django-tasks
- python313Packages.django-tasks.dist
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
- python313Packages.langgraph
- python313Packages.langgraph-runtime-inmem
- python313Packages.langgraph-runtime-inmem.dist
- python313Packages.langgraph.dist
- python313Packages.librosa
- python313Packages.librosa.dist
- python313Packages.limits
- python313Packages.limits.dist
- python313Packages.logutils
- python313Packages.logutils.dist
- python313Packages.mlcroissant
- python313Packages.mlcroissant.dist
- python313Packages.opentelemetry-instrumentation-redis
- python313Packages.opentelemetry-instrumentation-redis.dist
- python313Packages.optuna
- python313Packages.optuna-dashboard
- python313Packages.optuna-dashboard.dist
- python313Packages.optuna.dist
- python313Packages.piano-transcription-inference
- python313Packages.piano-transcription-inference.dist
- python313Packages.pyannote-audio
- python313Packages.pyannote-audio.dist
- python313Packages.pyannote-pipeline
- python313Packages.pyannote-pipeline.dist
- python313Packages.resampy
- python313Packages.resampy.dist
- python313Packages.slowapi
- python313Packages.slowapi.dist
- python313Packages.swh-auth
- python313Packages.swh-auth.dist
- python313Packages.swh-scanner
- python313Packages.swh-scanner.dist
- python313Packages.swh-web-client
- python313Packages.swh-web-client.dist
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
- searxng
- searxng.dist
- supergee
- swh
- theharvester
- theharvester.dist
- tts
- tts.dist
- unbook
- whisper-ctranslate2
- whisper-ctranslate2.dist
- wyoming-piper
- wyoming-piper.dist

  :white_check_mark: 154 packages built:

- authentik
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
- netbox (netbox_4_3)
- paperless-ngx
- paperless-ngx.dist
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
- python313Packages.walrus
- python313Packages.walrus.dist
- recon-ng
- recon-ng.dist
- redisTestHook
- suricata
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

self = &lt;tests.test_commands.TestValkeyCommands object at 0x7ffff4afac30&gt;
r = &lt;valkey.client.Valkey(&lt;valkey.connection.ConnectionPool(&lt;valkey.connection.Connection(host=localhost,port=6379,db=0)&gt;)&gt;)&gt;

    @pytest.mark.onlynoncluster
    @skip_if_server_version_lt(&quot;5.0.0&quot;)
    def test_lolwut(self, r):
        lolwut = r.lolwut().decode(&quot;utf-8&quot;)
&gt;       assert &quot;Redis ver.&quot; in lolwut
E       assert &#x27;Redis ver.&#x27; in &quot;                                                                                \n                                   ...        \nAscii representation of Julia set with constant 0.70 + -0.02i\nDon&#x27;t forget to have fun! Valkey ver. 9.0.0\n&quot;

tests/test_commands.py:848: AssertionError
=========================== short test summary info ============================
FAILED tests/test_commands.py::TestValkeyCommands::test_lolwut - assert &#x27;Redis ver.&#x27; in &quot;                                                   ...
= 1 failed, 1962 passed, 485 skipped, 615 deselected, 1 xfailed, 22 xpassed in 92.44s (0:01:32) =</pre>

python313Packages.valkey
<pre>tests/test_sentinel.py ..................
tests/test_timeseries.py ssssssssssssssssssssssssssssssssssssssss

=================================== FAILURES ===================================
________________________ TestValkeyCommands.test_lolwut ________________________

self = &lt;tests.test_commands.TestValkeyCommands object at 0x7ffff1778140&gt;
r = &lt;valkey.client.Valkey(&lt;valkey.connection.ConnectionPool(&lt;valkey.connection.Connection(host=localhost,port=6379,db=0)&gt;)&gt;)&gt;

    @pytest.mark.onlynoncluster
    @skip_if_server_version_lt(&quot;5.0.0&quot;)
    def test_lolwut(self, r):
        lolwut = r.lolwut().decode(&quot;utf-8&quot;)
&gt;       assert &quot;Redis ver.&quot; in lolwut
E       assert &#x27;Redis ver.&#x27; in &quot;                                                                                \n                                   ...       \nAscii representation of Julia set with constant -0.89 + -0.21i\nDon&#x27;t forget to have fun! Valkey ver. 9.0.0\n&quot;

tests/test_commands.py:848: AssertionError
=========================== short test summary info ============================
FAILED tests/test_commands.py::TestValkeyCommands::test_lolwut - assert &#x27;Redis ver.&#x27; in &quot;                                                   ...
= 1 failed, 1962 passed, 485 skipped, 615 deselected, 1 xfailed, 22 xpassed in 91.35s (0:01:31) =</pre>
