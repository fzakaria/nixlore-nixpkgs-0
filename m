From: "0xda157" <0xda157@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] playwright-driver: 1.60.0 -> 1.61.0
Date: Sat, 20 Jun 2026 20:40:33 +0000
Message-ID: <533464.c4759929715@nixpkgs.nixlore.dev>
In-Reply-To: <533464@nixpkgs.nixlore.dev>
References: <533464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533464#issuecomment-4759929715
X-GitHub-Login: 0xda157
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 533464`
Commit: [`0ec45d702e7512023251afd4043bed10c16c7437`](https://github.com/NixOS/nixpkgs/commit/0ec45d702e7512023251afd4043bed10c16c7437) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/0ec45d702e7512023251afd4043bed10c16c7437..pull/533464/head))
Merge: [`27729629695c4abcc333ad10d6f46d0d6d9c9aba`](https://github.com/NixOS/nixpkgs/commit/27729629695c4abcc333ad10d6f46d0d6d9c9aba)

Logs: https://github.com/0xda157/nixpkgs-review-gha/actions/runs/27855122781

---
### `x86_64-linux`

  :fast_forward: 3 packages marked as broken and skipped:

- netbox_4_4
- python313Packages.torchrl
- python313Packages.torchrl.dist

  :x: 2 packages failed to build:

- inventree
- inventree.dist

  :white_check_mark: 209 packages built:

- adscan
- adscan.dist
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
- lasuite-drive
- lasuite-drive.dist
- lasuite-meet
- lasuite-meet.dist
- netbox (netbox_4_5)
- netboxPlugins.netbox-attachments (python313Packages.netbox-attachments)
- netboxPlugins.netbox-attachments.dist (python313Packages.netbox-attachments.dist)
- netboxPlugins.netbox-bgp (python313Packages.netbox-bgp)
- netboxPlugins.netbox-bgp.dist (python313Packages.netbox-bgp.dist)
- netboxPlugins.netbox-config-backup
- netboxPlugins.netbox-config-backup.dist
- netboxPlugins.netbox-contract (python313Packages.netbox-contract)
- netboxPlugins.netbox-contract.dist (python313Packages.netbox-contract.dist)
- netboxPlugins.netbox-custom-objects
- netboxPlugins.netbox-custom-objects.dist
- netboxPlugins.netbox-data-flows
- netboxPlugins.netbox-data-flows.dist
- netboxPlugins.netbox-documents (python313Packages.netbox-documents)
- netboxPlugins.netbox-documents.dist (python313Packages.netbox-documents.dist)
- netboxPlugins.netbox-floorplan-plugin (python313Packages.netbox-floorplan-plugin)
- netboxPlugins.netbox-floorplan-plugin.dist (python313Packages.netbox-floorplan-plugin.dist)
- netboxPlugins.netbox-interface-synchronization (python313Packages.netbox-interface-synchronization)
- netboxPlugins.netbox-interface-synchronization.dist (python313Packages.netbox-interface-synchronization.dist)
- netboxPlugins.netbox-inventory
- netboxPlugins.netbox-inventory.dist
- netboxPlugins.netbox-lifecycle
- netboxPlugins.netbox-lifecycle.dist
- netboxPlugins.netbox-lists
- netboxPlugins.netbox-lists.dist
- netboxPlugins.netbox-napalm-plugin (python313Packages.netbox-napalm-plugin)
- netboxPlugins.netbox-napalm-plugin.dist (python313Packages.netbox-napalm-plugin.dist)
- netboxPlugins.netbox-plugin-prometheus-sd (python313Packages.netbox-plugin-prometheus-sd)
- netboxPlugins.netbox-plugin-prometheus-sd.dist (python313Packages.netbox-plugin-prometheus-sd.dist)
- netboxPlugins.netbox-qrcode (python313Packages.netbox-qrcode)
- netboxPlugins.netbox-qrcode.dist (python313Packages.netbox-qrcode.dist)
- netboxPlugins.netbox-reorder-rack (python313Packages.netbox-reorder-rack)
- netboxPlugins.netbox-reorder-rack.dist (python313Packages.netbox-reorder-rack.dist)
- netboxPlugins.netbox-routing (python313Packages.netbox-routing)
- netboxPlugins.netbox-routing.dist (python313Packages.netbox-routing.dist)
- netboxPlugins.netbox-secrets
- netboxPlugins.netbox-secrets.dist
- netboxPlugins.netbox-security
- netboxPlugins.netbox-security.dist
- netboxPlugins.netbox-topology-views (python313Packages.netbox-topology-views)
- netboxPlugins.netbox-topology-views.dist (python313Packages.netbox-topology-views.dist)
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
- python313Packages.reflex.dist
- python313Packages.shiny
- python313Packages.shiny.dist
- python313Packages.strawberry-django
- python313Packages.strawberry-django.dist
- python313Packages.streamlit-folium
- python313Packages.streamlit-folium.dist
- python313Packages.viser
- python313Packages.viser.dist
- python314Packages.batchspawner
- python314Packages.batchspawner.dist
- python314Packages.django-filer
- python314Packages.django-filer.dist
- python314Packages.django-filingcabinet
- python314Packages.django-filingcabinet.dist
- python314Packages.django-polymorphic
- python314Packages.django-polymorphic.dist
- python314Packages.django-rest-polymorphic
- python314Packages.django-rest-polymorphic.dist
- python314Packages.dockerspawner
- python314Packages.dockerspawner.dist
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
- python314Packages.reflex.dist
- python314Packages.shiny
- python314Packages.shiny.dist
- python314Packages.streamlit-folium
- python314Packages.streamlit-folium.dist
- python314Packages.viser
- python314Packages.viser.dist
- pytr
- pytr.dist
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
- weblate
- weblate.dist
- weblate.static
- xnldorker
- xnldorker.dist
- xnlinkfinder
- xnlinkfinder.dist

---

Error logs: `x86_64-linux`

inventree
<pre>  File &quot;/build/source/src/backend/InvenTree/InvenTree/unit_test.py&quot;, line 513, in query
    self.assertLessEqual(dt, max_query_time)
    ^^^^^^^^^^^^^^^
  File &quot;/nix/store/60m4rxhg2fldqaak400c0lry96ijrzqn-python3-3.13.13/lib/python3.13/unittest/case.py&quot;, line 1285, in assertLessEqual
    self.fail(self._formatMessage(msg, standardMsg))
    ^^^^^^^^^^^
  File &quot;/nix/store/60m4rxhg2fldqaak400c0lry96ijrzqn-python3-3.13.13/lib/python3.13/unittest/case.py&quot;, line 732, in fail
    raise self.failureException(msg)
    ^^^^^^^^^^^^^^^
AssertionError: 16.896514892578125 not less than or equal to 15

----------------------------------------------------------------------
Ran 744 tests in 222.257s

FAILED (failures=1)
Destroying test database for alias &#x27;default&#x27;...
Destroying test database for alias &#x27;default&#x27;...
Destroying test database for alias &#x27;default&#x27;...
Destroying test database for alias &#x27;default&#x27;...
Destroying test database for alias &#x27;default&#x27;...</pre>

---
### `aarch64-linux`

  :fast_forward: 3 packages marked as broken and skipped:

- netbox_4_4
- python313Packages.torchrl
- python313Packages.torchrl.dist

  :x: 10 packages failed to build:

- adscan
- adscan.dist
- froide
- froide-govplan
- froide-govplan.dist
- froide.dist
- umap
- umap.dist
- urlwatch
- urlwatch.dist

  :white_check_mark: 201 packages built:

- aider-chat-full
- aider-chat-full.dist
- aider-chat-with-playwright
- aider-chat-with-playwright.dist
- authentik
- changedetection-io
- changedetection-io.dist
- inventree
- inventree.dist
- lacus
- lacus.dist
- lasuite-docs
- lasuite-docs.dist
- lasuite-drive
- lasuite-drive.dist
- lasuite-meet
- lasuite-meet.dist
- netbox (netbox_4_5)
- netboxPlugins.netbox-attachments (python313Packages.netbox-attachments)
- netboxPlugins.netbox-attachments.dist (python313Packages.netbox-attachments.dist)
- netboxPlugins.netbox-bgp (python313Packages.netbox-bgp)
- netboxPlugins.netbox-bgp.dist (python313Packages.netbox-bgp.dist)
- netboxPlugins.netbox-config-backup
- netboxPlugins.netbox-config-backup.dist
- netboxPlugins.netbox-contract (python313Packages.netbox-contract)
- netboxPlugins.netbox-contract.dist (python313Packages.netbox-contract.dist)
- netboxPlugins.netbox-custom-objects
- netboxPlugins.netbox-custom-objects.dist
- netboxPlugins.netbox-data-flows
- netboxPlugins.netbox-data-flows.dist
- netboxPlugins.netbox-documents (python313Packages.netbox-documents)
- netboxPlugins.netbox-documents.dist (python313Packages.netbox-documents.dist)
- netboxPlugins.netbox-floorplan-plugin (python313Packages.netbox-floorplan-plugin)
- netboxPlugins.netbox-floorplan-plugin.dist (python313Packages.netbox-floorplan-plugin.dist)
- netboxPlugins.netbox-interface-synchronization (python313Packages.netbox-interface-synchronization)
- netboxPlugins.netbox-interface-synchronization.dist (python313Packages.netbox-interface-synchronization.dist)
- netboxPlugins.netbox-inventory
- netboxPlugins.netbox-inventory.dist
- netboxPlugins.netbox-lifecycle
- netboxPlugins.netbox-lifecycle.dist
- netboxPlugins.netbox-lists
- netboxPlugins.netbox-lists.dist
- netboxPlugins.netbox-napalm-plugin (python313Packages.netbox-napalm-plugin)
- netboxPlugins.netbox-napalm-plugin.dist (python313Packages.netbox-napalm-plugin.dist)
- netboxPlugins.netbox-plugin-prometheus-sd (python313Packages.netbox-plugin-prometheus-sd)
- netboxPlugins.netbox-plugin-prometheus-sd.dist (python313Packages.netbox-plugin-prometheus-sd.dist)
- netboxPlugins.netbox-qrcode (python313Packages.netbox-qrcode)
- netboxPlugins.netbox-qrcode.dist (python313Packages.netbox-qrcode.dist)
- netboxPlugins.netbox-reorder-rack (python313Packages.netbox-reorder-rack)
- netboxPlugins.netbox-reorder-rack.dist (python313Packages.netbox-reorder-rack.dist)
- netboxPlugins.netbox-routing (python313Packages.netbox-routing)
- netboxPlugins.netbox-routing.dist (python313Packages.netbox-routing.dist)
- netboxPlugins.netbox-secrets
- netboxPlugins.netbox-secrets.dist
- netboxPlugins.netbox-security
- netboxPlugins.netbox-security.dist
- netboxPlugins.netbox-topology-views (python313Packages.netbox-topology-views)
- netboxPlugins.netbox-topology-views.dist (python313Packages.netbox-topology-views.dist)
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
- python313Packages.reflex.dist
- python313Packages.shiny
- python313Packages.shiny.dist
- python313Packages.strawberry-django
- python313Packages.strawberry-django.dist
- python313Packages.streamlit-folium
- python313Packages.streamlit-folium.dist
- python313Packages.viser
- python313Packages.viser.dist
- python314Packages.batchspawner
- python314Packages.batchspawner.dist
- python314Packages.django-filer
- python314Packages.django-filer.dist
- python314Packages.django-filingcabinet
- python314Packages.django-filingcabinet.dist
- python314Packages.django-polymorphic
- python314Packages.django-polymorphic.dist
- python314Packages.django-rest-polymorphic
- python314Packages.django-rest-polymorphic.dist
- python314Packages.dockerspawner
- python314Packages.dockerspawner.dist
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
- python314Packages.reflex.dist
- python314Packages.shiny
- python314Packages.shiny.dist
- python314Packages.streamlit-folium
- python314Packages.streamlit-folium.dist
- python314Packages.viser
- python314Packages.viser.dist
- pytr
- pytr.dist
- shot-scraper
- shot-scraper.dist
- tandoor-recipes
- theharvester
- theharvester.dist
- wapiti
- wapiti.dist
- weblate
- weblate.dist
- weblate.static
- xnldorker
- xnldorker.dist
- xnlinkfinder
- xnlinkfinder.dist

---
### `x86_64-darwin` (sandbox = true)

  :fast_forward: 1 package marked as broken and skipped:

- netbox_4_4

  :x: 4 packages failed to build:

- urlwatch
- urlwatch.dist
- wapiti
- wapiti.dist

  :white_check_mark: 126 packages built:

- changedetection-io
- changedetection-io.dist
- netbox (netbox_4_5)
- netboxPlugins.netbox-bgp (python313Packages.netbox-bgp)
- netboxPlugins.netbox-bgp.dist (python313Packages.netbox-bgp.dist)
- netboxPlugins.netbox-custom-objects
- netboxPlugins.netbox-custom-objects.dist
- netboxPlugins.netbox-data-flows
- netboxPlugins.netbox-data-flows.dist
- netboxPlugins.netbox-floorplan-plugin (python313Packages.netbox-floorplan-plugin)
- netboxPlugins.netbox-floorplan-plugin.dist (python313Packages.netbox-floorplan-plugin.dist)
- netboxPlugins.netbox-inventory
- netboxPlugins.netbox-inventory.dist
- netboxPlugins.netbox-lifecycle
- netboxPlugins.netbox-lifecycle.dist
- netboxPlugins.netbox-lists
- netboxPlugins.netbox-lists.dist
- netboxPlugins.netbox-plugin-prometheus-sd (python313Packages.netbox-plugin-prometheus-sd)
- netboxPlugins.netbox-plugin-prometheus-sd.dist (python313Packages.netbox-plugin-prometheus-sd.dist)
- netboxPlugins.netbox-reorder-rack (python313Packages.netbox-reorder-rack)
- netboxPlugins.netbox-reorder-rack.dist (python313Packages.netbox-reorder-rack.dist)
- netboxPlugins.netbox-routing (python313Packages.netbox-routing)
- netboxPlugins.netbox-routing.dist (python313Packages.netbox-routing.dist)
- netboxPlugins.netbox-secrets
- netboxPlugins.netbox-secrets.dist
- netboxPlugins.netbox-security
- netboxPlugins.netbox-security.dist
- paperless-ngx
- paperless-ngx.dist
- playwright (playwright-driver)
- playwright-mcp
- playwright-test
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
- python313Packages.jupyterhub
- python313Packages.jupyterhub-ldapauthenticator
- python313Packages.jupyterhub-ldapauthenticator.dist
- python313Packages.jupyterhub-systemdspawner
- python313Packages.jupyterhub-systemdspawner.dist
- python313Packages.jupyterhub-tmpauthenticator
- python313Packages.jupyterhub-tmpauthenticator.dist
- python313Packages.jupyterhub.dist
- python313Packages.mkdocs-swagger-ui-tag
- python313Packages.mkdocs-swagger-ui-tag.dist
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
- python313Packages.strawberry-django
- python313Packages.strawberry-django.dist
- python314Packages.batchspawner
- python314Packages.batchspawner.dist
- python314Packages.django-filer
- python314Packages.django-filer.dist
- python314Packages.django-filingcabinet
- python314Packages.django-filingcabinet.dist
- python314Packages.django-polymorphic
- python314Packages.django-polymorphic.dist
- python314Packages.django-rest-polymorphic
- python314Packages.django-rest-polymorphic.dist
- python314Packages.dockerspawner
- python314Packages.dockerspawner.dist
- python314Packages.drf-spectacular
- python314Packages.drf-spectacular.dist
- python314Packages.drf-standardized-errors
- python314Packages.drf-standardized-errors.dist
- python314Packages.jupyterhub
- python314Packages.jupyterhub-ldapauthenticator
- python314Packages.jupyterhub-ldapauthenticator.dist
- python314Packages.jupyterhub-systemdspawner
- python314Packages.jupyterhub-systemdspawner.dist
- python314Packages.jupyterhub-tmpauthenticator
- python314Packages.jupyterhub-tmpauthenticator.dist
- python314Packages.jupyterhub.dist
- python314Packages.mkdocs-swagger-ui-tag
- python314Packages.mkdocs-swagger-ui-tag.dist
- python314Packages.netbox-bgp
- python314Packages.netbox-bgp.dist
- python314Packages.netbox-plugin-prometheus-sd
- python314Packages.netbox-plugin-prometheus-sd.dist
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
- pytr
- pytr.dist
- shot-scraper
- shot-scraper.dist
- xnldorker
- xnldorker.dist
- xnlinkfinder
- xnlinkfinder.dist

---

Error logs: `x86_64-darwin`

wapiti
<pre>../../../store/88nzyib71290zkqjc0nbaivljskvfqvw-python3.13-mitmproxy-12.2.3/lib/python3.13/site-packages/mitmproxy/flowfilter.py:642
  /nix/store/88nzyib71290zkqjc0nbaivljskvfqvw-python3.13-mitmproxy-12.2.3/lib/python3.13/site-packages/mitmproxy/flowfilter.py:642: PyparsingDeprecationWarning: &#x27;setParseAction&#x27; deprecated - use &#x27;set_parse_action&#x27;
    return expr.setParseAction(lambda x: FAnd(x) if len(x) != 1 else x)

../../../store/88nzyib71290zkqjc0nbaivljskvfqvw-python3.13-mitmproxy-12.2.3/lib/python3.13/site-packages/mitmproxy/flowfilter.py:664
  /nix/store/88nzyib71290zkqjc0nbaivljskvfqvw-python3.13-mitmproxy-12.2.3/lib/python3.13/site-packages/mitmproxy/flowfilter.py:664: PyparsingDeprecationWarning: &#x27;parseString&#x27; deprecated - use &#x27;parse_string&#x27;
    flt = bnf.parseString(s, parseAll=True)[0]

../../../store/jkqikc44g2br20n7hx2r5xy95qfqn9ci-python3.13-pyparsing-3.3.2/lib/python3.13/site-packages/pyparsing/util.py:466
  /nix/store/jkqikc44g2br20n7hx2r5xy95qfqn9ci-python3.13-pyparsing-3.3.2/lib/python3.13/site-packages/pyparsing/util.py:466: PyparsingDeprecationWarning: &#x27;parseAll&#x27; argument is deprecated, use &#x27;parse_all&#x27;
    return fn(self, *args, **kwargs)

../../../store/88nzyib71290zkqjc0nbaivljskvfqvw-python3.13-mitmproxy-12.2.3/lib/python3.13/site-packages/mitmproxy/command_lexer.py:24
  /nix/store/88nzyib71290zkqjc0nbaivljskvfqvw-python3.13-mitmproxy-12.2.3/lib/python3.13/site-packages/mitmproxy/command_lexer.py:24: PyparsingDeprecationWarning: &#x27;leaveWhitespace&#x27; deprecated - use &#x27;leave_whitespace&#x27;
    ).leaveWhitespace()

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/web/test_explorer.py::test_explorer_for_non_existing_files - AssertionError: assert set() == {&#x27;http://127....0/target.php&#x27;}
========= 1 failed, 453 passed, 139 deselected, 40 warnings in 47.74s ==========</pre>

---
### `aarch64-darwin` (sandbox = true)

  :fast_forward: 1 package marked as broken and skipped:

- netbox_4_4

  :white_check_mark: 167 packages built:

- aider-chat-with-playwright
- aider-chat-with-playwright.dist
- changedetection-io
- changedetection-io.dist
- froide-govplan
- froide-govplan.dist
- lacus
- lacus.dist
- netbox (netbox_4_5)
- netboxPlugins.netbox-bgp (python313Packages.netbox-bgp)
- netboxPlugins.netbox-bgp.dist (python313Packages.netbox-bgp.dist)
- netboxPlugins.netbox-custom-objects
- netboxPlugins.netbox-custom-objects.dist
- netboxPlugins.netbox-data-flows
- netboxPlugins.netbox-data-flows.dist
- netboxPlugins.netbox-documents (python313Packages.netbox-documents)
- netboxPlugins.netbox-documents.dist (python313Packages.netbox-documents.dist)
- netboxPlugins.netbox-floorplan-plugin (python313Packages.netbox-floorplan-plugin)
- netboxPlugins.netbox-floorplan-plugin.dist (python313Packages.netbox-floorplan-plugin.dist)
- netboxPlugins.netbox-inventory
- netboxPlugins.netbox-inventory.dist
- netboxPlugins.netbox-lifecycle
- netboxPlugins.netbox-lifecycle.dist
- netboxPlugins.netbox-lists
- netboxPlugins.netbox-lists.dist
- netboxPlugins.netbox-plugin-prometheus-sd (python313Packages.netbox-plugin-prometheus-sd)
- netboxPlugins.netbox-plugin-prometheus-sd.dist (python313Packages.netbox-plugin-prometheus-sd.dist)
- netboxPlugins.netbox-reorder-rack (python313Packages.netbox-reorder-rack)
- netboxPlugins.netbox-reorder-rack.dist (python313Packages.netbox-reorder-rack.dist)
- netboxPlugins.netbox-routing (python313Packages.netbox-routing)
- netboxPlugins.netbox-routing.dist (python313Packages.netbox-routing.dist)
- netboxPlugins.netbox-secrets
- netboxPlugins.netbox-secrets.dist
- netboxPlugins.netbox-security
- netboxPlugins.netbox-security.dist
- paperless-ngx
- paperless-ngx.dist
- playwright (playwright-driver)
- playwright-mcp
- playwright-test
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
- python313Packages.reflex.dist
- python313Packages.shiny
- python313Packages.shiny.dist
- python313Packages.strawberry-django
- python313Packages.strawberry-django.dist
- python313Packages.streamlit-folium
- python313Packages.streamlit-folium.dist
- python313Packages.viser
- python313Packages.viser.dist
- python314Packages.batchspawner
- python314Packages.batchspawner.dist
- python314Packages.django-filer
- python314Packages.django-filer.dist
- python314Packages.django-filingcabinet
- python314Packages.django-filingcabinet.dist
- python314Packages.django-polymorphic
- python314Packages.django-polymorphic.dist
- python314Packages.django-rest-polymorphic
- python314Packages.django-rest-polymorphic.dist
- python314Packages.dockerspawner
- python314Packages.dockerspawner.dist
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
- python314Packages.netbox-plugin-prometheus-sd
- python314Packages.netbox-plugin-prometheus-sd.dist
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
- python314Packages.reflex.dist
- python314Packages.shiny
- python314Packages.shiny.dist
- python314Packages.streamlit-folium
- python314Packages.streamlit-folium.dist
- python314Packages.viser
- python314Packages.viser.dist
- pytr
- pytr.dist
- shot-scraper
- shot-scraper.dist
- tandoor-recipes
- theharvester
- theharvester.dist
- urlwatch
- urlwatch.dist
- wapiti
- wapiti.dist
- xnldorker
- xnldorker.dist
- xnlinkfinder
- xnlinkfinder.dist
