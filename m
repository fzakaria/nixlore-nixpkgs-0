From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] python3Packages.django_6: 6.0.8 -> 6.1
Date: Sat, 26 Sep 2026 13:50:00 +0000
Message-ID: <550626.c5846794204@nixpkgs.nixlore.dev>
In-Reply-To: <550626@nixpkgs.nixlore.dev>
References: <550626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550626#issuecomment-5846794204
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 550626`
Commit: `4b13aba6766df549a2d953c67b03beb576ceb5d9`

---
### `x86_64-linux`

  ⏩ 2 packages marked as broken and skipped:

- python313Packages.django-fsm
- python314Packages.django-fsm

  ❌ 5 packages failed to build:

- python313Packages.pysfcgal
- python313Packages.swh-web-client
- python313Packages.swh-scanner
- python314Packages.pysfcgal
- weblate

  ✅ 209 packages built:

- healthchecks
- ansible-doctor
- glitchtip
- inventree
- linkding
- authentik
- lasuite-docs
- lasuite-meet
- mailmanPackages.postorius
- mailmanPackages.hyperkitty
- froide
- froide-govplan
- mailman-web (mailmanPackages.web)
- lasuite-drive
- netbox (netbox_4_6)
- netboxPlugins.netbox-attachments
- netboxPlugins.netbox-floorplan-plugin
- netboxPlugins.netbox-fms
- netboxPlugins.netbox-interface-synchronization
- netboxPlugins.netbox-inventory
- netboxPlugins.netbox-lifecycle
- netboxPlugins.netbox-lists
- netboxPlugins.netbox-peering-manager
- netboxPlugins.netbox-plugin-prometheus-sd
- netboxPlugins.netbox-qrcode
- netboxPlugins.netbox-reorder-rack
- netboxPlugins.netbox-routing
- netboxPlugins.netbox-secrets
- netboxPlugins.netbox-security
- netboxPlugins.netbox-topology-views
- netboxPlugins.netbox-wdm
- netboxPlugins.netbox-napalm-plugin
- netboxPlugins.netbox-custom-objects
- netboxPlugins.netbox-contract
- pdfding
- netboxPlugins.netbox-config-backup
- netboxPlugins.netbox-data-flows
- netboxPlugins.netbox-bgp
- netboxPlugins.netbox-documents
- python313Packages.deal
- python313Packages.dj-rest-auth
- python313Packages.django-cms
- python313Packages.django-allauth
- python313Packages.django-debug-toolbar
- python313Packages.django-dynamic-preferences
- python313Packages.django-countries
- python313Packages.django-filter
- python313Packages.django-flags
- python313Packages.django-formtools
- python313Packages.django-cachalot
- python313Packages.django-guardian
- python313Packages.django-i18nfield
- peering-manager
- python313Packages.django-graphiql-debug-toolbar
- pretix
- python313Packages.django-mailman3
- pretalx
- python313Packages.django-celery-beat
- python313Packages.django-ninja-cursor-pagination
- python313Packages.django-modelcluster
- python313Packages.django-oauth-toolkit
- python313Packages.django-payments
- python313Packages.django-phonenumber-field
- python313Packages.django-postgresql-netfields
- python313Packages.django-otp-webauthn
- python313Packages.django-lasuite
- python313Packages.django-rest-auth
- python313Packages.django-rest-knox
- python313Packages.django-rest-registration
- python313Packages.django-pydantic-field
- python313Packages.django-tables2
- python313Packages.django-taggit
- python313Packages.django-timezone-field
- python313Packages.django-structlog
- python313Packages.django_6
- python313Packages.django_6_0
- python313Packages.django-rest-polymorphic
- python313Packages.djangocms-alias
- python313Packages.djangorestframework
- python313Packages.django-two-factor-auth
- python313Packages.djangorestframework-camel-case
- python313Packages.djangocms-text-ckeditor
- python313Packages.djangorestframework-csv
- python313Packages.djangorestframework-api-key
- python313Packages.djangorestframework-guardian
- python313Packages.djangorestframework-jsonp
- python313Packages.djangorestframework-simplejwt
- python313Packages.djangorestframework-recursive
- python313Packages.djangorestframework_3_17
- python313Packages.djangorestframework-dataclasses
- python313Packages.django-filingcabinet
- python313Packages.drf-flex-fields
- python313Packages.drf-jwt
- python313Packages.drf-nested-routers
- python313Packages.djoser
- python313Packages.drf-orjson-renderer
- python313Packages.drf-pydantic
- python313Packages.drf-ujson2
- python313Packages.drf-writable-nested
- python313Packages.drf-yasg
- python313Packages.drf-standardized-errors
- python313Packages.graphene-django
- python313Packages.drf-spectacular
- python313Packages.icontract
- python313Packages.mozilla-django-oidc
- python313Packages.nested-multipart-parser
- python313Packages.permissionedforms
- python313Packages.pylddwrap
- python313Packages.pylint-django
- python313Packages.modelsearch
- python313Packages.rules
- python313Packages.dynaconf
- python313Packages.strawberry-graphql-django
- python313Packages.drf-extra-fields
- python313Packages.vaa
- python313Packages.swh-auth
- python313Packages.wagtail-factories
- python313Packages.wagtail
- python313Packages.django-login-required-middleware
- python314Packages.django-allauth
- python314Packages.django-cachalot
- python313Packages.wagtail-modeladmin
- python313Packages.wagtail-localize
- python314Packages.django-celery-beat
- python314Packages.django-debug-toolbar
- python314Packages.django-dynamic-preferences
- python314Packages.django-filingcabinet
- python314Packages.django-filter
- python314Packages.django-flags
- python314Packages.django-formtools
- python314Packages.django-countries
- python314Packages.django-guardian
- python314Packages.django-i18nfield
- python314Packages.django-graphiql-debug-toolbar
- python314Packages.django-login-required-middleware
- python314Packages.django-mailman3
- python313Packages.django-ninja
- python314Packages.django-mcp-server
- python314Packages.django-ninja
- python314Packages.deal
- python314Packages.django-ninja-cursor-pagination
- python314Packages.django-otp-webauthn
- python314Packages.django-oauth-toolkit
- python314Packages.django-payments
- python314Packages.django-phonenumber-field
- python314Packages.django-pydantic-field
- python314Packages.django-postgresql-netfields
- python314Packages.dj-rest-auth
- python314Packages.django-rest-knox
- python314Packages.django-rest-auth
- python314Packages.django-rest-registration
- python314Packages.django-tables2
- python314Packages.django-taggit
- python314Packages.django-timezone-field
- python314Packages.django-cms
- python314Packages.django_6
- python314Packages.django-two-factor-auth
- python314Packages.django_6_0
- python314Packages.djangocms-text-ckeditor
- python314Packages.djangocms-alias
- python314Packages.djangorestframework-api-key
- python314Packages.djangorestframework-camel-case
- python314Packages.djangorestframework-csv
- python314Packages.djangorestframework-dataclasses
- python314Packages.djangorestframework-guardian
- python314Packages.djangorestframework-jsonp
- python314Packages.djangorestframework-recursive
- python314Packages.djangorestframework-simplejwt
- python314Packages.django-modelcluster
- python314Packages.djangorestframework
- python314Packages.djangorestframework_3_17
- python314Packages.drf-flex-fields
- python314Packages.drf-jwt
- python314Packages.drf-nested-routers
- python314Packages.drf-orjson-renderer
- python314Packages.drf-pydantic
- python314Packages.drf-spectacular
- python314Packages.drf-standardized-errors
- python314Packages.drf-ujson2
- python314Packages.drf-writable-nested
- python314Packages.djoser
- python314Packages.django-rest-polymorphic
- python314Packages.drf-yasg
- python313Packages.django-mcp-server
- python314Packages.dynaconf
- python314Packages.mozilla-django-oidc
- python314Packages.nested-multipart-parser
- python314Packages.icontract
- python314Packages.permissionedforms
- python314Packages.drf-extra-fields
- python314Packages.pylddwrap
- python314Packages.rules
- python314Packages.graphene-django
- python314Packages.strawberry-graphql-django
- python314Packages.pylint-django
- python314Packages.vaa
- python314Packages.django-lasuite
- python314Packages.modelsearch
- python314Packages.swh-web-client
- python314Packages.wagtail-factories
- python314Packages.wagtail
- python314Packages.swh-auth
- python314Packages.swh-scanner
- python314Packages.wagtail-localize
- python314Packages.wagtail-modeladmin
- python314Packages.django-structlog
- paperless-ngx
- swh
- tandoor-recipes

---

python313Packages.swh-web-client
<pre>no Makefile or custom installCheckPhase, doing nothing
Running phase: pythonCatchConflictsPhase
Running phase: pythonRemoveBinBytecodePhase
Running phase: pythonImportsCheckPhase
Executing pythonImportsCheckPhase
Check whether the following modules can be imported: swh.web.client
Running phase: pythonMetadataCheckPhase
Executing pythonMetadataCheckPhase
Running phase: pytestCheckPhase
Executing pytestCheckPhase
pytest flags: -m pytest
============================= test session starts ==============================
platform linux -- Python 3.13.15, pytest-9.1.1, pluggy-1.6.0
rootdir: /build/source
configfile: pyproject.toml
plugins: mock-3.15.1, requests-mock-1.12.1, anyio-4.14.2, swh.core-4.6.2, hypothesis-6.156.1
collected 95 items

swh/web/client/tests/test_cli.py ...                                     [  3%]
swh/web/client/tests/test_web_api_client.py ............</pre>

weblate
<pre>    warnings.warn(
    ~~~~~~~~~~~~~^
        &quot;Setting ModelAdmin.list_select_related to True is deprecated. &quot;
        ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
    ...&lt;2 lines&gt;...
        skip_file_prefixes=django_file_prefixes(),
        ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
    )
    ^
django.utils.deprecation.RemovedInDjango70Warning: Setting ModelAdmin.list_select_related to True is deprecated. Use False or a list or tuple of fields to fetch instead.
stopping postgresql
waiting for server to shut down....2026-09-26 12:59:45.862 UTC [3787] LOG:  received fast shutdown request
2026-09-26 12:59:45.865 UTC [3787] LOG:  aborting any active transactions
2026-09-26 12:59:45.867 UTC [3787] LOG:  background worker &quot;logical replication launcher&quot; (PID 3796) exited with exit code 1
2026-09-26 12:59:45.868 UTC [3791] LOG:  shutting down
2026-09-26 12:59:45.871 UTC [3791] LOG:  checkpoint starting: shutdown immediate
.2026-09-26 12:59:47.517 UTC [3791] LOG:  checkpoint complete: wrote 1635 buffers (10.0%), wrote 3 SLRU buffers; 0 WAL file(s) added, 0 removed, 1 recycled; write=0.028 s, sync=1.593 s, total=1.650 s; sync files=1131, longest=0.010 s, average=0.002 s; distance=11258 kB, estimate=11258 kB; lsn=0/2264870, redo lsn=0/2264870
2026-09-26 12:59:47.542 UTC [3787] LOG:  database system is shut down
 done
server stopped</pre>
