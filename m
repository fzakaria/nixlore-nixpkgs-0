From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] python3Packages.django_6: 6.0.8 -> 6.1
Date: Sun, 23 Aug 2026 00:34:49 +0000
Message-ID: <550626.c5383396818@nixpkgs.nixlore.dev>
In-Reply-To: <550626@nixpkgs.nixlore.dev>
References: <550626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550626#issuecomment-5383396818
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 550626`
Commit: `75cd2c41c7e4d063dd511a550c2159ae5842eba0`

---
### `x86_64-linux`

  :fast_forward: 1 package marked as broken and skipped:

- netbox_4_4

  :x: 7 packages failed to build:

- glitchtip
- netboxPlugins.netbox-custom-objects
- pretalx
- pretix
- python313Packages.pysfcgal
- python314Packages.pysfcgal
- weblate

  :white_check_mark: 194 packages built:

- authentik
- froide
- froide-govplan
- healthchecks
- inventree
- lasuite-docs
- lasuite-drive
- lasuite-meet
- linkding
- mailman-web (mailmanPackages.web)
- mailmanPackages.hyperkitty
- mailmanPackages.postorius
- netbox (netbox_4_5)
- netboxPlugins.netbox-attachments (python314Packages.netbox-attachments)
- netboxPlugins.netbox-bgp (python314Packages.netbox-bgp)
- netboxPlugins.netbox-config-backup
- netboxPlugins.netbox-contract (python314Packages.netbox-contract)
- netboxPlugins.netbox-data-flows
- netboxPlugins.netbox-documents (python314Packages.netbox-documents)
- netboxPlugins.netbox-floorplan-plugin (python314Packages.netbox-floorplan-plugin)
- netboxPlugins.netbox-interface-synchronization (python314Packages.netbox-interface-synchronization)
- netboxPlugins.netbox-inventory
- netboxPlugins.netbox-lifecycle
- netboxPlugins.netbox-lists
- netboxPlugins.netbox-napalm-plugin (python314Packages.netbox-napalm-plugin)
- netboxPlugins.netbox-plugin-prometheus-sd (python314Packages.netbox-plugin-prometheus-sd)
- netboxPlugins.netbox-qrcode (python314Packages.netbox-qrcode)
- netboxPlugins.netbox-reorder-rack (python314Packages.netbox-reorder-rack)
- netboxPlugins.netbox-routing (python314Packages.netbox-routing)
- netboxPlugins.netbox-secrets
- netboxPlugins.netbox-security
- netboxPlugins.netbox-topology-views (python314Packages.netbox-topology-views)
- paperless-ngx
- pdfding
- peering-manager
- python313Packages.deal
- python313Packages.dj-rest-auth
- python313Packages.django-allauth
- python313Packages.django-celery-beat
- python313Packages.django-cms
- python313Packages.django-countries
- python313Packages.django-dynamic-preferences
- python313Packages.django-filingcabinet
- python313Packages.django-filter
- python313Packages.django-formtools
- python313Packages.django-graphiql-debug-toolbar
- python313Packages.django-i18nfield
- python313Packages.django-lasuite
- python313Packages.django-login-required-middleware
- python313Packages.django-mailman3
- python313Packages.django-mcp-server
- python313Packages.django-modelcluster
- python313Packages.django-ninja
- python313Packages.django-ninja-cursor-pagination
- python313Packages.django-oauth-toolkit
- python313Packages.django-otp-webauthn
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
- python313Packages.django_6
- python313Packages.djangocms-alias
- python313Packages.djangocms-text-ckeditor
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
- python313Packages.netbox-bgp
- python313Packages.netbox-documents
- python313Packages.netbox-interface-synchronization
- python313Packages.netbox-plugin-prometheus-sd
- python313Packages.netbox-qrcode
- python313Packages.netbox-reorder-rack
- python313Packages.netbox-routing
- python313Packages.permissionedforms
- python313Packages.pylddwrap
- python313Packages.pylint-django
- python313Packages.rules
- python313Packages.swh-auth
- python313Packages.swh-scanner
- python313Packages.swh-web-client
- python313Packages.vaa
- python313Packages.wagtail
- python313Packages.wagtail-factories
- python313Packages.wagtail-localize
- python313Packages.wagtail-modeladmin
- python314Packages.deal
- python314Packages.dj-rest-auth
- python314Packages.django-allauth
- python314Packages.django-celery-beat
- python314Packages.django-cms
- python314Packages.django-countries
- python314Packages.django-dynamic-preferences
- python314Packages.django-filingcabinet
- python314Packages.django-filter
- python314Packages.django-formtools
- python314Packages.django-graphiql-debug-toolbar
- python314Packages.django-i18nfield
- python314Packages.django-lasuite
- python314Packages.django-login-required-middleware
- python314Packages.django-mailman3
- python314Packages.django-mcp-server
- python314Packages.django-modelcluster
- python314Packages.django-ninja
- python314Packages.django-ninja-cursor-pagination
- python314Packages.django-oauth-toolkit
- python314Packages.django-otp-webauthn
- python314Packages.django-payments
- python314Packages.django-phonenumber-field
- python314Packages.django-postgresql-netfields
- python314Packages.django-pydantic-field
- python314Packages.django-rest-auth
- python314Packages.django-rest-knox
- python314Packages.django-rest-polymorphic
- python314Packages.django-rest-registration
- python314Packages.django-structlog
- python314Packages.django-tables2
- python314Packages.django-taggit
- python314Packages.django-timezone-field
- python314Packages.django-two-factor-auth
- python314Packages.django_6
- python314Packages.djangocms-alias
- python314Packages.djangocms-text-ckeditor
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
- python314Packages.permissionedforms
- python314Packages.pylddwrap
- python314Packages.pylint-django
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

---

Error logs: `x86_64-linux`

netboxPlugins.netbox-custom-objects
<pre>Traceback (most recent call last):
  File &quot;/nix/store/3n4qphl9s728sz8frmpqqrv9b1m87g68-python3-3.14.7/lib/python3.14/importlib/metadata/__init__.py&quot;, line 407, in from_name
    return next(iter(cls.discover(name=name)))
StopIteration

During handling of the above exception, another exception occurred:

Traceback (most recent call last):
  File &quot;&lt;string&gt;&quot;, line 1, in &lt;module&gt;
    from importlib.metadata import version; import sys; print(version(sys.argv[1]))
                                                              ~~~~~~~^^^^^^^^^^^^^
  File &quot;/nix/store/3n4qphl9s728sz8frmpqqrv9b1m87g68-python3-3.14.7/lib/python3.14/importlib/metadata/__init__.py&quot;, line 987, in version
    return distribution(distribution_name).version
           ~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^
  File &quot;/nix/store/3n4qphl9s728sz8frmpqqrv9b1m87g68-python3-3.14.7/lib/python3.14/importlib/metadata/__init__.py&quot;, line 960, in distribution
    return Distribution.from_name(distribution_name)
           ~~~~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^
  File &quot;/nix/store/3n4qphl9s728sz8frmpqqrv9b1m87g68-python3-3.14.7/lib/python3.14/importlib/metadata/__init__.py&quot;, line 409, in from_name
    raise PackageNotFoundError(name)
importlib.metadata.PackageNotFoundError: No package metadata was found for netbox-custom-objects</pre>

pretalx
<pre>processing file django.po in /build/source/build/lib/pretalx/locale/ru/LC_MESSAGES
processing file django.po in /build/source/build/lib/pretalx/locale/de_DE/LC_MESSAGES
processing file django.po in /build/source/build/lib/pretalx/locale/cs/LC_MESSAGES
processing file django.po in /build/source/build/lib/pretalx/locale/vi/LC_MESSAGES
processing file django.po in /build/source/build/lib/pretalx/locale/ko/LC_MESSAGES
processing file django.po in /build/source/build/lib/pretalx/locale/ja_JP/LC_MESSAGES
processing file django.po in /build/source/build/lib/pretalx/locale/pt_BR/LC_MESSAGES
processing file django.po in /build/source/build/lib/pretalx/locale/ca/LC_MESSAGES
Using the prebuilt frontend shipped with the package; skipping the npm build. Pass --npm-install to rebuild it from source.

749 static files copied to &#x27;/build/source/src/static.dist&#x27;, 1517 post-processed.
~/source/dist ~/source
Unpacking to: unpacked/pretalx-2026.2.1...OK
Repacking wheel as ./pretalx-2026.2.1-py3-none-any.whl...OK
~/source
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for pretalx-2026.2.1-py3-none-any.whl
  - django~=6.0.0 not satisfied by version 6.1</pre>

pretix
<pre>adding &#x27;pretix/testutils/settings.py&#x27;
adding &#x27;pretix-2026.7.0.dist-info/licenses/LICENSE&#x27;
adding &#x27;pretix-2026.7.0.dist-info/METADATA&#x27;
adding &#x27;pretix-2026.7.0.dist-info/WHEEL&#x27;
adding &#x27;pretix-2026.7.0.dist-info/entry_points.txt&#x27;
adding &#x27;pretix-2026.7.0.dist-info/top_level.txt&#x27;
adding &#x27;pretix-2026.7.0.dist-info/RECORD&#x27;
removing build/bdist.linux-x86_64/wheel
Successfully built pretix-2026.7.0-py3-none-any.whl
Finished creating a wheel...
~/source/dist ~/source
Unpacking to: unpacked/pretix-2026.7.0...OK
Repacking wheel as ./pretix-2026.7.0-py3-none-any.whl...OK
~/source
Finished executing pypaBuildPhase
buildPhase completed in 47 seconds
Running phase: pythonRuntimeDepsCheckHook
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for pretix-2026.7.0-py3-none-any.whl
  - djangorestframework==3.17.* not satisfied by version 3.18.0</pre>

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
waiting for server to shut down....2026-08-22 23:49:28.577 UTC [3568] LOG:  received fast shutdown request
2026-08-22 23:49:28.581 UTC [3568] LOG:  aborting any active transactions
2026-08-22 23:49:28.586 UTC [3568] LOG:  background worker &quot;logical replication launcher&quot; (PID 3577) exited with exit code 1
2026-08-22 23:49:28.587 UTC [3572] LOG:  shutting down
2026-08-22 23:49:28.588 UTC [3572] LOG:  checkpoint starting: shutdown immediate
2026-08-22 23:49:29.040 UTC [3572] LOG:  checkpoint complete: wrote 1547 buffers (9.4%), wrote 3 SLRU buffers; 0 WAL file(s) added, 0 removed, 1 recycled; write=0.051 s, sync=0.389 s, total=0.453 s; sync files=1051, longest=0.006 s, average=0.001 s; distance=9978 kB, estimate=9978 kB; lsn=0/21248C0, redo lsn=0/21248C0
2026-08-22 23:49:29.079 UTC [3568] LOG:  database system is shut down
 done
server stopped</pre>
