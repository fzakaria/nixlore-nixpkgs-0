From: "Hythera" <Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] weblate: 5.17 -> 2026.6.1
Date: Fri, 12 Jun 2026 18:32:25 +0000
Message-ID: <520436.r4488241903@nixpkgs.nixlore.dev>
In-Reply-To: <520436@nixpkgs.nixlore.dev>
References: <520436@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520436#pullrequestreview-4488241903
X-GitHub-Login: Hythera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Looks reasonable to me now.

nixpkgs-review
## `nixpkgs-review` result for [#520436](https://github.com/NixOS/nixpkgs/pull/520436)

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`d350d81`](https://github.com/Defelo/nixpkgs-review-gha/commit/d350d81587dfbf2c1e4fd69082d1da5df105619f))

Command: `nixpkgs-review pr 520436`
Commit: [`9a4c4ed4491c3cb90ac6032d6ea9dcf7a5e0f85d`](https://github.com/NixOS/nixpkgs/commit/9a4c4ed4491c3cb90ac6032d6ea9dcf7a5e0f85d) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/9a4c4ed4491c3cb90ac6032d6ea9dcf7a5e0f85d..pull/520436/head))
Merge: [`b0d49d71884f0d74f7586c5fbcffc09138846918`](https://github.com/NixOS/nixpkgs/commit/b0d49d71884f0d74f7586c5fbcffc09138846918)

Logs: https://github.com/Hythera/nixpkgs-review-gha/actions/runs/27433417114/attempts/1

---
### `x86_64-linux`

  :fast_forward: 1 package marked as broken and skipped:

- netbox_4_4

  :white_check_mark: 47 packages built:

- netbox (netbox_4_5)
- netboxPlugins.netbox-attachments (python313Packages.netbox-attachments)
- netboxPlugins.netbox-bgp (python313Packages.netbox-bgp)
- netboxPlugins.netbox-config-backup
- netboxPlugins.netbox-contract (python313Packages.netbox-contract)
- netboxPlugins.netbox-custom-objects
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
- peering-manager
- python313Packages.djoser
- python313Packages.opentelemetry-instrumentation-psycopg
- python313Packages.social-auth-app-django
- python313Packages.social-auth-core
- python313Packages.translate-toolkit
- python313Packages.translation-finder
- python313Packages.weblate-language-data
- python313Packages.weblate-schemas
- python314Packages.djoser
- python314Packages.netbox-bgp
- python314Packages.netbox-documents
- python314Packages.netbox-interface-synchronization
- python314Packages.netbox-plugin-prometheus-sd
- python314Packages.netbox-qrcode
- python314Packages.netbox-reorder-rack
- python314Packages.netbox-routing
- python314Packages.opentelemetry-instrumentation-psycopg
- python314Packages.social-auth-app-django
- python314Packages.social-auth-core
- python314Packages.translate-toolkit
- python314Packages.translation-finder
- python314Packages.weblate-language-data
- python314Packages.weblate-schemas
- umap
- weblate

---
### `aarch64-linux`

  :fast_forward: 1 package marked as broken and skipped:

- netbox_4_4

  :white_check_mark: 47 packages built:

- netbox (netbox_4_5)
- netboxPlugins.netbox-attachments (python313Packages.netbox-attachments)
- netboxPlugins.netbox-bgp (python313Packages.netbox-bgp)
- netboxPlugins.netbox-config-backup
- netboxPlugins.netbox-contract (python313Packages.netbox-contract)
- netboxPlugins.netbox-custom-objects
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
- peering-manager
- python313Packages.djoser
- python313Packages.opentelemetry-instrumentation-psycopg
- python313Packages.social-auth-app-django
- python313Packages.social-auth-core
- python313Packages.translate-toolkit
- python313Packages.translation-finder
- python313Packages.weblate-language-data
- python313Packages.weblate-schemas
- python314Packages.djoser
- python314Packages.netbox-bgp
- python314Packages.netbox-documents
- python314Packages.netbox-interface-synchronization
- python314Packages.netbox-plugin-prometheus-sd
- python314Packages.netbox-qrcode
- python314Packages.netbox-reorder-rack
- python314Packages.netbox-routing
- python314Packages.opentelemetry-instrumentation-psycopg
- python314Packages.social-auth-app-django
- python314Packages.social-auth-core
- python314Packages.translate-toolkit
- python314Packages.translation-finder
- python314Packages.weblate-language-data
- python314Packages.weblate-schemas
- umap
- weblate

---
### `x86_64-darwin` (sandbox = relaxed)

  :fast_forward: 1 package marked as broken and skipped:

- netbox_4_4

  :x: 7 packages failed to build:

- python313Packages.translate-toolkit
- python313Packages.translation-finder
- python313Packages.weblate-language-data
- python314Packages.translate-toolkit
- python314Packages.translation-finder
- python314Packages.weblate-language-data
- python314Packages.weblate-schemas

  :white_check_mark: 26 packages built:

- netbox (netbox_4_5)
- netboxPlugins.netbox-bgp (python313Packages.netbox-bgp)
- netboxPlugins.netbox-custom-objects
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
- python313Packages.djoser
- python313Packages.opentelemetry-instrumentation-psycopg
- python313Packages.social-auth-app-django
- python313Packages.social-auth-core
- python313Packages.weblate-schemas
- python314Packages.djoser
- python314Packages.netbox-bgp
- python314Packages.netbox-plugin-prometheus-sd
- python314Packages.netbox-reorder-rack
- python314Packages.netbox-routing
- python314Packages.opentelemetry-instrumentation-psycopg
- python314Packages.social-auth-app-django
- python314Packages.social-auth-core

---
### `aarch64-darwin` (sandbox = relaxed)

  :fast_forward: 1 package marked as broken and skipped:

- netbox_4_4

  :x: 7 packages failed to build:

- python313Packages.translate-toolkit
- python313Packages.translation-finder
- python313Packages.weblate-language-data
- python314Packages.translate-toolkit
- python314Packages.translation-finder
- python314Packages.weblate-language-data
- python314Packages.weblate-schemas

  :white_check_mark: 28 packages built:

- netbox (netbox_4_5)
- netboxPlugins.netbox-bgp (python313Packages.netbox-bgp)
- netboxPlugins.netbox-custom-objects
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
- python313Packages.djoser
- python313Packages.opentelemetry-instrumentation-psycopg
- python313Packages.social-auth-app-django
- python313Packages.social-auth-core
- python313Packages.weblate-schemas
- python314Packages.djoser
- python314Packages.netbox-bgp
- python314Packages.netbox-documents
- python314Packages.netbox-plugin-prometheus-sd
- python314Packages.netbox-reorder-rack
- python314Packages.netbox-routing
- python314Packages.opentelemetry-instrumentation-psycopg
- python314Packages.social-auth-app-django
- python314Packages.social-auth-core

Reviewed-by: Hythera <Hythera@users.noreply.github.com>
