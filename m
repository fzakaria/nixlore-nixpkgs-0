From: "SuperSandroBot" <SuperSandroBot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.django-oauth-toolkit: 3.3.0 -> 3.4.1
Date: Fri, 21 Aug 2026 20:28:25 +0000
Message-ID: <555105.c5375023065@nixpkgs.nixlore.dev>
In-Reply-To: <555105@nixpkgs.nixlore.dev>
References: <555105@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555105#issuecomment-5375023065
X-GitHub-Login: SuperSandroBot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`0d7e614`](https://github.com/Defelo/nixpkgs-review-gha/commit/0d7e614b5286627eae0066a4f4e6a4a3bd2555f3))

Command: `nixpkgs-review pr 555105`
Commit: [`265709ad600c7a16cd7de5e0f77692e74f4c52da`](https://github.com/NixOS/nixpkgs/commit/265709ad600c7a16cd7de5e0f77692e74f4c52da) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/265709ad600c7a16cd7de5e0f77692e74f4c52da..pull/555105/head))
Merge: [`91df7b0b2906359f783c505a6c8731aa4ed42b14`](https://github.com/NixOS/nixpkgs/commit/91df7b0b2906359f783c505a6c8731aa4ed42b14)

Logs: https://github.com/SuperSandro2000/nixpkgs-review-gha/actions/runs/32502750164/attempts/1

---
### `x86_64-linux`

  :fast_forward: 1 package marked as broken and skipped:

- netbox_4_4

  :x: 3 packages failed to build:

- froide
- inventree
- netboxPlugins.netbox-custom-objects

  :white_check_mark: 44 packages built:

- authentik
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
- pretix
- python313Packages.django-oauth-toolkit
- python313Packages.drf-spectacular
- python313Packages.drf-standardized-errors
- python313Packages.netbox-bgp
- python313Packages.netbox-documents
- python313Packages.netbox-interface-synchronization
- python313Packages.netbox-plugin-prometheus-sd
- python313Packages.netbox-qrcode
- python313Packages.netbox-reorder-rack
- python313Packages.netbox-routing
- python314Packages.django-oauth-toolkit
- python314Packages.drf-spectacular
- python314Packages.drf-standardized-errors
- tandoor-recipes
- weblate

---
### `aarch64-linux`

  :fast_forward: 1 package marked as broken and skipped:

- netbox_4_4

  :x: 2 packages failed to build:

- froide
- netboxPlugins.netbox-custom-objects

  :white_check_mark: 45 packages built:

- authentik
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
- pretix
- python313Packages.django-oauth-toolkit
- python313Packages.drf-spectacular
- python313Packages.drf-standardized-errors
- python313Packages.netbox-bgp
- python313Packages.netbox-documents
- python313Packages.netbox-interface-synchronization
- python313Packages.netbox-plugin-prometheus-sd
- python313Packages.netbox-qrcode
- python313Packages.netbox-reorder-rack
- python313Packages.netbox-routing
- python314Packages.django-oauth-toolkit
- python314Packages.drf-spectacular
- python314Packages.drf-standardized-errors
- tandoor-recipes
- weblate

---
### `aarch64-darwin` (sandbox = relaxed)

  :fast_forward: 1 package marked as broken and skipped:

- netbox_4_4

  :x: 1 package failed to build:

- netboxPlugins.netbox-custom-objects

  :white_check_mark: 27 packages built:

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
- python313Packages.django-oauth-toolkit
- python313Packages.drf-spectacular
- python313Packages.drf-standardized-errors
- python313Packages.netbox-bgp
- python313Packages.netbox-documents
- python313Packages.netbox-plugin-prometheus-sd
- python313Packages.netbox-reorder-rack
- python313Packages.netbox-routing
- python314Packages.django-oauth-toolkit
- python314Packages.drf-spectacular
- python314Packages.drf-standardized-errors
- tandoor-recipes
