From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python313Packages.daphne: 4.1.2 -> 4.2.1
Date: Sun, 21 Sep 2025 23:25:50 +0000
Message-ID: <444986.c3316337294@nixpkgs.nixlore.dev>
In-Reply-To: <444986@nixpkgs.nixlore.dev>
References: <444986@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444986#issuecomment-3316337294
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 444986`
Commit: [`9e9946618238b6aab49b07bcb1cd16b5cfad4749`](https://github.com/NixOS/nixpkgs/commit/9e9946618238b6aab49b07bcb1cd16b5cfad4749) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/9e9946618238b6aab49b07bcb1cd16b5cfad4749..pull/444986/head))
Merge: [`9aea1da9118c17334f65dfd1ee91548a81474f43`](https://github.com/NixOS/nixpkgs/commit/9aea1da9118c17334f65dfd1ee91548a81474f43)

Logs: https://github.com/mdaniels5757/nixpkgs-review-gha/actions/runs/17900046862

---
### `x86_64-linux`

  :fast_forward: 2 packages marked as broken and skipped:

- netbox_4_1
- netbox_4_2

  :x: 1 package failed to build:

- authentik

  :white_check_mark: 67 packages built:

- froide (python313Packages.froide)
- froide-govplan
- froide-govplan.dist
- froide.dist (python313Packages.froide.dist)
- netbox (netbox_4_3)
- paperless-ngx
- paperless-ngx.dist
- python312Packages.channels
- python312Packages.channels-redis
- python312Packages.channels-redis.dist
- python312Packages.channels.dist
- python312Packages.daphne
- python312Packages.daphne.dist
- python312Packages.froide
- python312Packages.froide.dist
- python312Packages.netbox-bgp
- python312Packages.netbox-bgp.dist
- python312Packages.netbox-documents
- python312Packages.netbox-documents.dist
- python312Packages.netbox-interface-synchronization
- python312Packages.netbox-interface-synchronization.dist
- python312Packages.netbox-plugin-prometheus-sd
- python312Packages.netbox-plugin-prometheus-sd.dist
- python312Packages.netbox-qrcode
- python312Packages.netbox-qrcode.dist
- python312Packages.netbox-reorder-rack
- python312Packages.netbox-reorder-rack.dist
- python312Packages.netbox-routing
- python312Packages.netbox-routing.dist
- python312Packages.strawberry-django
- python312Packages.strawberry-django.dist
- python312Packages.strawberry-graphql
- python312Packages.strawberry-graphql.dist
- python313Packages.channels
- python313Packages.channels-redis
- python313Packages.channels-redis.dist
- python313Packages.channels.dist
- python313Packages.daphne
- python313Packages.daphne.dist
- python313Packages.netbox-attachments
- python313Packages.netbox-attachments.dist
- python313Packages.netbox-bgp
- python313Packages.netbox-bgp.dist
- python313Packages.netbox-contract
- python313Packages.netbox-contract.dist
- python313Packages.netbox-documents
- python313Packages.netbox-documents.dist
- python313Packages.netbox-floorplan-plugin
- python313Packages.netbox-floorplan-plugin.dist
- python313Packages.netbox-interface-synchronization
- python313Packages.netbox-interface-synchronization.dist
- python313Packages.netbox-napalm-plugin
- python313Packages.netbox-napalm-plugin.dist
- python313Packages.netbox-plugin-prometheus-sd
- python313Packages.netbox-plugin-prometheus-sd.dist
- python313Packages.netbox-qrcode
- python313Packages.netbox-qrcode.dist
- python313Packages.netbox-reorder-rack
- python313Packages.netbox-reorder-rack.dist
- python313Packages.netbox-routing
- python313Packages.netbox-routing.dist
- python313Packages.netbox-topology-views
- python313Packages.netbox-topology-views.dist
- python313Packages.strawberry-django
- python313Packages.strawberry-django.dist
- python313Packages.strawberry-graphql
- python313Packages.strawberry-graphql.dist

---
### `aarch64-linux`

  :fast_forward: 2 packages marked as broken and skipped:

- netbox_4_1
- netbox_4_2

  :white_check_mark: 68 packages built:

- authentik
- froide (python313Packages.froide)
- froide-govplan
- froide-govplan.dist
- froide.dist (python313Packages.froide.dist)
- netbox (netbox_4_3)
- paperless-ngx
- paperless-ngx.dist
- python312Packages.channels
- python312Packages.channels-redis
- python312Packages.channels-redis.dist
- python312Packages.channels.dist
- python312Packages.daphne
- python312Packages.daphne.dist
- python312Packages.froide
- python312Packages.froide.dist
- python312Packages.netbox-bgp
- python312Packages.netbox-bgp.dist
- python312Packages.netbox-documents
- python312Packages.netbox-documents.dist
- python312Packages.netbox-interface-synchronization
- python312Packages.netbox-interface-synchronization.dist
- python312Packages.netbox-plugin-prometheus-sd
- python312Packages.netbox-plugin-prometheus-sd.dist
- python312Packages.netbox-qrcode
- python312Packages.netbox-qrcode.dist
- python312Packages.netbox-reorder-rack
- python312Packages.netbox-reorder-rack.dist
- python312Packages.netbox-routing
- python312Packages.netbox-routing.dist
- python312Packages.strawberry-django
- python312Packages.strawberry-django.dist
- python312Packages.strawberry-graphql
- python312Packages.strawberry-graphql.dist
- python313Packages.channels
- python313Packages.channels-redis
- python313Packages.channels-redis.dist
- python313Packages.channels.dist
- python313Packages.daphne
- python313Packages.daphne.dist
- python313Packages.netbox-attachments
- python313Packages.netbox-attachments.dist
- python313Packages.netbox-bgp
- python313Packages.netbox-bgp.dist
- python313Packages.netbox-contract
- python313Packages.netbox-contract.dist
- python313Packages.netbox-documents
- python313Packages.netbox-documents.dist
- python313Packages.netbox-floorplan-plugin
- python313Packages.netbox-floorplan-plugin.dist
- python313Packages.netbox-interface-synchronization
- python313Packages.netbox-interface-synchronization.dist
- python313Packages.netbox-napalm-plugin
- python313Packages.netbox-napalm-plugin.dist
- python313Packages.netbox-plugin-prometheus-sd
- python313Packages.netbox-plugin-prometheus-sd.dist
- python313Packages.netbox-qrcode
- python313Packages.netbox-qrcode.dist
- python313Packages.netbox-reorder-rack
- python313Packages.netbox-reorder-rack.dist
- python313Packages.netbox-routing
- python313Packages.netbox-routing.dist
- python313Packages.netbox-topology-views
- python313Packages.netbox-topology-views.dist
- python313Packages.strawberry-django
- python313Packages.strawberry-django.dist
- python313Packages.strawberry-graphql
- python313Packages.strawberry-graphql.dist

---
### `x86_64-darwin` (sandbox = true)

  :fast_forward: 2 packages marked as broken and skipped:

- netbox_4_1
- netbox_4_2

  :white_check_mark: 45 packages built:

- froide-govplan
- froide-govplan.dist
- netbox (netbox_4_3)
- python312Packages.channels
- python312Packages.channels-redis
- python312Packages.channels-redis.dist
- python312Packages.channels.dist
- python312Packages.daphne
- python312Packages.daphne.dist
- python312Packages.netbox-bgp
- python312Packages.netbox-bgp.dist
- python312Packages.netbox-documents
- python312Packages.netbox-documents.dist
- python312Packages.netbox-plugin-prometheus-sd
- python312Packages.netbox-plugin-prometheus-sd.dist
- python312Packages.netbox-reorder-rack
- python312Packages.netbox-reorder-rack.dist
- python312Packages.netbox-routing
- python312Packages.netbox-routing.dist
- python312Packages.strawberry-django
- python312Packages.strawberry-django.dist
- python312Packages.strawberry-graphql
- python312Packages.strawberry-graphql.dist
- python313Packages.channels
- python313Packages.channels-redis
- python313Packages.channels-redis.dist
- python313Packages.channels.dist
- python313Packages.daphne
- python313Packages.daphne.dist
- python313Packages.netbox-bgp
- python313Packages.netbox-bgp.dist
- python313Packages.netbox-documents
- python313Packages.netbox-documents.dist
- python313Packages.netbox-floorplan-plugin
- python313Packages.netbox-floorplan-plugin.dist
- python313Packages.netbox-plugin-prometheus-sd
- python313Packages.netbox-plugin-prometheus-sd.dist
- python313Packages.netbox-reorder-rack
- python313Packages.netbox-reorder-rack.dist
- python313Packages.netbox-routing
- python313Packages.netbox-routing.dist
- python313Packages.strawberry-django
- python313Packages.strawberry-django.dist
- python313Packages.strawberry-graphql
- python313Packages.strawberry-graphql.dist

---
### `aarch64-darwin` (sandbox = true)

  :fast_forward: 2 packages marked as broken and skipped:

- netbox_4_1
- netbox_4_2

  :white_check_mark: 45 packages built:

- froide-govplan
- froide-govplan.dist
- netbox (netbox_4_3)
- python312Packages.channels
- python312Packages.channels-redis
- python312Packages.channels-redis.dist
- python312Packages.channels.dist
- python312Packages.daphne
- python312Packages.daphne.dist
- python312Packages.netbox-bgp
- python312Packages.netbox-bgp.dist
- python312Packages.netbox-documents
- python312Packages.netbox-documents.dist
- python312Packages.netbox-plugin-prometheus-sd
- python312Packages.netbox-plugin-prometheus-sd.dist
- python312Packages.netbox-reorder-rack
- python312Packages.netbox-reorder-rack.dist
- python312Packages.netbox-routing
- python312Packages.netbox-routing.dist
- python312Packages.strawberry-django
- python312Packages.strawberry-django.dist
- python312Packages.strawberry-graphql
- python312Packages.strawberry-graphql.dist
- python313Packages.channels
- python313Packages.channels-redis
- python313Packages.channels-redis.dist
- python313Packages.channels.dist
- python313Packages.daphne
- python313Packages.daphne.dist
- python313Packages.netbox-bgp
- python313Packages.netbox-bgp.dist
- python313Packages.netbox-documents
- python313Packages.netbox-documents.dist
- python313Packages.netbox-floorplan-plugin
- python313Packages.netbox-floorplan-plugin.dist
- python313Packages.netbox-plugin-prometheus-sd
- python313Packages.netbox-plugin-prometheus-sd.dist
- python313Packages.netbox-reorder-rack
- python313Packages.netbox-reorder-rack.dist
- python313Packages.netbox-routing
- python313Packages.netbox-routing.dist
- python313Packages.strawberry-django
- python313Packages.strawberry-django.dist
- python313Packages.strawberry-graphql
- python313Packages.strawberry-graphql.dist
