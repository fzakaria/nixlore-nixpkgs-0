From: "SandaruKasa" <SandaruKasa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.unicodecsv: modernize and migrate to pyproject
Date: Fri, 22 May 2026 01:25:47 +0000
Message-ID: <522859.c4514152605@nixpkgs.nixlore.dev>
In-Reply-To: <522859@nixpkgs.nixlore.dev>
References: <522859@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522859#issuecomment-4514152605
X-GitHub-Login: SandaruKasa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 522859`
Commit: `559a00e1f5b6695b6c3e2e4c8d8fe70b37b527c7`

---
### `x86_64-linux`

  :fast_forward: 1 package marked as broken and skipped:

- netbox_4_4

  :x: 1 package failed to build:

- glitchtip

  :white_check_mark: 151 packages built:

- beets (python313Packages.beets)
- beets-minimal (python313Packages.beets-minimal)
- beets-minimal.dist (python313Packages.beets-minimal.dist)
- beets.dist (python313Packages.beets.dist)
- check50
- check50.dist
- compare50
- compare50.dist
- datadog-agent
- datadog-process-agent
- inventree
- inventree-part-import
- inventree-part-import.dist
- inventree.dist
- netbox (netbox_4_5)
- netboxPlugins.netbox-attachments (python313Packages.netbox-attachments)
- netboxPlugins.netbox-attachments.dist (python313Packages.netbox-attachments.dist)
- netboxPlugins.netbox-bgp (python313Packages.netbox-bgp)
- netboxPlugins.netbox-bgp.dist (python313Packages.netbox-bgp.dist)
- netboxPlugins.netbox-contract (python313Packages.netbox-contract)
- netboxPlugins.netbox-contract.dist (python313Packages.netbox-contract.dist)
- netboxPlugins.netbox-documents (python313Packages.netbox-documents)
- netboxPlugins.netbox-documents.dist (python313Packages.netbox-documents.dist)
- netboxPlugins.netbox-floorplan-plugin (python313Packages.netbox-floorplan-plugin)
- netboxPlugins.netbox-floorplan-plugin.dist (python313Packages.netbox-floorplan-plugin.dist)
- netboxPlugins.netbox-interface-synchronization (python313Packages.netbox-interface-synchronization)
- netboxPlugins.netbox-interface-synchronization.dist (python313Packages.netbox-interface-synchronization.dist)
- netboxPlugins.netbox-napalm-plugin (python313Packages.netbox-napalm-plugin)
- netboxPlugins.netbox-napalm-plugin.dist (python313Packages.netbox-napalm-plugin.dist)
- netboxPlugins.netbox-plugin-prometheus-sd (python313Packages.netbox-plugin-prometheus-sd)
- netboxPlugins.netbox-plugin-prometheus-sd.dist (python313Packages.netbox-plugin-prometheus-sd.dist)
- netboxPlugins.netbox-qrcode (python313Packages.netbox-qrcode)
- netboxPlugins.netbox-qrcode.dist (python313Packages.netbox-qrcode.dist)
- netboxPlugins.netbox-reorder-rack (python313Packages.netbox-reorder-rack)
- netboxPlugins.netbox-reorder-rack.dist (python313Packages.netbox-reorder-rack.dist)
- netboxPlugins.netbox-routing (python313Packages.netbox-routing)
- netboxPlugins.netbox-routing.dist (python313Packages.netbox-routing.dist)
- netboxPlugins.netbox-topology-views (python313Packages.netbox-topology-views)
- netboxPlugins.netbox-topology-views.dist (python313Packages.netbox-topology-views.dist)
- peering-manager
- pretalx
- pretalx.dist
- pretalx.static
- python313Packages.beetcamp
- python313Packages.beetcamp.dist
- python313Packages.beets-alternatives
- python313Packages.beets-alternatives.dist
- python313Packages.beets-audible
- python313Packages.beets-audible.dist
- python313Packages.django-import-export
- python313Packages.django-import-export.dist
- python313Packages.django-tables2
- python313Packages.django-tables2.dist
- python313Packages.epitran
- python313Packages.epitran.dist
- python313Packages.flask-admin
- python313Packages.flask-admin.dist
- python313Packages.jellyfish
- python313Packages.jellyfish.dist
- python313Packages.lib50
- python313Packages.lib50.dist
- python313Packages.panphon
- python313Packages.panphon.dist
- python313Packages.pylint-django
- python313Packages.pylint-django.dist
- python313Packages.python-registry
- python313Packages.python-registry.dist
- python313Packages.recordlinkage
- python313Packages.recordlinkage.dist
- python313Packages.rigour
- python313Packages.rigour.dist
- spyder (python313Packages.spyder)
- spyder.dist (python313Packages.spyder.dist)
- python313Packages.tablib
- python313Packages.tablib.dist
- python313Packages.textacy
- python313Packages.textacy.dist
- python313Packages.unicodecsv
- python313Packages.unicodecsv.dist
- python313Packages.us
- python313Packages.us.dist
- whispers (python313Packages.whispers)
- whispers.dist (python313Packages.whispers.dist)
- python314Packages.beetcamp
- python314Packages.beetcamp.dist
- python314Packages.beets
- python314Packages.beets-alternatives
- python314Packages.beets-alternatives.dist
- python314Packages.beets-audible
- python314Packages.beets-audible.dist
- python314Packages.beets-minimal
- python314Packages.beets-minimal.dist
- python314Packages.beets.dist
- python314Packages.django-import-export
- python314Packages.django-import-export.dist
- python314Packages.django-tables2
- python314Packages.django-tables2.dist
- python314Packages.epitran
- python314Packages.epitran.dist
- python314Packages.flask-admin
- python314Packages.flask-admin.dist
- python314Packages.jellyfish
- python314Packages.jellyfish.dist
- python314Packages.lib50
- python314Packages.lib50.dist
- python314Packages.netbox-bgp
- python314Packages.netbox-bgp.dist
- python314Packages.netbox-documents
- python314Packages.netbox-documents.dist
- python314Packages.netbox-interface-synchronization
- python314Packages.netbox-interface-synchronization.dist
- python314Packages.netbox-plugin-prometheus-sd
- python314Packages.netbox-plugin-prometheus-sd.dist
- python314Packages.netbox-qrcode
- python314Packages.netbox-qrcode.dist
- python314Packages.netbox-reorder-rack
- python314Packages.netbox-reorder-rack.dist
- python314Packages.netbox-routing
- python314Packages.netbox-routing.dist
- python314Packages.panphon
- python314Packages.panphon.dist
- python314Packages.pylint-django
- python314Packages.pylint-django.dist
- python314Packages.python-registry
- python314Packages.python-registry.dist
- python314Packages.recordlinkage
- python314Packages.recordlinkage.dist
- python314Packages.rigour
- python314Packages.rigour.dist
- python314Packages.spyder
- python314Packages.spyder.dist
- python314Packages.tablib
- python314Packages.tablib.dist
- python314Packages.unicodecsv
- python314Packages.unicodecsv.dist
- python314Packages.us
- python314Packages.us.dist
- python314Packages.whispers
- python314Packages.whispers.dist
- recon-ng
- recon-ng.dist
- redlist
- redlist.dist
- regrippy
- regrippy.dist
- submit50
- submit50.dist
- supergee
- swaggerhole
- swaggerhole.dist
- tandoor-recipes
