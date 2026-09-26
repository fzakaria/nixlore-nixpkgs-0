From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] python3Packages.django_6: 6.0.8 -> 6.1
Date: Sat, 26 Sep 2026 10:05:23 +0000
Message-ID: <550626.c5845331907@nixpkgs.nixlore.dev>
In-Reply-To: <550626@nixpkgs.nixlore.dev>
References: <550626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550626#issuecomment-5845331907
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 550626`
Commit: `aa953fe84c85f3d7a5fe935946377e87e524edde`

---
### `x86_64-linux`

  ⏩ 2 packages marked as broken and skipped:

- python313Packages.django-fsm
- python314Packages.django-fsm

  ❌ 42 packages failed to build:

- inventree
- lasuite-docs
- froide
- froide-govplan
- authentik
- lasuite-meet
- lasuite-drive
- netbox (netbox_4_6)
- netboxPlugins.netbox-attachments
- netboxPlugins.netbox-floorplan-plugin
- netboxPlugins.netbox-interface-synchronization
- netboxPlugins.netbox-inventory
- netboxPlugins.netbox-lifecycle
- netboxPlugins.netbox-lists
- netboxPlugins.netbox-fms
- netboxPlugins.netbox-peering-manager
- netboxPlugins.netbox-plugin-prometheus-sd
- netboxPlugins.netbox-qrcode
- netboxPlugins.netbox-reorder-rack
- netboxPlugins.netbox-routing
- netboxPlugins.netbox-secrets
- netboxPlugins.netbox-security
- netboxPlugins.netbox-topology-views
- netboxPlugins.netbox-wdm
- netboxPlugins.netbox-bgp
- netboxPlugins.netbox-napalm-plugin
- netboxPlugins.netbox-config-backup
- netboxPlugins.netbox-custom-objects
- netboxPlugins.netbox-data-flows
- netboxPlugins.netbox-contract
- netboxPlugins.netbox-documents
- peering-manager
- pretalx
- python313Packages.drf-spectacular
- python313Packages.drf-standardized-errors
- python313Packages.pysfcgal
- python314Packages.drf-spectacular
- python314Packages.drf-standardized-errors
- python314Packages.pysfcgal
- paperless-ngx
- tandoor-recipes
- weblate

  ✅ 172 packages built:

- ansible-doctor
- healthchecks
- glitchtip
- linkding
- mailmanPackages.hyperkitty
- mailman-web (mailmanPackages.web)
- mailmanPackages.postorius
- pdfding
- python313Packages.deal
- python313Packages.dj-rest-auth
- python313Packages.django-cms
- python313Packages.django-debug-toolbar
- python313Packages.django-dynamic-preferences
- python313Packages.django-allauth
- python313Packages.django-filter
- python313Packages.django-flags
- python313Packages.django-formtools
- python313Packages.django-cachalot
- python313Packages.django-guardian
- python313Packages.django-countries
- python313Packages.django-graphiql-debug-toolbar
- python313Packages.django-login-required-middleware
- python313Packages.django-mailman3
- python313Packages.django-i18nfield
- python313Packages.django-modelcluster
- python313Packages.django-ninja
- python313Packages.django-ninja-cursor-pagination
- python313Packages.django-oauth-toolkit
- python313Packages.django-mcp-server
- python313Packages.django-payments
- python313Packages.django-phonenumber-field
- python313Packages.django-postgresql-netfields
- python313Packages.django-otp-webauthn
- python313Packages.django-rest-auth
- python313Packages.django-rest-knox
- python313Packages.django-pydantic-field
- python313Packages.django-rest-registration
- pretix
- python313Packages.django-rest-polymorphic
- python313Packages.django-timezone-field
- python313Packages.django-lasuite
- python313Packages.django-two-factor-auth
- python313Packages.django-filingcabinet
- python313Packages.djangocms-alias
- python313Packages.djangocms-text-ckeditor
- python313Packages.djangorestframework
- python313Packages.django_6
- python313Packages.django_6_0
- python313Packages.djangorestframework-api-key
- python313Packages.djangorestframework-csv
- python313Packages.djangorestframework-dataclasses
- python313Packages.djangorestframework-guardian
- python313Packages.djangorestframework-jsonp
- python313Packages.djangorestframework-recursive
- python313Packages.djangorestframework-simplejwt
- python313Packages.djangorestframework_3_17
- python313Packages.djoser
- python313Packages.drf-flex-fields
- python313Packages.djangorestframework-camel-case
- python313Packages.drf-jwt
- python313Packages.drf-orjson-renderer
- python313Packages.drf-nested-routers
- python313Packages.drf-pydantic
- python313Packages.drf-ujson2
- python313Packages.drf-writable-nested
- python313Packages.drf-yasg
- python313Packages.graphene-django
- python313Packages.drf-extra-fields
- python313Packages.django-celery-beat
- python313Packages.mozilla-django-oidc
- python313Packages.nested-multipart-parser
- python313Packages.permissionedforms
- python313Packages.dynaconf
- python313Packages.modelsearch
- python313Packages.icontract
- python313Packages.rules
- python313Packages.pylddwrap
- python313Packages.django-structlog
- python313Packages.pylint-django
- python313Packages.vaa
- python313Packages.swh-auth
- python313Packages.swh-web-client
- python313Packages.swh-scanner
- python313Packages.wagtail
- python313Packages.wagtail-localize
- python313Packages.django-tables2
- python314Packages.django-allauth
- python313Packages.wagtail-modeladmin
- python313Packages.wagtail-factories
- python314Packages.django-cachalot
- python314Packages.dj-rest-auth
- python314Packages.django-debug-toolbar
- python313Packages.django-taggit
- python314Packages.django-dynamic-preferences
- python314Packages.django-filter
- python314Packages.django-flags
- python314Packages.django-formtools
- python314Packages.django-cms
- python314Packages.django-guardian
- python313Packages.strawberry-graphql-django
- python314Packages.django-i18nfield
- python314Packages.django-login-required-middleware
- python314Packages.django-filingcabinet
- python314Packages.deal
- python314Packages.django-modelcluster
- python314Packages.django-ninja
- python314Packages.django-ninja-cursor-pagination
- python314Packages.django-countries
- python314Packages.django-mailman3
- python314Packages.django-mcp-server
- python314Packages.django-oauth-toolkit
- python314Packages.django-postgresql-netfields
- python314Packages.django-phonenumber-field
- python314Packages.django-rest-auth
- python314Packages.django-pydantic-field
- python314Packages.django-payments
- python314Packages.django-rest-knox
- python314Packages.django-structlog
- python314Packages.django-rest-registration
- python314Packages.django-tables2
- python314Packages.django-taggit
- python314Packages.django-timezone-field
- python314Packages.django_6
- python314Packages.django-two-factor-auth
- python314Packages.django_6_0
- python314Packages.djangocms-alias
- python314Packages.djangorestframework
- python314Packages.django-graphiql-debug-toolbar
- python314Packages.djangorestframework-camel-case
- python314Packages.djangocms-text-ckeditor
- python314Packages.djangorestframework-dataclasses
- python314Packages.djangorestframework-csv
- python314Packages.djangorestframework-jsonp
- python314Packages.djangorestframework-guardian
- python314Packages.djangorestframework-simplejwt
- python314Packages.djangorestframework-recursive
- python314Packages.djangorestframework_3_17
- python314Packages.django-otp-webauthn
- python314Packages.djoser
- python314Packages.drf-jwt
- python314Packages.drf-flex-fields
- python314Packages.drf-orjson-renderer
- python314Packages.drf-nested-routers
- python314Packages.drf-pydantic
- python314Packages.djangorestframework-api-key
- python314Packages.django-rest-polymorphic
- python314Packages.drf-ujson2
- python314Packages.drf-writable-nested
- python314Packages.drf-yasg
- python314Packages.graphene-django
- python314Packages.icontract
- python314Packages.mozilla-django-oidc
- python314Packages.nested-multipart-parser
- python314Packages.permissionedforms
- python314Packages.dynaconf
- python314Packages.rules
- python314Packages.pylddwrap
- python314Packages.modelsearch
- python314Packages.drf-extra-fields
- python314Packages.pylint-django
- python314Packages.vaa
- python314Packages.swh-web-client
- python314Packages.swh-scanner
- python314Packages.swh-auth
- python314Packages.wagtail
- python314Packages.wagtail-factories
- python314Packages.django-lasuite
- python314Packages.wagtail-modeladmin
- python314Packages.wagtail-localize
- python314Packages.strawberry-graphql-django
- python314Packages.django-celery-beat
- swh

---

Error logs: `x86_64-linux`

python313Packages.drf-spectacular
<pre>        )
        diff = &#x27;&#x27;.join(diff)
&gt;       assert actual == expected and not diff, diff
               ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
E       AssertionError: ---
E       +++
E       @@ -264,6 +264,7 @@
E                  maxLength: 200
E                field_ip_generic:
E                  type: string
E       +          format: ipv6
E                field_decimal:
E                  type: string
E                  format: decimal

tests/__init__.py:61: AssertionError
=========================== short test summary info ============================
FAILED tests/test_fields.py::test_fields - AssertionError: ---
FAILED tests/test_fields.py::test_fields_oas_3_1 - AssertionError: ---
=========== 2 failed, 533 passed, 5 skipped, 2 deselected in 20.66s ============</pre>

python314Packages.drf-spectacular
<pre>        )
        diff = &#x27;&#x27;.join(diff)
&gt;       assert actual == expected and not diff, diff
               ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
E       AssertionError: ---
E       +++
E       @@ -264,6 +264,7 @@
E                  maxLength: 200
E                field_ip_generic:
E                  type: string
E       +          format: ipv6
E                field_decimal:
E                  type: string
E                  format: decimal

tests/__init__.py:61: AssertionError
=========================== short test summary info ============================
FAILED tests/test_fields.py::test_fields - AssertionError: ---
FAILED tests/test_fields.py::test_fields_oas_3_1 - AssertionError: ---
=========== 2 failed, 533 passed, 5 skipped, 2 deselected in 22.16s ============</pre>

weblate
<pre>ERROR weblate/wladmin/tests.py::BackupServiceStatusTest::test_current_error_points_to_latest_unresolved_failure - django.db.utils.OperationalError: out of shared memory
ERROR weblate/wladmin/tests.py::BackupServiceStatusTest::test_current_warning_clears_after_clean_backup - django.db.utils.OperationalError: out of shared memory
ERROR weblate/wladmin/tests.py::BackupServiceStatusTest::test_current_warning_includes_maintenance_warning - django.db.utils.OperationalError: out of shared memory
ERROR weblate/wladmin/tests.py::BackupServiceStatusTest::test_database_backup_does_not_clear_backup_error - django.db.utils.OperationalError: out of shared memory
ERROR weblate/wladmin/tests.py::BackupServiceStatusTest::test_database_error_is_cleared_by_database_backup - django.db.utils.OperationalError: out of shared memory
ERROR weblate/wladmin/tests.py::BackupServiceStatusTest::test_database_error_is_ignored_when_database_backup_is_disabled - django.db.utils.OperationalError: out of shared memory
ERROR weblate/wladmin/tests.py::BackupServiceStatusTest::test_database_error_is_not_cleared_by_backup - django.db.utils.OperationalError: out of shared memory
ERROR weblate/utils/tests/test_checks.py::CeleryQueueTest::test_cleanup - django.db.utils.OperationalError: out of shared memory
=== 9004 passed, 781 skipped, 44 warnings, 2006 errors in 428.45s (0:07:08) ====
stopping postgresql
waiting for server to shut down....2026-09-26 00:03:37.569 UTC [3787] LOG:  received fast shutdown request
2026-09-26 00:03:37.576 UTC [3787] LOG:  aborting any active transactions
2026-09-26 00:03:37.579 UTC [3787] LOG:  background worker &quot;logical replication launcher&quot; (PID 3796) exited with exit code 1
...2026-09-26 00:03:41.239 UTC [3791] LOG:  checkpoint complete: wrote 2428 buffers (14.8%), wrote 55 SLRU buffers; 0 WAL file(s) added, 10 removed, 60 recycled; write=114.394 s, sync=1.946 s, total=118.004 s; sync files=46584, longest=0.033 s, average=0.001 s; distance=1158440 kB, estimate=1158440 kB; lsn=0/6B9E37C8, redo lsn=0/68B7E108
2026-09-26 00:03:41.243 UTC [3791] LOG:  shutting down
2026-09-26 00:03:41.246 UTC [3791] LOG:  checkpoint starting: shutdown immediate
....2026-09-26 00:03:45.519 UTC [3791] LOG:  checkpoint complete: wrote 3261 buffers (19.9%), wrote 7 SLRU buffers; 0 WAL file(s) added, 0 removed, 3 recycled; write=0.138 s, sync=3.646 s, total=4.277 s; sync files=881, longest=0.019 s, average=0.005 s; distance=47509 kB, estimate=1047347 kB; lsn=0/6B9E3840, redo lsn=0/6B9E3840
.2026-09-26 00:03:45.690 UTC [3787] LOG:  database system is shut down
 done
server stopped</pre>
