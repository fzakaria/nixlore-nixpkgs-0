From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] weblate: 2026.6.1 -> 2026.9
Date: Fri, 18 Sep 2026 22:46:24 +0000
Message-ID: <540351.c5737086700@nixpkgs.nixlore.dev>
In-Reply-To: <540351@nixpkgs.nixlore.dev>
References: <540351@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540351#issuecomment-5737086700
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 540351`
Commit: `3d5114ff3da4ed2e5f2e546058c85e4068162b44`

---
### `x86_64-linux`

  ⏩ 2 packages blacklisted:

- nixos-install-tools
- tests.nixos-functions.nixos-test

  ❌ 1 package failed to build:

- irrd

  ✅ 87 packages built:

- canaille
- authentik
- inventree
- froide-govplan
- froide
- lasuite-meet
- lasuite-drive
- netbox (netbox_4_6)
- netboxPlugins.netbox-bgp
- netboxPlugins.netbox-lifecycle
- netboxPlugins.netbox-lists
- netboxPlugins.netbox-custom-objects
- netboxPlugins.netbox-inventory
- netboxPlugins.netbox-plugin-prometheus-sd
- netboxPlugins.netbox-qrcode
- netboxPlugins.netbox-reorder-rack
- netboxPlugins.netbox-routing
- netboxPlugins.netbox-secrets
- netboxPlugins.netbox-data-flows
- netboxPlugins.netbox-topology-views
- netboxPlugins.netbox-documents
- netboxPlugins.netbox-peering-manager
- netboxPlugins.netbox-attachments
- netboxPlugins.netbox-security
- netboxPlugins.netbox-contract
- netboxPlugins.netbox-interface-synchronization
- netboxPlugins.netbox-floorplan-plugin
- netboxPlugins.netbox-napalm-plugin
- netboxPlugins.netbox-config-backup
- peering-manager
- pretalx
- lasuite-docs
- pgadmin4-desktopmode
- pgadmin4
- pretix
- python313Packages.django-filter
- python313Packages.django-tables2
- python313Packages.flask-security
- python313Packages.django-otp-webauthn
- python313Packages.social-auth-core
- python313Packages.social-auth-app-django
- python313Packages.djoser
- python313Packages.unicode-segmentation-rs
- python313Packages.graphene-django
- python313Packages.django-graphiql-debug-toolbar
- python313Packages.django-countries
- python313Packages.drf-spectacular
- python313Packages.drf-standardized-errors
- python313Packages.webauthn
- python313Packages.weblate-schemas
- python313Packages.translate-toolkit
- python313Packages.weblate-language-data
- python313Packages.translation-finder
- python313Packages.pylint-django
- python314Packages.django-filingcabinet
- python314Packages.django-tables2
- python314Packages.django-countries
- python314Packages.drf-spectacular
- python314Packages.drf-standardized-errors
- python314Packages.flask-security
- python314Packages.graphene-django
- python314Packages.django-filter
- python314Packages.social-auth-app-django
- python314Packages.social-auth-core
- python314Packages.django-otp-webauthn
- python314Packages.djoser
- python314Packages.unicode-segmentation-rs
- python314Packages.django-graphiql-debug-toolbar
- python314Packages.pylint-django
- python314Packages.wagtail
- python314Packages.translate-toolkit
- python314Packages.webauthn
- python314Packages.weblate-language-data
- python314Packages.translation-finder
- python314Packages.wagtail-factories
- python314Packages.wagtail-modeladmin
- python314Packages.wagtail-localize
- python314Packages.weblate-schemas
- python313Packages.wagtail
- python313Packages.wagtail-modeladmin
- python313Packages.wagtail-localize
- python313Packages.wagtail-factories
- umap
- tandoor-recipes
- python313Packages.django-filingcabinet
- weblate
- paperless-ngx

---
### `aarch64-linux`

  ⏩ 2 packages blacklisted:

- nixos-install-tools
- tests.nixos-functions.nixos-test

  ❌ 1 package failed to build:

- irrd

  ✅ 87 packages built:

- canaille
- froide
- froide-govplan
- authentik
- inventree
- netbox (netbox_4_6)
- netboxPlugins.netbox-bgp
- netboxPlugins.netbox-data-flows
- netboxPlugins.netbox-inventory
- netboxPlugins.netbox-lifecycle
- netboxPlugins.netbox-lists
- netboxPlugins.netbox-contract
- netboxPlugins.netbox-peering-manager
- netboxPlugins.netbox-plugin-prometheus-sd
- netboxPlugins.netbox-qrcode
- netboxPlugins.netbox-floorplan-plugin
- netboxPlugins.netbox-routing
- netboxPlugins.netbox-secrets
- netboxPlugins.netbox-attachments
- netboxPlugins.netbox-topology-views
- netboxPlugins.netbox-custom-objects
- netboxPlugins.netbox-interface-synchronization
- netboxPlugins.netbox-documents
- netboxPlugins.netbox-security
- lasuite-meet
- lasuite-drive
- netboxPlugins.netbox-reorder-rack
- pgadmin4-desktopmode
- pgadmin4
- lasuite-docs
- pretalx
- netboxPlugins.netbox-napalm-plugin
- netboxPlugins.netbox-config-backup
- peering-manager
- python313Packages.django-filter
- python313Packages.flask-security
- pretix
- python313Packages.django-otp-webauthn
- python313Packages.social-auth-app-django
- python313Packages.social-auth-core
- python313Packages.djoser
- python313Packages.translation-finder
- python313Packages.unicode-segmentation-rs
- python313Packages.translate-toolkit
- python313Packages.django-tables2
- python313Packages.pylint-django
- python313Packages.graphene-django
- python313Packages.webauthn
- python313Packages.django-countries
- python313Packages.weblate-language-data
- python314Packages.django-countries
- python314Packages.django-filingcabinet
- python314Packages.django-filter
- python313Packages.weblate-schemas
- python314Packages.django-graphiql-debug-toolbar
- python314Packages.django-tables2
- python314Packages.djoser
- python314Packages.drf-spectacular
- python314Packages.drf-standardized-errors
- python314Packages.flask-security
- python314Packages.graphene-django
- python314Packages.django-otp-webauthn
- python314Packages.social-auth-app-django
- python314Packages.social-auth-core
- python314Packages.translate-toolkit
- python314Packages.translation-finder
- python314Packages.unicode-segmentation-rs
- python314Packages.pylint-django
- python313Packages.django-graphiql-debug-toolbar
- python314Packages.wagtail
- python314Packages.wagtail-factories
- python314Packages.webauthn
- python314Packages.weblate-language-data
- python314Packages.wagtail-modeladmin
- python314Packages.wagtail-localize
- python314Packages.weblate-schemas
- python313Packages.wagtail
- python313Packages.wagtail-factories
- python313Packages.wagtail-modeladmin
- python313Packages.wagtail-localize
- python313Packages.drf-spectacular
- python313Packages.drf-standardized-errors
- umap
- tandoor-recipes
- python313Packages.django-filingcabinet
- weblate
- paperless-ngx

---
### `aarch64-darwin`

  ✅ 67 packages built:

- froide-govplan
- netbox (netbox_4_6)
- netboxPlugins.netbox-data-flows
- netboxPlugins.netbox-secrets
- netboxPlugins.netbox-security
- netboxPlugins.netbox-lists
- netboxPlugins.netbox-routing
- netboxPlugins.netbox-inventory
- netboxPlugins.netbox-custom-objects
- netboxPlugins.netbox-bgp
- netboxPlugins.netbox-lifecycle
- netboxPlugins.netbox-floorplan-plugin
- netboxPlugins.netbox-reorder-rack
- netboxPlugins.netbox-documents
- netboxPlugins.netbox-plugin-prometheus-sd
- pgadmin4
- pgadmin4-desktopmode
- python313Packages.django-otp-webauthn
- python313Packages.flask-security
- python313Packages.django-filter
- python313Packages.django-tables2
- python313Packages.pylint-django
- python313Packages.social-auth-core
- python313Packages.social-auth-app-django
- python313Packages.djoser
- python313Packages.unicode-segmentation-rs
- python313Packages.graphene-django
- python313Packages.django-countries
- python313Packages.django-graphiql-debug-toolbar
- python313Packages.webauthn
- python313Packages.drf-spectacular
- python313Packages.drf-standardized-errors
- python313Packages.wagtail
- python313Packages.wagtail-modeladmin
- python313Packages.wagtail-localize
- python313Packages.wagtail-factories
- python313Packages.weblate-schemas
- python314Packages.django-countries
- python314Packages.djoser
- python314Packages.django-filingcabinet
- python314Packages.drf-spectacular
- python314Packages.drf-standardized-errors
- python314Packages.flask-security
- python314Packages.graphene-django
- python314Packages.social-auth-app-django
- python314Packages.social-auth-core
- python314Packages.django-filter
- python314Packages.pylint-django
- python314Packages.unicode-segmentation-rs
- python314Packages.django-otp-webauthn
- python314Packages.django-tables2
- python314Packages.wagtail-factories
- python314Packages.wagtail-modeladmin
- python314Packages.webauthn
- python314Packages.django-graphiql-debug-toolbar
- python314Packages.wagtail
- python314Packages.weblate-schemas
- python314Packages.wagtail-localize
- python313Packages.django-filingcabinet
- tandoor-recipes
- paperless-ngx
- python313Packages.translate-toolkit
- python313Packages.weblate-language-data
- python313Packages.translation-finder
- python314Packages.translate-toolkit
- python314Packages.weblate-language-data
- python314Packages.translation-finder

---

irrd
<pre>FAILED irrd/webui/tests/test_endpoints_mntners.py::TestMntnerMigrateInitiate::test_mntner_does_not_exist - TypeError: BaseConnection.__init__() got an unexpected keyword argument &#x27;pr...
FAILED irrd/webui/tests/test_endpoints_mntners.py::TestMntnerMigrateComplete::test_mfa_requirement - TypeError: BaseConnection.__init__() got an unexpected keyword argument &#x27;pr...
FAILED irrd/webui/tests/test_endpoints_mntners.py::TestMntnerMigrateComplete::test_render_form - TypeError: BaseConnection.__init__() got an unexpected keyword argument &#x27;pr...
FAILED irrd/webui/tests/test_endpoints_mntners.py::TestMntnerMigrateComplete::test_valid_submit - TypeError: BaseConnection.__init__() got an unexpected keyword argument &#x27;pr...
FAILED irrd/webui/tests/test_endpoints_mntners.py::TestMntnerMigrateComplete::test_invalid_password - TypeError: BaseConnection.__init__() got an unexpected keyword argument &#x27;pr...
FAILED irrd/webui/tests/test_endpoints_mntners.py::TestMntnerMigrateComplete::test_invalid_token_or_unknown_id - TypeError: BaseConnection.__init__() got an unexpected keyword argument &#x27;pr...
FAILED irrd/webui/tests/test_endpoints_mntners.py::TestMntnerMigrateComplete::test_missing_confirm - TypeError: BaseConnection.__init__() got an unexpected keyword argument &#x27;pr...
FAILED irrd/webui/tests/test_security_headers.py::TestSecurityHeaders::test_cookie_uses_host_prefix_and_security_attributes - TypeError: BaseConnection.__init__() got an unexpected keyword argument &#x27;pr...
FAILED irrd/webui/tests/test_security_headers.py::TestCacheControlNoStore::test_session_bearing_response_is_no_store - TypeError: BaseConnection.__init__() got an unexpected keyword argument &#x27;pr...
========== 130 failed, 659 passed, 122 warnings in 180.22s (0:03:00) ===========
stopping postgresql
waiting for server to shut down....2026-09-18 22:23:22.429 UTC [1246] LOG:  received fast shutdown request
2026-09-18 22:23:22.439 UTC [1246] LOG:  aborting any active transactions
2026-09-18 22:23:22.441 UTC [1246] LOG:  background worker &quot;logical replication launcher&quot; (PID 1255) exited with exit code 1
2026-09-18 22:23:22.441 UTC [1250] LOG:  shutting down
2026-09-18 22:23:22.448 UTC [1250] LOG:  checkpoint starting: shutdown immediate
....2026-09-18 22:23:27.053 UTC [1250] LOG:  checkpoint complete: wrote 328 buffers (2.0%), wrote 6 SLRU buffers; 0 WAL file(s) added, 0 removed, 2 recycled; write=0.010 s, sync=4.365 s, total=4.612 s; sync files=23249, longest=0.025 s, average=0.001 s; distance=22816 kB, estimate=22816 kB; lsn=0/31F3798, redo lsn=0/31F3798
2026-09-18 22:23:27.065 UTC [1246] LOG:  database system is shut down
 done
server stopped</pre>

---

irrd
<pre>FAILED irrd/webui/tests/test_endpoints_mntners.py::TestMntnerMigrateInitiate::test_mntner_does_not_exist - TypeError: BaseConnection.__init__() got an unexpected keyword argument &#x27;pr...
FAILED irrd/webui/tests/test_endpoints_mntners.py::TestMntnerMigrateComplete::test_mfa_requirement - TypeError: BaseConnection.__init__() got an unexpected keyword argument &#x27;pr...
FAILED irrd/webui/tests/test_endpoints_mntners.py::TestMntnerMigrateComplete::test_render_form - TypeError: BaseConnection.__init__() got an unexpected keyword argument &#x27;pr...
FAILED irrd/webui/tests/test_endpoints_mntners.py::TestMntnerMigrateComplete::test_valid_submit - TypeError: BaseConnection.__init__() got an unexpected keyword argument &#x27;pr...
FAILED irrd/webui/tests/test_endpoints_mntners.py::TestMntnerMigrateComplete::test_invalid_password - TypeError: BaseConnection.__init__() got an unexpected keyword argument &#x27;pr...
FAILED irrd/webui/tests/test_endpoints_mntners.py::TestMntnerMigrateComplete::test_invalid_token_or_unknown_id - TypeError: BaseConnection.__init__() got an unexpected keyword argument &#x27;pr...
FAILED irrd/webui/tests/test_endpoints_mntners.py::TestMntnerMigrateComplete::test_missing_confirm - TypeError: BaseConnection.__init__() got an unexpected keyword argument &#x27;pr...
FAILED irrd/webui/tests/test_security_headers.py::TestSecurityHeaders::test_cookie_uses_host_prefix_and_security_attributes - TypeError: BaseConnection.__init__() got an unexpected keyword argument &#x27;pr...
FAILED irrd/webui/tests/test_security_headers.py::TestCacheControlNoStore::test_session_bearing_response_is_no_store - TypeError: BaseConnection.__init__() got an unexpected keyword argument &#x27;pr...
========== 130 failed, 659 passed, 122 warnings in 140.97s (0:02:20) ===========
stopping postgresql
waiting for server to shut down....2026-09-18 22:23:39.487 UTC [1247] LOG:  received fast shutdown request
2026-09-18 22:23:39.487 UTC [1247] LOG:  aborting any active transactions
2026-09-18 22:23:39.490 UTC [1247] LOG:  background worker &quot;logical replication launcher&quot; (PID 1256) exited with exit code 1
2026-09-18 22:23:39.492 UTC [1251] LOG:  shutting down
2026-09-18 22:23:39.492 UTC [1251] LOG:  checkpoint starting: shutdown immediate
2026-09-18 22:23:40.204 UTC [1251] LOG:  checkpoint complete: wrote 353 buffers (2.2%), wrote 6 SLRU buffers; 0 WAL file(s) added, 0 removed, 2 recycled; write=0.010 s, sync=0.115 s, total=0.712 s; sync files=23249, longest=0.001 s, average=0.001 s; distance=23097 kB, estimate=23097 kB; lsn=0/3239C08, redo lsn=0/3239C08
2026-09-18 22:23:40.221 UTC [1247] LOG:  database system is shut down
 done
server stopped</pre>
