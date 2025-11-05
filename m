From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.django_5_2: 5.2.7 -> 5.2.8
Date: Wed, 05 Nov 2025 16:53:43 +0000
Message-ID: <458852.c3492299248@nixpkgs.nixlore.dev>
In-Reply-To: <458852@nixpkgs.nixlore.dev>
References: <458852@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458852#issuecomment-3492299248
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 458852`
Commit: `d85b5d6e571d1033c52f141266987b16a315bdc9`

---
### `x86_64-linux`

  :fast_forward: 1 package marked as broken and skipped:

- netbox_4_2

  :x: 4 packages failed to build:

- python312Packages.django_5 (python312Packages.django_5_2)
- python312Packages.django_5.dist (python312Packages.django_5_2.dist)
- python312Packages.froide
- python312Packages.froide.dist

  :white_check_mark: 56 packages built:

- froide (python313Packages.froide)
- froide-govplan
- froide-govplan.dist
- froide.dist (python313Packages.froide.dist)
- glitchtip
- healthchecks
- lasuite-docs
- lasuite-docs.dist
- lasuite-meet
- lasuite-meet.dist
- netbox (netbox_4_3)
- paperless-ngx
- paperless-ngx.dist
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
- python313Packages.django_5 (python313Packages.django_5_2)
- python313Packages.django_5.dist (python313Packages.django_5_2.dist)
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
- weblate
- weblate.dist
- weblate.static

---

Error logs: `x86_64-linux`

python312Packages.django_5
<pre>Destroying test database for alias &#x27;other&#x27;...
Destroying test database for alias &#x27;other&#x27;...
Destroying test database for alias &#x27;other&#x27;...
Destroying test database for alias &#x27;other&#x27;...
Destroying test database for alias &#x27;other&#x27;...
Destroying test database for alias &#x27;other&#x27;...
Destroying test database for alias &#x27;other&#x27;...
Destroying test database for alias &#x27;other&#x27;...
Destroying test database for alias &#x27;other&#x27;...
Destroying test database for alias &#x27;other&#x27;...
Destroying test database for alias &#x27;other&#x27;...
Destroying test database for alias &#x27;other&#x27;...
Destroying test database for alias &#x27;other&#x27;...
Destroying test database for alias &#x27;other&#x27;...
Destroying test database for alias &#x27;other&#x27;...
Destroying test database for alias &#x27;other&#x27;...
Destroying test database for alias &#x27;other&#x27;...
Destroying test database for alias &#x27;other&#x27;...
Destroying test database for alias &#x27;other&#x27;...
Destroying test database for alias &#x27;other&#x27;...</pre>
