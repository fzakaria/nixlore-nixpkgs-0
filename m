From: "applePrincess" <applePrincess@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.daphne: 4.2.1 -> 4.2.2
Date: Sun, 07 Jun 2026 11:48:10 +0000
Message-ID: <529098.c4642417108@nixpkgs.nixlore.dev>
In-Reply-To: <529098@nixpkgs.nixlore.dev>
References: <529098@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529098#issuecomment-4642417108
X-GitHub-Login: applePrincess
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 529098`
Commit: [`96e401b2b780e6a8304b2bb4f0bdf6792b5d045c`](https://github.com/NixOS/nixpkgs/commit/96e401b2b780e6a8304b2bb4f0bdf6792b5d045c) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/96e401b2b780e6a8304b2bb4f0bdf6792b5d045c..pull/529098/head))
Merge: [`4d4c1aec556c10c1e1518bdd5a6a3b3f756dc18a`](https://github.com/NixOS/nixpkgs/commit/4d4c1aec556c10c1e1518bdd5a6a3b3f756dc18a)

Logs: https://github.com/applePrincess/nixpkgs-review-gha/actions/runs/27091394255

---
### `x86_64-linux`

  :fast_forward: 1 package marked as broken and skipped:

- netbox_4_4

  :x: 41 packages failed to build:

- authentik
- froide
- froide-govplan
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
- paperless-ngx
- python313Packages.channels
- python313Packages.channels-redis
- python313Packages.daphne
- python313Packages.strawberry-django
- python313Packages.strawberry-graphql
- python314Packages.channels
- python314Packages.channels-redis
- python314Packages.daphne
- python314Packages.netbox-bgp
- python314Packages.netbox-documents
- python314Packages.netbox-interface-synchronization
- python314Packages.netbox-plugin-prometheus-sd
- python314Packages.netbox-qrcode
- python314Packages.netbox-reorder-rack
- python314Packages.netbox-routing
- umap

---
### `aarch64-linux`

  :fast_forward: 1 package marked as broken and skipped:

- netbox_4_4

  :x: 41 packages failed to build:

- authentik
- froide
- froide-govplan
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
- paperless-ngx
- python313Packages.channels
- python313Packages.channels-redis
- python313Packages.daphne
- python313Packages.strawberry-django
- python313Packages.strawberry-graphql
- python314Packages.channels
- python314Packages.channels-redis
- python314Packages.daphne
- python314Packages.netbox-bgp
- python314Packages.netbox-documents
- python314Packages.netbox-interface-synchronization
- python314Packages.netbox-plugin-prometheus-sd
- python314Packages.netbox-qrcode
- python314Packages.netbox-reorder-rack
- python314Packages.netbox-routing
- umap

---
### `x86_64-darwin` (sandbox = relaxed)

  :fast_forward: 1 package marked as broken and skipped:

- netbox_4_4

  :x: 26 packages failed to build:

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
- paperless-ngx
- python313Packages.channels
- python313Packages.channels-redis
- python313Packages.daphne
- python313Packages.strawberry-django
- python313Packages.strawberry-graphql
- python314Packages.channels
- python314Packages.channels-redis
- python314Packages.daphne
- python314Packages.netbox-bgp
- python314Packages.netbox-plugin-prometheus-sd
- python314Packages.netbox-reorder-rack
- python314Packages.netbox-routing

---
### `aarch64-darwin` (sandbox = relaxed)

  :fast_forward: 1 package marked as broken and skipped:

- netbox_4_4

  :x: 29 packages failed to build:

- froide-govplan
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
- paperless-ngx
- python313Packages.channels
- python313Packages.channels-redis
- python313Packages.daphne
- python313Packages.strawberry-django
- python313Packages.strawberry-graphql
- python314Packages.channels
- python314Packages.channels-redis
- python314Packages.daphne
- python314Packages.netbox-bgp
- python314Packages.netbox-documents
- python314Packages.netbox-plugin-prometheus-sd
- python314Packages.netbox-reorder-rack
- python314Packages.netbox-routing
