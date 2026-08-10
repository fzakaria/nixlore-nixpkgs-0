From: "SuperSandroBot" <SuperSandroBot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.django-test-migrations: 1.5.0 -> 1.6.0
Date: Mon, 10 Aug 2026 16:13:36 +0000
Message-ID: <550097.c5242874597@nixpkgs.nixlore.dev>
In-Reply-To: <550097@nixpkgs.nixlore.dev>
References: <550097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550097#issuecomment-5242874597
X-GitHub-Login: SuperSandroBot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`d38b08f`](https://github.com/Defelo/nixpkgs-review-gha/commit/d38b08f110875ab5d71a2c3f9f316e7c28d16c40))

Command: `nixpkgs-review pr 550097`
Commit: [`ff5f0152ff313a83f5fb61f54b347954bc07fa59`](https://github.com/NixOS/nixpkgs/commit/ff5f0152ff313a83f5fb61f54b347954bc07fa59) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/ff5f0152ff313a83f5fb61f54b347954bc07fa59..pull/550097/head))
Merge: [`501cb97a0f8351edfd3da35929c63c49dcf47792`](https://github.com/NixOS/nixpkgs/commit/501cb97a0f8351edfd3da35929c63c49dcf47792)

Logs: https://github.com/SuperSandro2000/nixpkgs-review-gha/actions/runs/31402394276/attempts/1

---
### `x86_64-linux`

  :fast_forward: 1 package marked as broken and skipped:

- netbox_4_4

  :x: 2 packages failed to build:

- inventree
- netboxPlugins.netbox-custom-objects

  :white_check_mark: 54 packages built:

- authentik
- froide
- froide-govplan
- lasuite-docs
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
- python313Packages.django-filer
- python313Packages.django-polymorphic
- python313Packages.django-rest-polymorphic
- python313Packages.django-test-migrations
- python313Packages.djangorestframework-api-key
- python313Packages.drf-spectacular
- python313Packages.drf-standardized-errors
- python313Packages.netbox-bgp
- python313Packages.netbox-documents
- python313Packages.netbox-interface-synchronization
- python313Packages.netbox-plugin-prometheus-sd
- python313Packages.netbox-qrcode
- python313Packages.netbox-reorder-rack
- python313Packages.netbox-routing
- python313Packages.strawberry-graphql-django
- python314Packages.django-filer
- python314Packages.django-polymorphic
- python314Packages.django-rest-polymorphic
- python314Packages.django-test-migrations
- python314Packages.djangorestframework-api-key
- python314Packages.drf-spectacular
- python314Packages.drf-standardized-errors
- python314Packages.strawberry-graphql-django
- tandoor-recipes
- weblate

---
### `aarch64-linux`

  :fast_forward: 1 package marked as broken and skipped:

- netbox_4_4

  :x: 1 package failed to build:

- netboxPlugins.netbox-custom-objects

  :white_check_mark: 55 packages built:

- authentik
- froide
- froide-govplan
- inventree
- lasuite-docs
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
- python313Packages.django-filer
- python313Packages.django-polymorphic
- python313Packages.django-rest-polymorphic
- python313Packages.django-test-migrations
- python313Packages.djangorestframework-api-key
- python313Packages.drf-spectacular
- python313Packages.drf-standardized-errors
- python313Packages.netbox-bgp
- python313Packages.netbox-documents
- python313Packages.netbox-interface-synchronization
- python313Packages.netbox-plugin-prometheus-sd
- python313Packages.netbox-qrcode
- python313Packages.netbox-reorder-rack
- python313Packages.netbox-routing
- python313Packages.strawberry-graphql-django
- python314Packages.django-filer
- python314Packages.django-polymorphic
- python314Packages.django-rest-polymorphic
- python314Packages.django-test-migrations
- python314Packages.djangorestframework-api-key
- python314Packages.drf-spectacular
- python314Packages.drf-standardized-errors
- python314Packages.strawberry-graphql-django
- tandoor-recipes
- weblate

---
### `aarch64-darwin` (sandbox = relaxed)

  :fast_forward: 1 package marked as broken and skipped:

- netbox_4_4

  :x: 1 package failed to build:

- netboxPlugins.netbox-custom-objects

  :white_check_mark: 36 packages built:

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
- python313Packages.django-filer
- python313Packages.django-polymorphic
- python313Packages.django-rest-polymorphic
- python313Packages.django-test-migrations
- python313Packages.djangorestframework-api-key
- python313Packages.drf-spectacular
- python313Packages.drf-standardized-errors
- python313Packages.netbox-bgp
- python313Packages.netbox-documents
- python313Packages.netbox-plugin-prometheus-sd
- python313Packages.netbox-reorder-rack
- python313Packages.netbox-routing
- python313Packages.strawberry-graphql-django
- python314Packages.django-filer
- python314Packages.django-polymorphic
- python314Packages.django-rest-polymorphic
- python314Packages.django-test-migrations
- python314Packages.djangorestframework-api-key
- python314Packages.drf-spectacular
- python314Packages.drf-standardized-errors
- python314Packages.strawberry-graphql-django
- tandoor-recipes
