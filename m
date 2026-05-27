From: "LisaScheers" <LisaScheers@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.djangorestframework: 3.16.1 -> 3.17.1
Date: Wed, 27 May 2026 03:59:27 +0000
Message-ID: <523937.c4551096535@nixpkgs.nixlore.dev>
In-Reply-To: <523937@nixpkgs.nixlore.dev>
References: <523937@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523937#issuecomment-4551096535
X-GitHub-Login: LisaScheers
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 523937`
Commit: [`1443173d96ddd6c5359744f544629c38bd1855b1`](https://github.com/NixOS/nixpkgs/commit/1443173d96ddd6c5359744f544629c38bd1855b1) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/1443173d96ddd6c5359744f544629c38bd1855b1..pull/523937/head))
Merge: [`1d58392941a25dc59bd17b2b5b2da8411a46c9de`](https://github.com/NixOS/nixpkgs/commit/1d58392941a25dc59bd17b2b5b2da8411a46c9de)

Logs: https://github.com/LisaScheers/nixpkgs-review-gha/actions/runs/26487216296

---
### `x86_64-linux`

  :fast_forward: 1 package marked as broken and skipped:

- netbox_4_4

  :x: 2 packages failed to build:

- inventree
- pretix

  :white_check_mark: 182 packages built:

- froide
- froide-govplan
- glitchtip
- lasuite-docs
- lasuite-drive
- lasuite-meet
- linkding
- mailman-web (mailmanPackages.web)
- mailmanPackages.hyperkitty
- mailmanPackages.postorius
- netbox (netbox_4_5)
- netboxPlugins.netbox-attachments (python313Packages.netbox-attachments)
- netboxPlugins.netbox-bgp (python313Packages.netbox-bgp)
- netboxPlugins.netbox-config-backup
- netboxPlugins.netbox-contract (python313Packages.netbox-contract)
- netboxPlugins.netbox-data-flows
- netboxPlugins.netbox-documents (python313Packages.netbox-documents)
- netboxPlugins.netbox-floorplan-plugin (python313Packages.netbox-floorplan-plugin)
- netboxPlugins.netbox-interface-synchronization (python313Packages.netbox-interface-synchronization)
- netboxPlugins.netbox-inventory
- netboxPlugins.netbox-lifecycle
- netboxPlugins.netbox-lists
- netboxPlugins.netbox-napalm-plugin (python313Packages.netbox-napalm-plugin)
- netboxPlugins.netbox-plugin-prometheus-sd (python313Packages.netbox-plugin-prometheus-sd)
- netboxPlugins.netbox-qrcode (python313Packages.netbox-qrcode)
- netboxPlugins.netbox-reorder-rack (python313Packages.netbox-reorder-rack)
- netboxPlugins.netbox-routing (python313Packages.netbox-routing)
- netboxPlugins.netbox-secrets
- netboxPlugins.netbox-security
- netboxPlugins.netbox-topology-views (python313Packages.netbox-topology-views)
- paperless-ngx
- pdfding
- peering-manager
- pretalx
- python313Packages.celery-redbeat
- python313Packages.deal
- python313Packages.dj-rest-auth
- python313Packages.django-allauth
- python313Packages.django-celery-beat
- python313Packages.django-countries
- python313Packages.django-dynamic-preferences
- python313Packages.django-filingcabinet
- python313Packages.django-filter
- python313Packages.django-graphiql-debug-toolbar
- python313Packages.django-i18nfield
- python313Packages.django-lasuite
- python313Packages.django-login-required-middleware
- python313Packages.django-mailman3
- python313Packages.django-mcp-server
- python313Packages.django-modelcluster
- python313Packages.django-oauth-toolkit
- python313Packages.django-otp-webauthn
- python313Packages.django-payments
- python313Packages.django-phonenumber-field
- python313Packages.django-postgresql-netfields
- python313Packages.django-pydantic-field
- python313Packages.django-rest-auth
- python313Packages.django-rest-polymorphic
- python313Packages.django-rest-registration
- python313Packages.django-structlog
- python313Packages.django-tables2
- python313Packages.django-taggit
- python313Packages.django-timezone-field
- python313Packages.django-two-factor-auth
- python313Packages.djangorestframework
- python313Packages.djangorestframework-api-key
- python313Packages.djangorestframework-camel-case
- python313Packages.djangorestframework-csv
- python313Packages.djangorestframework-dataclasses
- python313Packages.djangorestframework-guardian
- python313Packages.djangorestframework-jsonp
- python313Packages.djangorestframework-recursive
- python313Packages.djangorestframework-simplejwt
- python313Packages.djoser
- python313Packages.drf-extra-fields
- python313Packages.drf-flex-fields
- python313Packages.drf-jwt
- python313Packages.drf-nested-routers
- python313Packages.drf-orjson-renderer
- python313Packages.drf-pydantic
- python313Packages.drf-spectacular
- python313Packages.drf-standardized-errors
- python313Packages.drf-ujson2
- python313Packages.drf-writable-nested
- python313Packages.drf-yasg
- python313Packages.graphene-django
- python313Packages.icontract
- python313Packages.modelsearch
- python313Packages.mozilla-django-oidc
- python313Packages.nested-multipart-parser
- python313Packages.permissionedforms
- python313Packages.pylddwrap
- python313Packages.pylint-django
- python313Packages.pysfcgal
- python313Packages.rules
- python313Packages.swh-auth
- python313Packages.swh-scanner
- python313Packages.swh-web-client
- python313Packages.vaa
- python313Packages.wagtail
- python313Packages.wagtail-factories
- python313Packages.wagtail-localize
- python313Packages.wagtail-modeladmin
- python314Packages.celery-redbeat
- python314Packages.deal
- python314Packages.dj-rest-auth
- python314Packages.django-allauth
- python314Packages.django-celery-beat
- python314Packages.django-countries
- python314Packages.django-dynamic-preferences
- python314Packages.django-filingcabinet
- python314Packages.django-filter
- python314Packages.django-graphiql-debug-toolbar
- python314Packages.django-i18nfield
- python314Packages.django-lasuite
- python314Packages.django-login-required-middleware
- python314Packages.django-mailman3
- python314Packages.django-mcp-server
- python314Packages.django-modelcluster
- python314Packages.django-oauth-toolkit
- python314Packages.django-otp-webauthn
- python314Packages.django-payments
- python314Packages.django-phonenumber-field
- python314Packages.django-postgresql-netfields
- python314Packages.django-pydantic-field
- python314Packages.django-rest-auth
- python314Packages.django-rest-polymorphic
- python314Packages.django-rest-registration
- python314Packages.django-structlog
- python314Packages.django-tables2
- python314Packages.django-taggit
- python314Packages.django-timezone-field
- python314Packages.django-two-factor-auth
- python314Packages.djangorestframework
- python314Packages.djangorestframework-api-key
- python314Packages.djangorestframework-camel-case
- python314Packages.djangorestframework-csv
- python314Packages.djangorestframework-dataclasses
- python314Packages.djangorestframework-guardian
- python314Packages.djangorestframework-jsonp
- python314Packages.djangorestframework-recursive
- python314Packages.djangorestframework-simplejwt
- python314Packages.djoser
- python314Packages.drf-extra-fields
- python314Packages.drf-flex-fields
- python314Packages.drf-jwt
- python314Packages.drf-nested-routers
- python314Packages.drf-orjson-renderer
- python314Packages.drf-pydantic
- python314Packages.drf-spectacular
- python314Packages.drf-standardized-errors
- python314Packages.drf-ujson2
- python314Packages.drf-writable-nested
- python314Packages.drf-yasg
- python314Packages.graphene-django
- python314Packages.icontract
- python314Packages.modelsearch
- python314Packages.mozilla-django-oidc
- python314Packages.nested-multipart-parser
- python314Packages.netbox-bgp
- python314Packages.netbox-documents
- python314Packages.netbox-interface-synchronization
- python314Packages.netbox-plugin-prometheus-sd
- python314Packages.netbox-qrcode
- python314Packages.netbox-reorder-rack
- python314Packages.netbox-routing
- python314Packages.permissionedforms
- python314Packages.pylddwrap
- python314Packages.pylint-django
- python314Packages.pysfcgal
- python314Packages.rules
- python314Packages.swh-auth
- python314Packages.swh-scanner
- python314Packages.swh-web-client
- python314Packages.vaa
- python314Packages.wagtail
- python314Packages.wagtail-factories
- python314Packages.wagtail-localize
- python314Packages.wagtail-modeladmin
- swh
- tandoor-recipes
- weblate

---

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
AssertionError: 9.164879560470581 not less than or equal to 7.5

----------------------------------------------------------------------
Ran 408 tests in 126.980s

FAILED (failures=1)
Destroying test database for alias &#x27;default&#x27;...
Destroying test database for alias &#x27;default&#x27;...
Destroying test database for alias &#x27;default&#x27;...
Destroying test database for alias &#x27;default&#x27;...
Destroying test database for alias &#x27;default&#x27;...</pre>

pretix
<pre>adding &#x27;pretix-2026.4.1.dist-info/licenses/LICENSE&#x27;
adding &#x27;pretix-2026.4.1.dist-info/METADATA&#x27;
adding &#x27;pretix-2026.4.1.dist-info/WHEEL&#x27;
adding &#x27;pretix-2026.4.1.dist-info/entry_points.txt&#x27;
adding &#x27;pretix-2026.4.1.dist-info/top_level.txt&#x27;
adding &#x27;pretix-2026.4.1.dist-info/RECORD&#x27;
removing build/bdist.linux-x86_64/wheel
Successfully built pretix-2026.4.1-py3-none-any.whl
Finished creating a wheel...
/build/source/dist /build/source
Unpacking to: unpacked/pretix-2026.4.1...OK
Repacking wheel as ./pretix-2026.4.1-py3-none-any.whl...OK
/build/source
Finished executing pypaBuildPhase
buildPhase completed in 1 minutes 57 seconds
Running phase: pythonRuntimeDepsCheckHook
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRuntimeDepsCheckHook&quot; }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for pretix-2026.4.1-py3-none-any.whl
  - djangorestframework==3.16.* not satisfied by version 3.17.1</pre>

---
### `aarch64-linux`

  :fast_forward: 1 package marked as broken and skipped:

- netbox_4_4

  :x: 3 packages failed to build:

- glitchtip
- pretalx
- pretix

  :white_check_mark: 181 packages built:

- froide
- froide-govplan
- inventree
- lasuite-docs
- lasuite-drive
- lasuite-meet
- linkding
- mailman-web (mailmanPackages.web)
- mailmanPackages.hyperkitty
- mailmanPackages.postorius
- netbox (netbox_4_5)
- netboxPlugins.netbox-attachments (python313Packages.netbox-attachments)
- netboxPlugins.netbox-bgp (python313Packages.netbox-bgp)
- netboxPlugins.netbox-config-backup
- netboxPlugins.netbox-contract (python313Packages.netbox-contract)
- netboxPlugins.netbox-data-flows
- netboxPlugins.netbox-documents (python313Packages.netbox-documents)
- netboxPlugins.netbox-floorplan-plugin (python313Packages.netbox-floorplan-plugin)
- netboxPlugins.netbox-interface-synchronization (python313Packages.netbox-interface-synchronization)
- netboxPlugins.netbox-inventory
- netboxPlugins.netbox-lifecycle
- netboxPlugins.netbox-lists
- netboxPlugins.netbox-napalm-plugin (python313Packages.netbox-napalm-plugin)
- netboxPlugins.netbox-plugin-prometheus-sd (python313Packages.netbox-plugin-prometheus-sd)
- netboxPlugins.netbox-qrcode (python313Packages.netbox-qrcode)
- netboxPlugins.netbox-reorder-rack (python313Packages.netbox-reorder-rack)
- netboxPlugins.netbox-routing (python313Packages.netbox-routing)
- netboxPlugins.netbox-secrets
- netboxPlugins.netbox-security
- netboxPlugins.netbox-topology-views (python313Packages.netbox-topology-views)
- paperless-ngx
- pdfding
- peering-manager
- python313Packages.celery-redbeat
- python313Packages.deal
- python313Packages.dj-rest-auth
- python313Packages.django-allauth
- python313Packages.django-celery-beat
- python313Packages.django-countries
- python313Packages.django-dynamic-preferences
- python313Packages.django-filingcabinet
- python313Packages.django-filter
- python313Packages.django-graphiql-debug-toolbar
- python313Packages.django-i18nfield
- python313Packages.django-lasuite
- python313Packages.django-login-required-middleware
- python313Packages.django-mailman3
- python313Packages.django-mcp-server
- python313Packages.django-modelcluster
- python313Packages.django-oauth-toolkit
- python313Packages.django-otp-webauthn
- python313Packages.django-payments
- python313Packages.django-phonenumber-field
- python313Packages.django-postgresql-netfields
- python313Packages.django-pydantic-field
- python313Packages.django-rest-auth
- python313Packages.django-rest-polymorphic
- python313Packages.django-rest-registration
- python313Packages.django-structlog
- python313Packages.django-tables2
- python313Packages.django-taggit
- python313Packages.django-timezone-field
- python313Packages.django-two-factor-auth
- python313Packages.djangorestframework
- python313Packages.djangorestframework-api-key
- python313Packages.djangorestframework-camel-case
- python313Packages.djangorestframework-csv
- python313Packages.djangorestframework-dataclasses
- python313Packages.djangorestframework-guardian
- python313Packages.djangorestframework-jsonp
- python313Packages.djangorestframework-recursive
- python313Packages.djangorestframework-simplejwt
- python313Packages.djoser
- python313Packages.drf-extra-fields
- python313Packages.drf-flex-fields
- python313Packages.drf-jwt
- python313Packages.drf-nested-routers
- python313Packages.drf-orjson-renderer
- python313Packages.drf-pydantic
- python313Packages.drf-spectacular
- python313Packages.drf-standardized-errors
- python313Packages.drf-ujson2
- python313Packages.drf-writable-nested
- python313Packages.drf-yasg
- python313Packages.graphene-django
- python313Packages.icontract
- python313Packages.modelsearch
- python313Packages.mozilla-django-oidc
- python313Packages.nested-multipart-parser
- python313Packages.permissionedforms
- python313Packages.pylddwrap
- python313Packages.pylint-django
- python313Packages.pysfcgal
- python313Packages.rules
- python313Packages.swh-auth
- python313Packages.swh-scanner
- python313Packages.swh-web-client
- python313Packages.vaa
- python313Packages.wagtail
- python313Packages.wagtail-factories
- python313Packages.wagtail-localize
- python313Packages.wagtail-modeladmin
- python314Packages.celery-redbeat
- python314Packages.deal
- python314Packages.dj-rest-auth
- python314Packages.django-allauth
- python314Packages.django-celery-beat
- python314Packages.django-countries
- python314Packages.django-dynamic-preferences
- python314Packages.django-filingcabinet
- python314Packages.django-filter
- python314Packages.django-graphiql-debug-toolbar
- python314Packages.django-i18nfield
- python314Packages.django-lasuite
- python314Packages.django-login-required-middleware
- python314Packages.django-mailman3
- python314Packages.django-mcp-server
- python314Packages.django-modelcluster
- python314Packages.django-oauth-toolkit
- python314Packages.django-otp-webauthn
- python314Packages.django-payments
- python314Packages.django-phonenumber-field
- python314Packages.django-postgresql-netfields
- python314Packages.django-pydantic-field
- python314Packages.django-rest-auth
- python314Packages.django-rest-polymorphic
- python314Packages.django-rest-registration
- python314Packages.django-structlog
- python314Packages.django-tables2
- python314Packages.django-taggit
- python314Packages.django-timezone-field
- python314Packages.django-two-factor-auth
- python314Packages.djangorestframework
- python314Packages.djangorestframework-api-key
- python314Packages.djangorestframework-camel-case
- python314Packages.djangorestframework-csv
- python314Packages.djangorestframework-dataclasses
- python314Packages.djangorestframework-guardian
- python314Packages.djangorestframework-jsonp
- python314Packages.djangorestframework-recursive
- python314Packages.djangorestframework-simplejwt
- python314Packages.djoser
- python314Packages.drf-extra-fields
- python314Packages.drf-flex-fields
- python314Packages.drf-jwt
- python314Packages.drf-nested-routers
- python314Packages.drf-orjson-renderer
- python314Packages.drf-pydantic
- python314Packages.drf-spectacular
- python314Packages.drf-standardized-errors
- python314Packages.drf-ujson2
- python314Packages.drf-writable-nested
- python314Packages.drf-yasg
- python314Packages.graphene-django
- python314Packages.icontract
- python314Packages.modelsearch
- python314Packages.mozilla-django-oidc
- python314Packages.nested-multipart-parser
- python314Packages.netbox-bgp
- python314Packages.netbox-documents
- python314Packages.netbox-interface-synchronization
- python314Packages.netbox-plugin-prometheus-sd
- python314Packages.netbox-qrcode
- python314Packages.netbox-reorder-rack
- python314Packages.netbox-routing
- python314Packages.permissionedforms
- python314Packages.pylddwrap
- python314Packages.pylint-django
- python314Packages.pysfcgal
- python314Packages.rules
- python314Packages.swh-auth
- python314Packages.swh-scanner
- python314Packages.swh-web-client
- python314Packages.vaa
- python314Packages.wagtail
- python314Packages.wagtail-factories
- python314Packages.wagtail-localize
- python314Packages.wagtail-modeladmin
- swh
- tandoor-recipes
- weblate

---

pretix
<pre>adding &#x27;pretix-2026.4.1.dist-info/licenses/LICENSE&#x27;
adding &#x27;pretix-2026.4.1.dist-info/METADATA&#x27;
adding &#x27;pretix-2026.4.1.dist-info/WHEEL&#x27;
adding &#x27;pretix-2026.4.1.dist-info/entry_points.txt&#x27;
adding &#x27;pretix-2026.4.1.dist-info/top_level.txt&#x27;
adding &#x27;pretix-2026.4.1.dist-info/RECORD&#x27;
removing build/bdist.linux-aarch64/wheel
Successfully built pretix-2026.4.1-py3-none-any.whl
Finished creating a wheel...
/build/source/dist /build/source
Unpacking to: unpacked/pretix-2026.4.1...OK
Repacking wheel as ./pretix-2026.4.1-py3-none-any.whl...OK
/build/source
Finished executing pypaBuildPhase
buildPhase completed in 1 minutes 16 seconds
Running phase: pythonRuntimeDepsCheckHook
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRuntimeDepsCheckHook&quot; }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for pretix-2026.4.1-py3-none-any.whl
  - djangorestframework==3.16.* not satisfied by version 3.17.1</pre>

---
### `x86_64-darwin` (sandbox = relaxed)

  :fast_forward: 1 package marked as broken and skipped:

- netbox_4_4

  :x: 2 packages failed to build:

- python313Packages.django-lasuite
- python314Packages.django-lasuite

  :white_check_mark: 140 packages built:

- netbox (netbox_4_5)
- netboxPlugins.netbox-bgp (python313Packages.netbox-bgp)
- netboxPlugins.netbox-data-flows
- netboxPlugins.netbox-floorplan-plugin (python313Packages.netbox-floorplan-plugin)
- netboxPlugins.netbox-inventory
- netboxPlugins.netbox-lifecycle
- netboxPlugins.netbox-lists
- netboxPlugins.netbox-plugin-prometheus-sd (python313Packages.netbox-plugin-prometheus-sd)
- netboxPlugins.netbox-reorder-rack (python313Packages.netbox-reorder-rack)
- netboxPlugins.netbox-routing (python313Packages.netbox-routing)
- netboxPlugins.netbox-secrets
- netboxPlugins.netbox-security
- paperless-ngx
- pdfding
- python313Packages.celery-redbeat
- python313Packages.deal
- python313Packages.dj-rest-auth
- python313Packages.django-allauth
- python313Packages.django-celery-beat
- python313Packages.django-countries
- python313Packages.django-dynamic-preferences
- python313Packages.django-filingcabinet
- python313Packages.django-filter
- python313Packages.django-graphiql-debug-toolbar
- python313Packages.django-i18nfield
- python313Packages.django-login-required-middleware
- python313Packages.django-mcp-server
- python313Packages.django-modelcluster
- python313Packages.django-oauth-toolkit
- python313Packages.django-otp-webauthn
- python313Packages.django-payments
- python313Packages.django-phonenumber-field
- python313Packages.django-pydantic-field
- python313Packages.django-rest-auth
- python313Packages.django-rest-polymorphic
- python313Packages.django-rest-registration
- python313Packages.django-structlog
- python313Packages.django-tables2
- python313Packages.django-taggit
- python313Packages.django-timezone-field
- python313Packages.django-two-factor-auth
- python313Packages.djangorestframework
- python313Packages.djangorestframework-api-key
- python313Packages.djangorestframework-camel-case
- python313Packages.djangorestframework-csv
- python313Packages.djangorestframework-dataclasses
- python313Packages.djangorestframework-guardian
- python313Packages.djangorestframework-jsonp
- python313Packages.djangorestframework-recursive
- python313Packages.djangorestframework-simplejwt
- python313Packages.djoser
- python313Packages.drf-flex-fields
- python313Packages.drf-jwt
- python313Packages.drf-nested-routers
- python313Packages.drf-orjson-renderer
- python313Packages.drf-pydantic
- python313Packages.drf-spectacular
- python313Packages.drf-standardized-errors
- python313Packages.drf-ujson2
- python313Packages.drf-writable-nested
- python313Packages.drf-yasg
- python313Packages.graphene-django
- python313Packages.icontract
- python313Packages.modelsearch
- python313Packages.mozilla-django-oidc
- python313Packages.nested-multipart-parser
- python313Packages.permissionedforms
- python313Packages.pylint-django
- python313Packages.pysfcgal
- python313Packages.rules
- python313Packages.vaa
- python313Packages.wagtail
- python313Packages.wagtail-factories
- python313Packages.wagtail-localize
- python313Packages.wagtail-modeladmin
- python314Packages.celery-redbeat
- python314Packages.deal
- python314Packages.dj-rest-auth
- python314Packages.django-allauth
- python314Packages.django-celery-beat
- python314Packages.django-countries
- python314Packages.django-dynamic-preferences
- python314Packages.django-filingcabinet
- python314Packages.django-filter
- python314Packages.django-graphiql-debug-toolbar
- python314Packages.django-i18nfield
- python314Packages.django-login-required-middleware
- python314Packages.django-mcp-server
- python314Packages.django-modelcluster
- python314Packages.django-oauth-toolkit
- python314Packages.django-otp-webauthn
- python314Packages.django-payments
- python314Packages.django-phonenumber-field
- python314Packages.django-pydantic-field
- python314Packages.django-rest-auth
- python314Packages.django-rest-polymorphic
- python314Packages.django-rest-registration
- python314Packages.django-structlog
- python314Packages.django-tables2
- python314Packages.django-taggit
- python314Packages.django-timezone-field
- python314Packages.django-two-factor-auth
- python314Packages.djangorestframework
- python314Packages.djangorestframework-api-key
- python314Packages.djangorestframework-camel-case
- python314Packages.djangorestframework-csv
- python314Packages.djangorestframework-dataclasses
- python314Packages.djangorestframework-guardian
- python314Packages.djangorestframework-jsonp
- python314Packages.djangorestframework-recursive
- python314Packages.djangorestframework-simplejwt
- python314Packages.djoser
- python314Packages.drf-flex-fields
- python314Packages.drf-jwt
- python314Packages.drf-nested-routers
- python314Packages.drf-orjson-renderer
- python314Packages.drf-pydantic
- python314Packages.drf-spectacular
- python314Packages.drf-standardized-errors
- python314Packages.drf-ujson2
- python314Packages.drf-writable-nested
- python314Packages.drf-yasg
- python314Packages.graphene-django
- python314Packages.icontract
- python314Packages.modelsearch
- python314Packages.mozilla-django-oidc
- python314Packages.nested-multipart-parser
- python314Packages.netbox-bgp
- python314Packages.netbox-plugin-prometheus-sd
- python314Packages.netbox-reorder-rack
- python314Packages.netbox-routing
- python314Packages.permissionedforms
- python314Packages.pylint-django
- python314Packages.pysfcgal
- python314Packages.rules
- python314Packages.vaa
- python314Packages.wagtail
- python314Packages.wagtail-factories
- python314Packages.wagtail-localize
- python314Packages.wagtail-modeladmin

---

python313Packages.django-lasuite
<pre>        ):
            self.socket.setsockopt(socket.SOL_SOCKET, socket.SO_REUSEPORT, 1)
&gt;       self.socket.bind(self.server_address)
E       PermissionError: [Errno 1] Operation not permitted

/nix/store/fyyi8b1dpk3xpjnn52rznnpvlyivds97-python3-3.13.13/lib/python3.13/socketserver.py:478: PermissionError
=============================== warnings summary ===============================
tests/malware_detection/test_check_analysis_pending_command.py:13
  /nix/build/nix-11097-34847776/source/tests/malware_detection/test_check_analysis_pending_command.py:13: PytestCollectionWarning: cannot collect test class &#x27;TestBackend&#x27; because it has a __init__ constructor (from: tests/malware_detection/test_check_analysis_pending_command.py)
    class TestBackend(BaseBackend):

tests/malware_detection/test_malware_detection_reschedule_processing_analysis_command.py:17
  /nix/build/nix-11097-34847776/source/tests/malware_detection/test_malware_detection_reschedule_processing_analysis_command.py:17: PytestCollectionWarning: cannot collect test class &#x27;TestBackend&#x27; because it has a __init__ constructor (from: tests/malware_detection/test_malware_detection_reschedule_processing_analysis_command.py)
    class TestBackend(BaseBackend):

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
ERROR tests/oidc_login/test_views.py::test_backchannel_full_flow_no_mock[sid-123] - PermissionError: [Errno 1] Operation not permitted
ERROR tests/oidc_login/test_views.py::test_backchannel_full_flow_no_mock[None] - PermissionError: [Errno 1] Operation not permitted
================== 340 passed, 2 warnings, 2 errors in 14.47s ==================</pre>

python314Packages.django-lasuite
<pre>        ):
            self.socket.setsockopt(socket.SOL_SOCKET, socket.SO_REUSEPORT, 1)
&gt;       self.socket.bind(self.server_address)
E       PermissionError: [Errno 1] Operation not permitted

/nix/store/jcdipgz053jzsn8j9409d5r751gzh2m2-python3-3.14.4/lib/python3.14/socketserver.py:478: PermissionError
=============================== warnings summary ===============================
tests/malware_detection/test_check_analysis_pending_command.py:13
  /nix/build/nix-11097-34847846/source/tests/malware_detection/test_check_analysis_pending_command.py:13: PytestCollectionWarning: cannot collect test class &#x27;TestBackend&#x27; because it has a __init__ constructor (from: tests/malware_detection/test_check_analysis_pending_command.py)
    class TestBackend(BaseBackend):

tests/malware_detection/test_malware_detection_reschedule_processing_analysis_command.py:17
  /nix/build/nix-11097-34847846/source/tests/malware_detection/test_malware_detection_reschedule_processing_analysis_command.py:17: PytestCollectionWarning: cannot collect test class &#x27;TestBackend&#x27; because it has a __init__ constructor (from: tests/malware_detection/test_malware_detection_reschedule_processing_analysis_command.py)
    class TestBackend(BaseBackend):

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
ERROR tests/oidc_login/test_views.py::test_backchannel_full_flow_no_mock[sid-123] - PermissionError: [Errno 1] Operation not permitted
ERROR tests/oidc_login/test_views.py::test_backchannel_full_flow_no_mock[None] - PermissionError: [Errno 1] Operation not permitted
================== 340 passed, 2 warnings, 2 errors in 6.85s ===================</pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :fast_forward: 1 package marked as broken and skipped:

- netbox_4_4

  :x: 2 packages failed to build:

- python313Packages.django-lasuite
- python314Packages.django-lasuite

  :white_check_mark: 146 packages built:

- froide-govplan
- netbox (netbox_4_5)
- netboxPlugins.netbox-bgp (python313Packages.netbox-bgp)
- netboxPlugins.netbox-data-flows
- netboxPlugins.netbox-documents (python313Packages.netbox-documents)
- netboxPlugins.netbox-floorplan-plugin (python313Packages.netbox-floorplan-plugin)
- netboxPlugins.netbox-inventory
- netboxPlugins.netbox-lifecycle
- netboxPlugins.netbox-lists
- netboxPlugins.netbox-plugin-prometheus-sd (python313Packages.netbox-plugin-prometheus-sd)
- netboxPlugins.netbox-reorder-rack (python313Packages.netbox-reorder-rack)
- netboxPlugins.netbox-routing (python313Packages.netbox-routing)
- netboxPlugins.netbox-secrets
- netboxPlugins.netbox-security
- paperless-ngx
- pdfding
- python313Packages.celery-redbeat
- python313Packages.deal
- python313Packages.dj-rest-auth
- python313Packages.django-allauth
- python313Packages.django-celery-beat
- python313Packages.django-countries
- python313Packages.django-dynamic-preferences
- python313Packages.django-filingcabinet
- python313Packages.django-filter
- python313Packages.django-graphiql-debug-toolbar
- python313Packages.django-i18nfield
- python313Packages.django-login-required-middleware
- python313Packages.django-mcp-server
- python313Packages.django-modelcluster
- python313Packages.django-oauth-toolkit
- python313Packages.django-otp-webauthn
- python313Packages.django-payments
- python313Packages.django-phonenumber-field
- python313Packages.django-pydantic-field
- python313Packages.django-rest-auth
- python313Packages.django-rest-polymorphic
- python313Packages.django-rest-registration
- python313Packages.django-structlog
- python313Packages.django-tables2
- python313Packages.django-taggit
- python313Packages.django-timezone-field
- python313Packages.django-two-factor-auth
- python313Packages.djangorestframework
- python313Packages.djangorestframework-api-key
- python313Packages.djangorestframework-camel-case
- python313Packages.djangorestframework-csv
- python313Packages.djangorestframework-dataclasses
- python313Packages.djangorestframework-guardian
- python313Packages.djangorestframework-jsonp
- python313Packages.djangorestframework-recursive
- python313Packages.djangorestframework-simplejwt
- python313Packages.djoser
- python313Packages.drf-extra-fields
- python313Packages.drf-flex-fields
- python313Packages.drf-jwt
- python313Packages.drf-nested-routers
- python313Packages.drf-orjson-renderer
- python313Packages.drf-pydantic
- python313Packages.drf-spectacular
- python313Packages.drf-standardized-errors
- python313Packages.drf-ujson2
- python313Packages.drf-writable-nested
- python313Packages.drf-yasg
- python313Packages.graphene-django
- python313Packages.icontract
- python313Packages.modelsearch
- python313Packages.mozilla-django-oidc
- python313Packages.nested-multipart-parser
- python313Packages.permissionedforms
- python313Packages.pylint-django
- python313Packages.pysfcgal
- python313Packages.rules
- python313Packages.vaa
- python313Packages.wagtail
- python313Packages.wagtail-factories
- python313Packages.wagtail-localize
- python313Packages.wagtail-modeladmin
- python314Packages.celery-redbeat
- python314Packages.deal
- python314Packages.dj-rest-auth
- python314Packages.django-allauth
- python314Packages.django-celery-beat
- python314Packages.django-countries
- python314Packages.django-dynamic-preferences
- python314Packages.django-filingcabinet
- python314Packages.django-filter
- python314Packages.django-graphiql-debug-toolbar
- python314Packages.django-i18nfield
- python314Packages.django-login-required-middleware
- python314Packages.django-mcp-server
- python314Packages.django-modelcluster
- python314Packages.django-oauth-toolkit
- python314Packages.django-otp-webauthn
- python314Packages.django-payments
- python314Packages.django-phonenumber-field
- python314Packages.django-pydantic-field
- python314Packages.django-rest-auth
- python314Packages.django-rest-polymorphic
- python314Packages.django-rest-registration
- python314Packages.django-structlog
- python314Packages.django-tables2
- python314Packages.django-taggit
- python314Packages.django-timezone-field
- python314Packages.django-two-factor-auth
- python314Packages.djangorestframework
- python314Packages.djangorestframework-api-key
- python314Packages.djangorestframework-camel-case
- python314Packages.djangorestframework-csv
- python314Packages.djangorestframework-dataclasses
- python314Packages.djangorestframework-guardian
- python314Packages.djangorestframework-jsonp
- python314Packages.djangorestframework-recursive
- python314Packages.djangorestframework-simplejwt
- python314Packages.djoser
- python314Packages.drf-extra-fields
- python314Packages.drf-flex-fields
- python314Packages.drf-jwt
- python314Packages.drf-nested-routers
- python314Packages.drf-orjson-renderer
- python314Packages.drf-pydantic
- python314Packages.drf-spectacular
- python314Packages.drf-standardized-errors
- python314Packages.drf-ujson2
- python314Packages.drf-writable-nested
- python314Packages.drf-yasg
- python314Packages.graphene-django
- python314Packages.icontract
- python314Packages.modelsearch
- python314Packages.mozilla-django-oidc
- python314Packages.nested-multipart-parser
- python314Packages.netbox-bgp
- python314Packages.netbox-documents
- python314Packages.netbox-plugin-prometheus-sd
- python314Packages.netbox-reorder-rack
- python314Packages.netbox-routing
- python314Packages.permissionedforms
- python314Packages.pylint-django
- python314Packages.pysfcgal
- python314Packages.rules
- python314Packages.vaa
- python314Packages.wagtail
- python314Packages.wagtail-factories
- python314Packages.wagtail-localize
- python314Packages.wagtail-modeladmin
- tandoor-recipes

---

python313Packages.django-lasuite
<pre>        ):
            self.socket.setsockopt(socket.SOL_SOCKET, socket.SO_REUSEPORT, 1)
&gt;       self.socket.bind(self.server_address)
E       PermissionError: [Errno 1] Operation not permitted

/nix/store/ygxqin6ydzjfawywqpp5pal8wv6sf5bh-python3-3.13.13/lib/python3.13/socketserver.py:478: PermissionError
=============================== warnings summary ===============================
tests/malware_detection/test_check_analysis_pending_command.py:13
  /nix/build/nix-8040-2271667465/source/tests/malware_detection/test_check_analysis_pending_command.py:13: PytestCollectionWarning: cannot collect test class &#x27;TestBackend&#x27; because it has a __init__ constructor (from: tests/malware_detection/test_check_analysis_pending_command.py)
    class TestBackend(BaseBackend):

tests/malware_detection/test_malware_detection_reschedule_processing_analysis_command.py:17
  /nix/build/nix-8040-2271667465/source/tests/malware_detection/test_malware_detection_reschedule_processing_analysis_command.py:17: PytestCollectionWarning: cannot collect test class &#x27;TestBackend&#x27; because it has a __init__ constructor (from: tests/malware_detection/test_malware_detection_reschedule_processing_analysis_command.py)
    class TestBackend(BaseBackend):

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
ERROR tests/oidc_login/test_views.py::test_backchannel_full_flow_no_mock[sid-123] - PermissionError: [Errno 1] Operation not permitted
ERROR tests/oidc_login/test_views.py::test_backchannel_full_flow_no_mock[None] - PermissionError: [Errno 1] Operation not permitted
================== 340 passed, 2 warnings, 2 errors in 4.03s ===================</pre>

python314Packages.django-lasuite
<pre>        ):
            self.socket.setsockopt(socket.SOL_SOCKET, socket.SO_REUSEPORT, 1)
&gt;       self.socket.bind(self.server_address)
E       PermissionError: [Errno 1] Operation not permitted

/nix/store/aqilljq85wr5srwy6a9qj0q6qzgb72kn-python3-3.14.4/lib/python3.14/socketserver.py:478: PermissionError
=============================== warnings summary ===============================
tests/malware_detection/test_check_analysis_pending_command.py:13
  /nix/build/nix-8040-2271667541/source/tests/malware_detection/test_check_analysis_pending_command.py:13: PytestCollectionWarning: cannot collect test class &#x27;TestBackend&#x27; because it has a __init__ constructor (from: tests/malware_detection/test_check_analysis_pending_command.py)
    class TestBackend(BaseBackend):

tests/malware_detection/test_malware_detection_reschedule_processing_analysis_command.py:17
  /nix/build/nix-8040-2271667541/source/tests/malware_detection/test_malware_detection_reschedule_processing_analysis_command.py:17: PytestCollectionWarning: cannot collect test class &#x27;TestBackend&#x27; because it has a __init__ constructor (from: tests/malware_detection/test_malware_detection_reschedule_processing_analysis_command.py)
    class TestBackend(BaseBackend):

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
ERROR tests/oidc_login/test_views.py::test_backchannel_full_flow_no_mock[sid-123] - PermissionError: [Errno 1] Operation not permitted
ERROR tests/oidc_login/test_views.py::test_backchannel_full_flow_no_mock[None] - PermissionError: [Errno 1] Operation not permitted
================== 340 passed, 2 warnings, 2 errors in 2.24s ===================</pre>
