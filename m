From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] playwright: 1.57.0 -> 1.58.2
Date: Sun, 15 Mar 2026 12:50:38 +0000
Message-ID: <498142.c4062928310@nixpkgs.nixlore.dev>
In-Reply-To: <498142@nixpkgs.nixlore.dev>
References: <498142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498142#issuecomment-4062928310
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 498142`
Commit: `0e0b016d5f116d69eefac43080e84868d6279873`

---
### `x86_64-linux`

  :fast_forward: 2 packages marked as broken and skipped:

- netbox_4_2
- netbox_4_3

  :x: 9 packages failed to build:

- inventree
- inventree.dist
- python313Packages.dockerspawner
- python313Packages.dockerspawner.dist
- python314Packages.dockerspawner
- python314Packages.dockerspawner.dist
- weblate
- weblate.dist
- weblate.static

  :white_check_mark: 180 packages built:

- aider-chat-full
- aider-chat-full.dist
- aider-chat-with-playwright
- aider-chat-with-playwright.dist
- authentik
- changedetection-io
- changedetection-io.dist
- froide
- froide-govplan
- froide-govplan.dist
- froide.dist
- lacus
- lacus.dist
- lasuite-docs
- lasuite-docs.dist
- lasuite-meet
- lasuite-meet.dist
- linkwarden
- netbox (netbox_4_4)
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
- python313Packages.torchrl
- python313Packages.torchrl.dist
- python314Packages.batchspawner
- python314Packages.batchspawner.dist
- python314Packages.django-filer
- python314Packages.django-filer.dist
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
- python314Packages.jupyterhub
- python314Packages.jupyterhub-ldapauthenticator
- python314Packages.jupyterhub-ldapauthenticator.dist
- python314Packages.jupyterhub-systemdspawner
- python314Packages.jupyterhub-systemdspawner.dist
- python314Packages.jupyterhub-tmpauthenticator
- python314Packages.jupyterhub-tmpauthenticator.dist
- python314Packages.jupyterhub.dist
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
- python314Packages.oauthenticator
- python314Packages.oauthenticator.dist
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

---

Error logs: `x86_64-linux`

weblate
<pre>ERROR weblate/trans/tests/test_widgets.py::WidgetsComponentRenderTest::test_multi_auto - django.db.utils.OperationalError: out of shared memory
ERROR weblate/trans/tests/test_widgets.py::WidgetsLanguageRedirectRenderTest::test_multi_auto - django.db.utils.OperationalError: Problem installing fixture &#x27;/build/source...
ERROR weblate/trans/tests/test_widgets.py::WidgetsComponentRenderTest::test_multi_blue - django.db.utils.OperationalError: out of shared memory
ERROR weblate/trans/tests/test_widgets.py::WidgetsLanguageRedirectRenderTest::test_multi_blue - django.db.utils.OperationalError: Problem installing fixture &#x27;/build/source...
ERROR weblate/trans/tests/test_widgets.py::WidgetsLanguageRedirectRenderTest::test_multi_green - django.db.utils.OperationalError: Problem installing fixture &#x27;/build/source...
ERROR weblate/trans/tests/test_widgets.py::WidgetsLanguageRedirectRenderTest::test_multi_red - django.db.utils.OperationalError: Problem installing fixture &#x27;/build/source...
ERROR weblate/trans/tests/test_widgets.py::WidgetsLanguageRedirectRenderTest::test_open_graph - django.db.utils.OperationalError: Problem installing fixture &#x27;/build/source...
ERROR weblate/trans/tests/test_widgets.py::WidgetsLanguageRedirectRenderTest::test_status_badge - django.db.utils.OperationalError: Problem installing fixture &#x27;/build/source...
ERROR weblate/trans/tests/test_widgets.py::WidgetsLanguageRedirectRenderTest::test_svg_badge - django.db.utils.OperationalError: Problem installing fixture &#x27;/build/source...
= 271 failed, 5494 passed, 627 skipped, 27 warnings, 64 errors in 231.16s (0:03:51) =
stopping postgresql
waiting for server to shut down....2026-03-15 12:15:48.009 UTC [4170] LOG:  received fast shutdown request
2026-03-15 12:15:48.011 UTC [4170] LOG:  aborting any active transactions
2026-03-15 12:15:48.012 UTC [4170] LOG:  background worker &quot;logical replication launcher&quot; (PID 4176) exited with exit code 1
2026-03-15 12:15:48.018 UTC [4171] LOG:  shutting down
2026-03-15 12:15:48.020 UTC [4171] LOG:  checkpoint starting: shutdown immediate
..2026-03-15 12:15:50.776 UTC [4171] LOG:  checkpoint complete: wrote 3658 buffers (22.3%); 0 WAL file(s) added, 0 removed, 32 recycled; write=0.056 s, sync=2.368 s, total=2.758 s; sync files=7368, longest=0.009 s, average=0.001 s; distance=524751 kB, estimate=534632 kB; lsn=0/4208D320, redo lsn=0/4208D320
2026-03-15 12:15:50.805 UTC [4170] LOG:  database system is shut down
 done
server stopped</pre>
