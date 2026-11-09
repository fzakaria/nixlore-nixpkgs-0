From: "SuperSandroBot" <SuperSandroBot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] paperless-ngx: 3.3.4 -> 3.4.2
Date: Mon, 09 Nov 2026 18:04:28 +0000
Message-ID: <583231.c6747610473@nixpkgs.nixlore.dev>
In-Reply-To: <583231@nixpkgs.nixlore.dev>
References: <583231@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583231#issuecomment-6747610473
X-GitHub-Login: SuperSandroBot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`ea7da58`](https://github.com/Defelo/nixpkgs-review-gha/commit/ea7da589b8ff87ff2492ce3a5bc1f7f1391e47ae))

Command: `nixpkgs-review pr 583231`
Commit: [`b9ad5ca7ca832ffa1a9e5085c86b069381ff5656`](https://github.com/NixOS/nixpkgs/commit/b9ad5ca7ca832ffa1a9e5085c86b069381ff5656) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/b9ad5ca7ca832ffa1a9e5085c86b069381ff5656..pull/583231/head))
Merge: [`2fdfba95b0cd75b88fee2a114cd3271d2d4bc71d`](https://github.com/NixOS/nixpkgs/commit/2fdfba95b0cd75b88fee2a114cd3271d2d4bc71d)

Logs: https://github.com/SuperSandro2000/nixpkgs-review-gha/actions/runs/42660157926/attempts/1

---
### `x86_64-linux`

  :x: 11 packages failed to build:

- froide-govplan
- froide
- inventree
- glitchtip
- python313Packages.django-fsm
- python313Packages.pysfcgal
- python313Packages.wagtail-localize
- python314Packages.django-fsm
- python314Packages.pysfcgal
- python314Packages.wagtail-localize
- weblate

  :white_check_mark: 184 packages built:

- authentik
- lasuite-docs
- linkding
- lasuite-drive
- lasuite-meet
- mailmanPackages.postorius
- mailmanPackages.hyperkitty
- mailman-web (mailmanPackages.web)
- netbox (netbox_4_7)
- netboxPlugins.netbox-bgp
- netboxPlugins.netbox-cable-labels
- netboxPlugins.netbox-contract
- netboxPlugins.netbox-custom-objects
- netboxPlugins.netbox-data-flows
- netboxPlugins.netbox-documents
- netboxPlugins.netbox-attachments
- netboxPlugins.netbox-floorplan-plugin
- netboxPlugins.netbox-fms
- netboxPlugins.netbox-interface-synchronization
- netboxPlugins.netbox-inventory
- netboxPlugins.netbox-lifecycle
- netboxPlugins.netbox-lists
- netboxPlugins.netbox-napalm-plugin
- netboxPlugins.netbox-config-backup
- netboxPlugins.netbox-notices
- netboxPlugins.netbox-plugin-prometheus-sd
- netboxPlugins.netbox-qrcode
- netboxPlugins.netbox-reorder-rack
- netboxPlugins.netbox-rir-manager
- netboxPlugins.netbox-routing
- netboxPlugins.netbox-peering-manager
- netboxPlugins.netbox-security
- netboxPlugins.netbox-sqids
- netboxPlugins.netbox-topology-views
- netboxPlugins.netbox-wdm
- netboxPlugins.netbox-secrets
- netboxPlugins.netbox-facts
- pdfding
- peering-manager
- pretalx
- pretix
- python313Packages.dj-rest-auth
- python313Packages.django-allauth
- python313Packages.deal
- python313Packages.django-countries
- python313Packages.django-dynamic-preferences
- python313Packages.django-filingcabinet
- python313Packages.django-filter
- python313Packages.django-graphiql-debug-toolbar
- python313Packages.django-guardian
- python313Packages.django-i18nfield
- python313Packages.django-celery-beat
- python313Packages.django-login-required-middleware
- python313Packages.django-mailman3
- python313Packages.django-modelcluster
- python313Packages.django-lasuite
- python313Packages.django-oauth-toolkit
- python313Packages.django-payments
- python313Packages.django-phonenumber-field
- python313Packages.django-postgresql-netfields
- python313Packages.django-pydantic-field
- python313Packages.django-rest-auth
- python313Packages.django-rest-knox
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
- python313Packages.django-oauth-toolkit_2
- python313Packages.djangorestframework-guardian
- python313Packages.djangorestframework-jsonp
- python313Packages.djangorestframework-recursive
- python313Packages.djangorestframework-simplejwt
- python313Packages.djangorestframework_3_17
- python313Packages.djoser
- python313Packages.drf-extra-fields
- python313Packages.drf-flex-fields
- python313Packages.drf-jwt
- python313Packages.drf-nested-routers
- python313Packages.drf-orjson-renderer
- python313Packages.drf-pydantic
- python313Packages.djangorestframework-dataclasses
- python313Packages.drf-spectacular-sidecar
- python313Packages.drf-spectacular
- python313Packages.drf-standardized-errors
- python313Packages.drf-writable-nested
- python313Packages.drf-yasg
- python313Packages.graphene-django
- python313Packages.icontract
- python313Packages.drf-ujson2
- python313Packages.mozilla-django-oidc
- python313Packages.nested-multipart-parser
- python313Packages.modelsearch
- python313Packages.pylddwrap
- python313Packages.pylint-django
- python313Packages.rules
- python313Packages.strawberry-graphql-django
- python313Packages.swh-auth
- python313Packages.swh-scanner
- python313Packages.swh-web-client
- python313Packages.vaa
- python313Packages.permissionedforms
- python313Packages.wagtail
- python313Packages.wagtail-modeladmin
- python314Packages.deal
- python314Packages.dj-rest-auth
- python314Packages.django-allauth
- python314Packages.django-celery-beat
- python314Packages.django-countries
- python314Packages.django-dynamic-preferences
- python314Packages.django-filingcabinet
- python314Packages.django-filter
- python314Packages.django-graphiql-debug-toolbar
- python314Packages.django-guardian
- python314Packages.django-i18nfield
- python314Packages.django-lasuite
- python313Packages.wagtail-factories
- python314Packages.django-mailman3
- python314Packages.django-modelcluster
- python314Packages.django-oauth-toolkit
- python314Packages.django-oauth-toolkit_2
- python314Packages.django-payments
- python314Packages.django-phonenumber-field
- python314Packages.django-postgresql-netfields
- python314Packages.django-pydantic-field
- python314Packages.django-rest-auth
- python314Packages.django-rest-knox
- python314Packages.django-rest-polymorphic
- python314Packages.django-rest-registration
- python314Packages.django-login-required-middleware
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
- python314Packages.djangorestframework_3_17
- python314Packages.djoser
- python314Packages.drf-extra-fields
- python314Packages.drf-flex-fields
- python314Packages.drf-jwt
- python314Packages.drf-nested-routers
- python314Packages.drf-orjson-renderer
- python314Packages.drf-pydantic
- python314Packages.drf-spectacular
- python314Packages.drf-spectacular-sidecar
- python314Packages.drf-standardized-errors
- python314Packages.drf-ujson2
- python314Packages.drf-writable-nested
- python314Packages.drf-yasg
- python314Packages.graphene-django
- python314Packages.icontract
- python314Packages.django-structlog
- python314Packages.mozilla-django-oidc
- python314Packages.nested-multipart-parser
- python314Packages.permissionedforms
- python314Packages.modelsearch
- python314Packages.pylddwrap
- python314Packages.rules
- python314Packages.strawberry-graphql-django
- python314Packages.swh-auth
- python314Packages.swh-scanner
- python314Packages.swh-web-client
- python314Packages.vaa
- python314Packages.wagtail
- python314Packages.wagtail-factories
- python314Packages.wagtail-modeladmin
- swh
- paperless-ngx
- python314Packages.pylint-django
- tandoor-recipes
