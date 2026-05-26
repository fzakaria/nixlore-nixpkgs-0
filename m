From: "Vinetos" <Vinetos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.openstack*: updates
Date: Tue, 26 May 2026 17:46:04 +0000
Message-ID: <522035.c4547057650@nixpkgs.nixlore.dev>
In-Reply-To: <522035@nixpkgs.nixlore.dev>
References: <522035@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522035#issuecomment-4547057650
X-GitHub-Login: Vinetos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 522035`
Commit: `109fd85d863082902b7692f7a7b68538f47bc077`

---
### `x86_64-linux`

  :white_check_mark: 92 packages built:

- glanceclient (python313Packages.python-glanceclient)
- glanceclient.dist (python313Packages.python-glanceclient.dist)
- heatclient (python313Packages.python-heatclient)
- heatclient.dist (python313Packages.python-heatclient.dist)
- ironicclient (python313Packages.python-ironicclient)
- ironicclient.dist (python313Packages.python-ironicclient.dist)
- magnumclient (python313Packages.python-magnumclient)
- magnumclient.dist (python313Packages.python-magnumclient.dist)
- manilaclient (python313Packages.python-manilaclient)
- manilaclient.dist (python313Packages.python-manilaclient.dist)
- mistralclient (python313Packages.python-mistralclient)
- mistralclient.dist (python313Packages.python-mistralclient.dist)
- neutronclient (python313Packages.python-neutronclient)
- neutronclient.dist (python313Packages.python-neutronclient.dist)
- openstackclient (python313Packages.python-openstackclient)
- openstackclient-full
- openstackclient-full.dist
- openstackclient.dist (python313Packages.python-openstackclient.dist)
- python313Packages.openstacksdk
- python313Packages.openstacksdk.dist
- python313Packages.openstacksdk.man
- python313Packages.os-client-config
- python313Packages.os-client-config.dist
- python313Packages.osc-lib
- python313Packages.osc-lib.dist
- python313Packages.osc-placement
- python313Packages.osc-placement.dist
- python313Packages.python-aodhclient
- python313Packages.python-aodhclient.dist
- python313Packages.python-designateclient
- python313Packages.python-designateclient.dist
- python313Packages.python-novaclient
- python313Packages.python-novaclient.dist
- python313Packages.python-octaviaclient
- python313Packages.python-octaviaclient.dist
- python313Packages.python-otcextensions
- python313Packages.python-otcextensions.dist
- swiftclient (python313Packages.python-swiftclient)
- swiftclient.dist (python313Packages.python-swiftclient.dist)
- troveclient (python313Packages.python-troveclient)
- troveclient.dist (python313Packages.python-troveclient.dist)
- watcherclient (python313Packages.python-watcherclient)
- watcherclient.dist (python313Packages.python-watcherclient.dist)
- python313Packages.python-zaqarclient
- python313Packages.python-zaqarclient.dist
- zunclient (python313Packages.python-zunclient)
- zunclient.dist (python313Packages.python-zunclient.dist)
- python314Packages.openstacksdk
- python314Packages.openstacksdk.dist
- python314Packages.openstacksdk.man
- python314Packages.os-client-config
- python314Packages.os-client-config.dist
- python314Packages.osc-lib
- python314Packages.osc-lib.dist
- python314Packages.osc-placement
- python314Packages.osc-placement.dist
- python314Packages.python-aodhclient
- python314Packages.python-aodhclient.dist
- python314Packages.python-designateclient
- python314Packages.python-designateclient.dist
- python314Packages.python-glanceclient
- python314Packages.python-glanceclient.dist
- python314Packages.python-heatclient
- python314Packages.python-heatclient.dist
- python314Packages.python-ironicclient
- python314Packages.python-ironicclient.dist
- python314Packages.python-magnumclient
- python314Packages.python-magnumclient.dist
- python314Packages.python-manilaclient
- python314Packages.python-manilaclient.dist
- python314Packages.python-mistralclient
- python314Packages.python-mistralclient.dist
- python314Packages.python-neutronclient
- python314Packages.python-neutronclient.dist
- python314Packages.python-novaclient
- python314Packages.python-novaclient.dist
- python314Packages.python-octaviaclient
- python314Packages.python-octaviaclient.dist
- python314Packages.python-openstackclient
- python314Packages.python-openstackclient.dist
- python314Packages.python-otcextensions
- python314Packages.python-otcextensions.dist
- python314Packages.python-swiftclient
- python314Packages.python-swiftclient.dist
- python314Packages.python-troveclient
- python314Packages.python-troveclient.dist
- python314Packages.python-watcherclient
- python314Packages.python-watcherclient.dist
- python314Packages.python-zaqarclient
- python314Packages.python-zaqarclient.dist
- python314Packages.python-zunclient
- python314Packages.python-zunclient.dist
```
openstack server list
+-------------------------+-------------------------+---------+-------------------------+---------------------------+----------------------+
| ID                      | Name                    | Status  | Networks                | Image                     | Flavor               |
+-------------------------+-------------------------+---------+-------------------------+---------------------------+----------------------+
| 77799251-8a25-4bf9-     | pck-9l3cbp2-p8j-gjzhx-  | ACTIVE  | k8s-clusterapi-cluster- | Kaas Ubuntu 2404 Kube     | a1-ram2-disk20-perf1 |
| 9ab0-c900dc464e51       | kshdx                   |         | pck-9l3cbp2-pck-        | V1.35                     |                      |
|                         |                         |         | 9l3cbp2=172.21.3.66     |                           |                      |
| 2d702ff0-320e-47cf-     | pck-                    | ACTIVE  | k8s-clusterapi-cluster- | Kaas Ubuntu 2404 Kube     | a1-ram2-disk20-perf1 |
| 83cf-47b627e86fd0       | cuzsb7g-po3-89f8g-tbxqt |         | pck-cuzsb7g-pck-        | V1.35                     |                      |
|                         |                         |         | cuzsb7g=172.21.0.224    |                           |                      |
| 38f2c3d0-745b-4160-     | pck-                    | ACTIVE  | k8s-clusterapi-cluster- | Kaas Ubuntu 2404 Kube     | a1-ram2-disk20-perf1 |
| 9c52-fd33620ca715       | cuzsb7g-po3-89f8g-24ltt |         | pck-cuzsb7g-pck-        | V1.35                     |                      |
|                         |                         |         | cuzsb7g=172.21.2.187    |                           |                      |
| 81ced3bb-7caf-423d-     | pck-                    | ACTIVE  | k8s-clusterapi-cluster- | Kaas Ubuntu 2404 Kube     | a1-ram2-disk20-perf1 |
| 8327-edfe5f67401c       | cuzsb7g-po3-89f8g-m7whr |         | pck-cuzsb7g-pck-        | V1.35                     |                      |
|                         |                         |         | cuzsb7g=172.21.2.146    |                           |                      |
| 25cd347a-7c11-4479-     | vinetos-l3-tools        | SHUTOFF | ext-net1=2001:1600:16:1 | N/A (booted from volume)  | a1-ram2-disk20-perf1 |
| 88fa-d2796de903be       |                         |         | 0::54c, 37.156.47.144   |                           |                      |
+-------------------------+-------------------------+---------+-------------------------+---------------------------+----------------------+

openstack image list
+--------------------------------------+-----------------------------------+--------+
| ID                                   | Name                              | Status |
+--------------------------------------+-----------------------------------+--------+
| 3fccb572-f8b4-4f60-8657-8b8f7cd35662 | Alpine Linux 3                    | active |
| 9953c821-ac20-479b-b314-4222827895ac | Amazon Linux 2                    | active |
| a7b7f418-3fc1-44b8-848e-59008319cc1c | Arch Linux                        | active |
| 729a58a3-bdf8-494b-aae4-26759db1e6ad | CentOS 7                          | active |
| 67cd7870-4969-43e8-8cd6-ee0fcb19befe | CentOS 8 Stream                   | active |
| 7a560c40-b72c-4c60-ad58-ee234fdaf6e1 | CentOS 9 Stream                   | active |
| 7227b579-430a-4c5c-a94a-c3f20e53cebf | CirrOS                            | active |
| 86e5f6d3-7987-456a-ba21-052d89e05b00 | Debian 10 buster                  | active |
| f97f83ac-32da-47b2-8baa-8aea7efb4598 | Debian 11 bullseye                | active |
```
....
