From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] playwright: 1.58.2 -> 1.59.1
Date: Thu, 30 Apr 2026 08:04:09 +0000
Message-ID: <514945.c4350708373@nixpkgs.nixlore.dev>
In-Reply-To: <514945@nixpkgs.nixlore.dev>
References: <514945@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514945#issuecomment-4350708373
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 514945`
Commit: `7cc8a6b08a51d3fd23b9c4fd2493e7e888e88507`

---
### `x86_64-linux`

  :fast_forward: 1 package marked as broken and skipped:

- netbox_4_4

  :x: 20 packages failed to build:

- authentik
- python313Packages.torchrl
- python313Packages.torchrl.dist
- python314Packages.batchspawner
- python314Packages.batchspawner.dist
- python314Packages.dockerspawner
- python314Packages.dockerspawner.dist
- python314Packages.jupyterhub
- python314Packages.jupyterhub-ldapauthenticator
- python314Packages.jupyterhub-ldapauthenticator.dist
- python314Packages.jupyterhub-systemdspawner
- python314Packages.jupyterhub-systemdspawner.dist
- python314Packages.jupyterhub-tmpauthenticator
- python314Packages.jupyterhub-tmpauthenticator.dist
- python314Packages.jupyterhub.dist
- python314Packages.oauthenticator
- python314Packages.oauthenticator.dist
- weblate
- weblate.dist
- weblate.static

  :white_check_mark: 174 packages built:

- aider-chat-full
- aider-chat-full.dist
- aider-chat-with-playwright
- aider-chat-with-playwright.dist
- changedetection-io
- changedetection-io.dist
- d2
- froide
- froide-govplan
- froide-govplan.dist
- froide.dist
- inventree
- inventree.dist
- lacus
- lacus.dist
- lasuite-docs
- lasuite-docs.dist
- lasuite-meet
- lasuite-meet.dist
- linkwarden
- netbox (netbox_4_5)
- paperless-ngx
- paperless-ngx.dist
- peering-manager
- pinnwand
- pinnwand.dist
- playwright (playwright-driver)
- playwright-mcp
- playwright-test
- pretalx
- pretalx.dist
- pretalx.static
- python313Packages.batchspawner
- python313Packages.batchspawner.dist
- python313Packages.django-filer
- python313Packages.django-filer.dist
- python313Packages.django-filingcabinet
- python313Packages.django-filingcabinet.dist
- python313Packages.django-polymorphic
- python313Packages.django-polymorphic.dist
- python313Packages.django-rest-polymorphic
- python313Packages.django-rest-polymorphic.dist
- python313Packages.dockerspawner
- python313Packages.dockerspawner.dist
- python313Packages.drf-spectacular
- python313Packages.drf-spectacular.dist
- python313Packages.drf-standardized-errors
- python313Packages.drf-standardized-errors.dist
- python313Packages.great-tables
- python313Packages.great-tables.dist
- python313Packages.jupyterhub
- python313Packages.jupyterhub-ldapauthenticator
- python313Packages.jupyterhub-ldapauthenticator.dist
- python313Packages.jupyterhub-systemdspawner
- python313Packages.jupyterhub-systemdspawner.dist
- python313Packages.jupyterhub-tmpauthenticator
- python313Packages.jupyterhub-tmpauthenticator.dist
- python313Packages.jupyterhub.dist
- python313Packages.lacuscore
- python313Packages.lacuscore.dist
- python313Packages.mkdocs-swagger-ui-tag
- python313Packages.mkdocs-swagger-ui-tag.dist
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
- python313Packages.oauthenticator
- python313Packages.oauthenticator.dist
- python313Packages.playwright
- python313Packages.playwright-stealth
- python313Packages.playwright-stealth.dist
- python313Packages.playwright.dist
- python313Packages.playwrightcapture
- python313Packages.playwrightcapture.dist
- python313Packages.pycookiecheat
- python313Packages.pycookiecheat.dist
- python313Packages.pytest-playwright
- python313Packages.pytest-playwright.dist
- python313Packages.reflex
- python313Packages.reflex-chakra
- python313Packages.reflex-chakra.dist
- python313Packages.reflex.dist
- python313Packages.shiny
- python313Packages.shiny.dist
- python313Packages.strawberry-django
- python313Packages.strawberry-django.dist
- python313Packages.streamlit-folium
- python313Packages.streamlit-folium.dist
- python314Packages.django-filer
- python314Packages.django-filer.dist
- python314Packages.django-filingcabinet
- python314Packages.django-filingcabinet.dist
- python314Packages.django-polymorphic
- python314Packages.django-polymorphic.dist
- python314Packages.django-rest-polymorphic
- python314Packages.django-rest-polymorphic.dist
- python314Packages.drf-spectacular
- python314Packages.drf-spectacular.dist
- python314Packages.drf-standardized-errors
- python314Packages.drf-standardized-errors.dist
- python314Packages.great-tables
- python314Packages.great-tables.dist
- python314Packages.lacuscore
- python314Packages.lacuscore.dist
- python314Packages.mkdocs-swagger-ui-tag
- python314Packages.mkdocs-swagger-ui-tag.dist
- python314Packages.netbox-bgp
- python314Packages.netbox-bgp.dist
- python314Packages.netbox-documents
- python314Packages.netbox-documents.dist
- python314Packages.netbox-interface-synchronization
- python314Packages.netbox-interface-synchronization.dist
- python314Packages.netbox-plugin-prometheus-sd
- python314Packages.netbox-plugin-prometheus-sd.dist
- python314Packages.netbox-qrcode
- python314Packages.netbox-qrcode.dist
- python314Packages.netbox-reorder-rack
- python314Packages.netbox-reorder-rack.dist
- python314Packages.netbox-routing
- python314Packages.netbox-routing.dist
- python314Packages.playwright
- python314Packages.playwright-stealth
- python314Packages.playwright-stealth.dist
- python314Packages.playwright.dist
- python314Packages.playwrightcapture
- python314Packages.playwrightcapture.dist
- python314Packages.pycookiecheat
- python314Packages.pycookiecheat.dist
- python314Packages.pytest-playwright
- python314Packages.pytest-playwright.dist
- python314Packages.reflex
- python314Packages.reflex-chakra
- python314Packages.reflex-chakra.dist
- python314Packages.reflex.dist
- python314Packages.shiny
- python314Packages.shiny.dist
- python314Packages.streamlit-folium
- python314Packages.streamlit-folium.dist
- radicle-desktop
- shot-scraper
- shot-scraper.dist
- tandoor-recipes
- theharvester
- theharvester.dist
- umap
- umap.dist
- urlwatch
- urlwatch.dist
- wapiti
- wapiti.dist
- xnldorker
- xnldorker.dist
- xnlinkfinder
- xnlinkfinder.dist

---

Error logs: `x86_64-linux`

python314Packages.jupyterhub
<pre>152    jupyterhub/tests/test_shares.py::test_shared_api_list_user_group[users-not-in]
149    jupyterhub/tests/test_shares.py::test_shared_api_list_user_group[groups-a]
149    jupyterhub/tests/test_shares.py::test_shared_api_list_user_group[groups-b]
146    jupyterhub/tests/test_shares.py::test_shared_api_list_user_group[groups-c]
============================= slowest 10 durations =============================
14.86s call     jupyterhub/tests/test_app.py::test_show_config
9.67s call     jupyterhub/tests/test_app.py::test_token_app
5.95s call     jupyterhub/tests/test_app.py::test_help_all
4.11s call     jupyterhub/tests/test_app.py::test_raise_error_on_missing_specified_config
3.57s call     jupyterhub/tests/test_app.py::test_generate_config
2.32s call     jupyterhub/tests/test_roles.py::test_server_token_role
2.24s call     jupyterhub/tests/test_shares.py::test_share_flow_full
1.96s call     jupyterhub/tests/test_shares.py::test_accept_share_page_next_url[True-None-{USER_URL}]
1.78s call     jupyterhub/tests/test_services.py::test_managed_service
1.68s call     jupyterhub/tests/test_app.py::test_revoke_blocked_users
=========================== short test summary info ============================
FAILED jupyterhub/tests/test_app.py::test_show_config - subprocess.TimeoutExpired: Command &#x27;[&#x27;/nix/store/cgk2ykijyaadc1687r0w4psf8p...
=== 1 failed, 351 passed, 14 deselected, 8582 warnings in 117.49s (0:01:57) ====
[E 2026-04-30 07:50:39.639 asyncio base_events:1875] Task was destroyed but it is pending!
    task: &lt;Task cancelling name=&#x27;Task-648&#x27; coro=&lt;PeriodicMetricsCollector._measure_event_loop_interval() running at /build/source/jupyterhub/metrics.py:442&gt; wait_for=&lt;Future finished result=None&gt;&gt;</pre>

weblate
<pre>ERROR weblate/trans/tests/test_widgets.py::WidgetsLanguageRenderTest::test_open_graph - django.db.utils.OperationalError: out of shared memory
ERROR weblate/trans/tests/test_widgets.py::WidgetsComponentRenderTest::test_open_graph - django.db.utils.OperationalError: Problem installing fixture &#x27;/build/source...
ERROR weblate/trans/tests/test_workflowsetting.py::WorkflowSettingsTestCase::test_both - django.db.utils.OperationalError: out of shared memory
ERROR weblate/trans/tests/test_widgets.py::WidgetsComponentRenderTest::test_status_badge - django.db.utils.OperationalError: Problem installing fixture &#x27;/build/source...
ERROR weblate/trans/tests/test_workflowsetting.py::WorkflowSettingsTestCase::test_language - django.db.utils.OperationalError: out of shared memory
ERROR weblate/trans/tests/test_workflowsetting.py::WorkflowSettingsTestCase::test_other - django.db.utils.OperationalError: out of shared memory
ERROR weblate/trans/tests/test_widgets.py::WidgetsComponentRenderTest::test_svg_badge - django.db.utils.OperationalError: Problem installing fixture &#x27;/build/source...
ERROR weblate/trans/tests/test_workflowsetting.py::WorkflowSettingsTestCase::test_project - django.db.utils.OperationalError: out of shared memory
= 491 failed, 6153 passed, 765 skipped, 28 warnings, 66 errors in 324.29s (0:05:24) =
stopping postgresql
waiting for server to shut down....2026-04-30 07:56:50.807 UTC [4281] LOG:  received fast shutdown request
2026-04-30 07:56:50.809 UTC [4281] LOG:  aborting any active transactions
2026-04-30 07:56:50.810 UTC [4281] LOG:  background worker &quot;logical replication launcher&quot; (PID 4287) exited with exit code 1
2026-04-30 07:56:51.570 UTC [4282] LOG:  checkpoint complete: wrote 2060 buffers (12.6%); 0 WAL file(s) added, 0 removed, 33 recycled; write=179.019 s, sync=0.467 s, total=179.778 s; sync files=10358, longest=0.003 s, average=0.001 s; distance=540648 kB, estimate=540648 kB; lsn=0/44A31AD8, redo lsn=0/43029130
2026-04-30 07:56:51.572 UTC [4282] LOG:  shutting down
2026-04-30 07:56:51.573 UTC [4282] LOG:  checkpoint starting: shutdown immediate
..2026-04-30 07:56:53.351 UTC [4282] LOG:  checkpoint complete: wrote 3434 buffers (21.0%); 0 WAL file(s) added, 0 removed, 1 recycled; write=0.053 s, sync=1.717 s, total=1.780 s; sync files=1102, longest=0.004 s, average=0.002 s; distance=26658 kB, estimate=489249 kB; lsn=0/44A31B50, redo lsn=0/44A31B50
2026-04-30 07:56:53.384 UTC [4281] LOG:  database system is shut down
 done
server stopped</pre>
