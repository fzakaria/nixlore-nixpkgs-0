From: "felbinger" <felbinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] netboxPlugins: set structuredAttrs
Date: Fri, 29 May 2026 17:08:05 +0000
Message-ID: <525645.c4577825717@nixpkgs.nixlore.dev>
In-Reply-To: <525645@nixpkgs.nixlore.dev>
References: <525645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525645#issuecomment-4577825717
X-GitHub-Login: felbinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 525645`
Commit: [`53e34ccd1b01a3f788aae188c7af1e9c26cacfee`](https://github.com/NixOS/nixpkgs/commit/53e34ccd1b01a3f788aae188c7af1e9c26cacfee) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/53e34ccd1b01a3f788aae188c7af1e9c26cacfee..pull/525645/head))
Merge: [`2607b670398e5802fc47ff8a9c107252a69a10a4`](https://github.com/NixOS/nixpkgs/commit/2607b670398e5802fc47ff8a9c107252a69a10a4)

Logs: https://github.com/felbinger/nixpkgs-review-gha/actions/runs/26650447340

---
### `x86_64-linux`

  :white_check_mark: 24 packages built:

- netboxPlugins.netbox-attachments (python313Packages.netbox-attachments)
- netboxPlugins.netbox-bgp (python313Packages.netbox-bgp)
- netboxPlugins.netbox-config-backup
- netboxPlugins.netbox-contextmenus (python313Packages.netbox-contextmenus)
- netboxPlugins.netbox-contract (python313Packages.netbox-contract)
- netboxPlugins.netbox-dns (python313Packages.netbox-dns)
- netboxPlugins.netbox-documents (python313Packages.netbox-documents)
- netboxPlugins.netbox-floorplan-plugin (python313Packages.netbox-floorplan-plugin)
- netboxPlugins.netbox-interface-synchronization (python313Packages.netbox-interface-synchronization)
- netboxPlugins.netbox-napalm-plugin (python313Packages.netbox-napalm-plugin)
- netboxPlugins.netbox-plugin-prometheus-sd (python313Packages.netbox-plugin-prometheus-sd)
- netboxPlugins.netbox-qrcode (python313Packages.netbox-qrcode)
- netboxPlugins.netbox-reorder-rack (python313Packages.netbox-reorder-rack)
- netboxPlugins.netbox-routing (python313Packages.netbox-routing)
- netboxPlugins.netbox-topology-views (python313Packages.netbox-topology-views)
- python314Packages.netbox-bgp
- python314Packages.netbox-contextmenus
- python314Packages.netbox-dns
- python314Packages.netbox-documents
- python314Packages.netbox-interface-synchronization
- python314Packages.netbox-plugin-prometheus-sd
- python314Packages.netbox-qrcode
- python314Packages.netbox-reorder-rack
- python314Packages.netbox-routing

---
### `aarch64-linux`

  :white_check_mark: 24 packages built:

- netboxPlugins.netbox-attachments (python313Packages.netbox-attachments)
- netboxPlugins.netbox-bgp (python313Packages.netbox-bgp)
- netboxPlugins.netbox-config-backup
- netboxPlugins.netbox-contextmenus (python313Packages.netbox-contextmenus)
- netboxPlugins.netbox-contract (python313Packages.netbox-contract)
- netboxPlugins.netbox-dns (python313Packages.netbox-dns)
- netboxPlugins.netbox-documents (python313Packages.netbox-documents)
- netboxPlugins.netbox-floorplan-plugin (python313Packages.netbox-floorplan-plugin)
- netboxPlugins.netbox-interface-synchronization (python313Packages.netbox-interface-synchronization)
- netboxPlugins.netbox-napalm-plugin (python313Packages.netbox-napalm-plugin)
- netboxPlugins.netbox-plugin-prometheus-sd (python313Packages.netbox-plugin-prometheus-sd)
- netboxPlugins.netbox-qrcode (python313Packages.netbox-qrcode)
- netboxPlugins.netbox-reorder-rack (python313Packages.netbox-reorder-rack)
- netboxPlugins.netbox-routing (python313Packages.netbox-routing)
- netboxPlugins.netbox-topology-views (python313Packages.netbox-topology-views)
- python314Packages.netbox-bgp
- python314Packages.netbox-contextmenus
- python314Packages.netbox-dns
- python314Packages.netbox-documents
- python314Packages.netbox-interface-synchronization
- python314Packages.netbox-plugin-prometheus-sd
- python314Packages.netbox-qrcode
- python314Packages.netbox-reorder-rack
- python314Packages.netbox-routing

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 11 packages built:

- netboxPlugins.netbox-bgp (python313Packages.netbox-bgp)
- netboxPlugins.netbox-contextmenus (python313Packages.netbox-contextmenus)
- netboxPlugins.netbox-floorplan-plugin (python313Packages.netbox-floorplan-plugin)
- netboxPlugins.netbox-plugin-prometheus-sd (python313Packages.netbox-plugin-prometheus-sd)
- netboxPlugins.netbox-reorder-rack (python313Packages.netbox-reorder-rack)
- netboxPlugins.netbox-routing (python313Packages.netbox-routing)
- python314Packages.netbox-bgp
- python314Packages.netbox-contextmenus
- python314Packages.netbox-plugin-prometheus-sd
- python314Packages.netbox-reorder-rack
- python314Packages.netbox-routing

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 13 packages built:

- netboxPlugins.netbox-bgp (python313Packages.netbox-bgp)
- netboxPlugins.netbox-contextmenus (python313Packages.netbox-contextmenus)
- netboxPlugins.netbox-documents (python313Packages.netbox-documents)
- netboxPlugins.netbox-floorplan-plugin (python313Packages.netbox-floorplan-plugin)
- netboxPlugins.netbox-plugin-prometheus-sd (python313Packages.netbox-plugin-prometheus-sd)
- netboxPlugins.netbox-reorder-rack (python313Packages.netbox-reorder-rack)
- netboxPlugins.netbox-routing (python313Packages.netbox-routing)
- python314Packages.netbox-bgp
- python314Packages.netbox-contextmenus
- python314Packages.netbox-documents
- python314Packages.netbox-plugin-prometheus-sd
- python314Packages.netbox-reorder-rack
- python314Packages.netbox-routing
