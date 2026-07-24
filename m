From: "SuperSandroBot" <SuperSandroBot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.django-filter: 25.2 -> 26.1
Date: Fri, 24 Jul 2026 15:24:03 +0000
Message-ID: <542706.c5071495068@nixpkgs.nixlore.dev>
In-Reply-To: <542706@nixpkgs.nixlore.dev>
References: <542706@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542706#issuecomment-5071495068
X-GitHub-Login: SuperSandroBot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`71d8654`](https://github.com/Defelo/nixpkgs-review-gha/commit/71d865464aa149e8ac87cc23305ece0506089a89))

Command: `nixpkgs-review pr 542706`
Commit: [`853436323bc418488c0471bb944b2238c4bb140b`](https://github.com/NixOS/nixpkgs/commit/853436323bc418488c0471bb944b2238c4bb140b) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/853436323bc418488c0471bb944b2238c4bb140b..pull/542706/head))
Merge: [`d62c107496074dc6e810871b5d979e13e083fd35`](https://github.com/NixOS/nixpkgs/commit/d62c107496074dc6e810871b5d979e13e083fd35)

Logs: https://github.com/SuperSandro2000/nixpkgs-review-gha/actions/runs/30089151343/attempts/1

---
### `x86_64-linux`

  :fast_forward: 1 package marked as broken and skipped:

- netbox_4_4

  :x: 6 packages failed to build:

- authentik
- lasuite-docs
- netboxPlugins.netbox-custom-objects
- python313Packages.django-countries
- python313Packages.django-graphiql-debug-toolbar
- python313Packages.graphene-django

  :white_check_mark: 61 packages built:

- froide
- froide-govplan
- inventree
- lasuite-drive
- lasuite-meet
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
- peering-manager
- pretalx
- pretix
- python313Packages.django-filingcabinet
- python313Packages.django-filter
- python313Packages.django-tables2
- python313Packages.drf-spectacular
- python313Packages.drf-standardized-errors
- python313Packages.netbox-bgp
- python313Packages.netbox-documents
- python313Packages.netbox-interface-synchronization
- python313Packages.netbox-plugin-prometheus-sd
- python313Packages.netbox-qrcode
- python313Packages.netbox-reorder-rack
- python313Packages.netbox-routing
- python313Packages.pylint-django
- python313Packages.wagtail
- python313Packages.wagtail-factories
- python313Packages.wagtail-localize
- python313Packages.wagtail-modeladmin
- python314Packages.django-countries
- python314Packages.django-filingcabinet
- python314Packages.django-filter
- python314Packages.django-graphiql-debug-toolbar
- python314Packages.django-tables2
- python314Packages.drf-spectacular
- python314Packages.drf-standardized-errors
- python314Packages.graphene-django
- python314Packages.pylint-django
- python314Packages.wagtail
- python314Packages.wagtail-factories
- python314Packages.wagtail-localize
- python314Packages.wagtail-modeladmin
- tandoor-recipes
- weblate

---
### `aarch64-linux`

  :fast_forward: 1 package marked as broken and skipped:

- netbox_4_4

  :x: 3 packages failed to build:

- authentik
- lasuite-docs
- netboxPlugins.netbox-custom-objects

  :white_check_mark: 64 packages built:

- froide
- froide-govplan
- inventree
- lasuite-drive
- lasuite-meet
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
- peering-manager
- pretalx
- pretix
- python313Packages.django-countries
- python313Packages.django-filingcabinet
- python313Packages.django-filter
- python313Packages.django-graphiql-debug-toolbar
- python313Packages.django-tables2
- python313Packages.drf-spectacular
- python313Packages.drf-standardized-errors
- python313Packages.graphene-django
- python313Packages.netbox-bgp
- python313Packages.netbox-documents
- python313Packages.netbox-interface-synchronization
- python313Packages.netbox-plugin-prometheus-sd
- python313Packages.netbox-qrcode
- python313Packages.netbox-reorder-rack
- python313Packages.netbox-routing
- python313Packages.pylint-django
- python313Packages.wagtail
- python313Packages.wagtail-factories
- python313Packages.wagtail-localize
- python313Packages.wagtail-modeladmin
- python314Packages.django-countries
- python314Packages.django-filingcabinet
- python314Packages.django-filter
- python314Packages.django-graphiql-debug-toolbar
- python314Packages.django-tables2
- python314Packages.drf-spectacular
- python314Packages.drf-standardized-errors
- python314Packages.graphene-django
- python314Packages.pylint-django
- python314Packages.wagtail
- python314Packages.wagtail-factories
- python314Packages.wagtail-localize
- python314Packages.wagtail-modeladmin
- tandoor-recipes
- weblate

---
### `aarch64-darwin` (sandbox = relaxed)

  :fast_forward: 1 package marked as broken and skipped:

- netbox_4_4

  :x: 1 package failed to build:

- netboxPlugins.netbox-custom-objects

  :white_check_mark: 47 packages built:

- froide-govplan
- netbox (netbox_4_5)
- netboxPlugins.netbox-bgp (python314Packages.netbox-bgp)
- netboxPlugins.netbox-data-flows
- netboxPlugins.netbox-documents (python314Packages.netbox-documents)
- netboxPlugins.netbox-floorplan-plugin (python314Packages.netbox-floorplan-plugin)
- netboxPlugins.netbox-inventory
- netboxPlugins.netbox-lifecycle
- netboxPlugins.netbox-lists
- netboxPlugins.netbox-plugin-prometheus-sd (python314Packages.netbox-plugin-prometheus-sd)
- netboxPlugins.netbox-reorder-rack (python314Packages.netbox-reorder-rack)
- netboxPlugins.netbox-routing (python314Packages.netbox-routing)
- netboxPlugins.netbox-secrets
- netboxPlugins.netbox-security
- paperless-ngx
- python313Packages.django-countries
- python313Packages.django-filingcabinet
- python313Packages.django-filter
- python313Packages.django-graphiql-debug-toolbar
- python313Packages.django-tables2
- python313Packages.drf-spectacular
- python313Packages.drf-standardized-errors
- python313Packages.graphene-django
- python313Packages.netbox-bgp
- python313Packages.netbox-documents
- python313Packages.netbox-plugin-prometheus-sd
- python313Packages.netbox-reorder-rack
- python313Packages.netbox-routing
- python313Packages.pylint-django
- python313Packages.wagtail
- python313Packages.wagtail-factories
- python313Packages.wagtail-localize
- python313Packages.wagtail-modeladmin
- python314Packages.django-countries
- python314Packages.django-filingcabinet
- python314Packages.django-filter
- python314Packages.django-graphiql-debug-toolbar
- python314Packages.django-tables2
- python314Packages.drf-spectacular
- python314Packages.drf-standardized-errors
- python314Packages.graphene-django
- python314Packages.pylint-django
- python314Packages.wagtail
- python314Packages.wagtail-factories
- python314Packages.wagtail-localize
- python314Packages.wagtail-modeladmin
- tandoor-recipes
