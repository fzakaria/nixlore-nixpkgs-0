From: "SuperSandroBot" <SuperSandroBot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.mkdocstrings: 1.0.4 -> 1.0.6
Date: Mon, 03 Aug 2026 10:39:54 +0000
Message-ID: <541372.c5165302558@nixpkgs.nixlore.dev>
In-Reply-To: <541372@nixpkgs.nixlore.dev>
References: <541372@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541372#issuecomment-5165302558
X-GitHub-Login: SuperSandroBot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`d38b08f`](https://github.com/Defelo/nixpkgs-review-gha/commit/d38b08f110875ab5d71a2c3f9f316e7c28d16c40))

Command: `nixpkgs-review pr 541372`
Commit: [`0a1aeca7c9dc90239bb425f4d4d922bd7e474ee7`](https://github.com/NixOS/nixpkgs/commit/0a1aeca7c9dc90239bb425f4d4d922bd7e474ee7) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/0a1aeca7c9dc90239bb425f4d4d922bd7e474ee7..pull/541372/head))
Merge: [`0bb324ab150cf35e8264a480ecbac1a84e7820c7`](https://github.com/NixOS/nixpkgs/commit/0bb324ab150cf35e8264a480ecbac1a84e7820c7)

Logs: https://github.com/SuperSandro2000/nixpkgs-review-gha/actions/runs/30805500076/attempts/1

---
### `x86_64-linux`

  :fast_forward: 1 package marked as broken and skipped:

- netbox_4_4

  :x: 8 packages failed to build:

- ha-mcp
- mcp-nixos
- music-assistant
- netboxPlugins.netbox-custom-objects
- oterm
- python314Packages.fastmcp
- python314Packages.pylitterbot
- tests.home-assistant-components.litterrobot

  :white_check_mark: 50 packages built:

- adscan
- copier
- lasuite-docs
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
- python313Packages.canals
- python313Packages.copier
- python313Packages.copier-template-tester
- python313Packages.fastmcp
- python313Packages.griffecli
- python313Packages.griffelib
- python313Packages.mkdocstrings
- python313Packages.mkdocstrings-python
- python313Packages.netbox-bgp
- python313Packages.netbox-documents
- python313Packages.netbox-interface-synchronization
- python313Packages.netbox-plugin-prometheus-sd
- python313Packages.netbox-qrcode
- python313Packages.netbox-reorder-rack
- python313Packages.netbox-routing
- python313Packages.openai-agents
- python313Packages.pydantic-ai-slim
- python313Packages.pylitterbot
- python314Packages.canals
- python314Packages.copier
- python314Packages.copier-template-tester
- python314Packages.griffecli
- python314Packages.griffelib
- python314Packages.mkdocstrings
- python314Packages.mkdocstrings-python
- python314Packages.openai-agents
- python314Packages.pydantic-ai-slim

---
### `aarch64-linux`

  :fast_forward: 1 package marked as broken and skipped:

- netbox_4_4

  :x: 9 packages failed to build:

- adscan
- ha-mcp
- mcp-nixos
- music-assistant
- netboxPlugins.netbox-custom-objects
- oterm
- python314Packages.fastmcp
- python314Packages.pylitterbot
- tests.home-assistant-components.litterrobot

  :white_check_mark: 49 packages built:

- copier
- lasuite-docs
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
- python313Packages.canals
- python313Packages.copier
- python313Packages.copier-template-tester
- python313Packages.fastmcp
- python313Packages.griffecli
- python313Packages.griffelib
- python313Packages.mkdocstrings
- python313Packages.mkdocstrings-python
- python313Packages.netbox-bgp
- python313Packages.netbox-documents
- python313Packages.netbox-interface-synchronization
- python313Packages.netbox-plugin-prometheus-sd
- python313Packages.netbox-qrcode
- python313Packages.netbox-reorder-rack
- python313Packages.netbox-routing
- python313Packages.openai-agents
- python313Packages.pydantic-ai-slim
- python313Packages.pylitterbot
- python314Packages.canals
- python314Packages.copier
- python314Packages.copier-template-tester
- python314Packages.griffecli
- python314Packages.griffelib
- python314Packages.mkdocstrings
- python314Packages.mkdocstrings-python
- python314Packages.openai-agents
- python314Packages.pydantic-ai-slim

---
### `aarch64-darwin` (sandbox = relaxed)

  :fast_forward: 1 package marked as broken and skipped:

- netbox_4_4

  :x: 4 packages failed to build:

- netboxPlugins.netbox-custom-objects
- python313Packages.fastmcp
- python313Packages.pylitterbot
- python314Packages.pylitterbot

  :white_check_mark: 41 packages built:

- copier
- ha-mcp
- mcp-nixos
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
- oterm
- python313Packages.canals
- python313Packages.copier
- python313Packages.copier-template-tester
- python313Packages.griffecli
- python313Packages.griffelib
- python313Packages.mkdocstrings
- python313Packages.mkdocstrings-python
- python313Packages.netbox-bgp
- python313Packages.netbox-documents
- python313Packages.netbox-plugin-prometheus-sd
- python313Packages.netbox-reorder-rack
- python313Packages.netbox-routing
- python313Packages.openai-agents
- python313Packages.pydantic-ai-slim
- python314Packages.canals
- python314Packages.copier
- python314Packages.copier-template-tester
- python314Packages.fastmcp
- python314Packages.griffecli
- python314Packages.griffelib
- python314Packages.mkdocstrings
- python314Packages.mkdocstrings-python
- python314Packages.openai-agents
- python314Packages.pydantic-ai-slim
