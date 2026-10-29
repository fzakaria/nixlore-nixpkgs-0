From: "SuperSandroBot" <SuperSandroBot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.keystoneauth1: fix tests on darwin with sandbox
Date: Thu, 29 Oct 2026 14:09:53 +0000
Message-ID: <580507.c6498952505@nixpkgs.nixlore.dev>
In-Reply-To: <580507@nixpkgs.nixlore.dev>
References: <580507@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580507#issuecomment-6498952505
X-GitHub-Login: SuperSandroBot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b97195b`](https://github.com/Defelo/nixpkgs-review-gha/commit/b97195bc0662f940a3114d15a5f177bbe093cc0e))

Command: `nixpkgs-review pr 580507`
Commit: [`f12dca2a434c94e711fbcc49790a527dddc1e3f9`](https://github.com/NixOS/nixpkgs/commit/f12dca2a434c94e711fbcc49790a527dddc1e3f9) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/f12dca2a434c94e711fbcc49790a527dddc1e3f9..pull/580507/head))
Merge: [`d719c84942a1a112cd50835117b38429aab46002`](https://github.com/NixOS/nixpkgs/commit/d719c84942a1a112cd50835117b38429aab46002)

Logs: https://github.com/SuperSandro2000/nixpkgs-review-gha/actions/runs/40884565778/attempts/1

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 2 packages failed to build:

- python313Packages.otcextensions
- python314Packages.otcextensions

  :white_check_mark: 65 packages built:

- barbicanclient
- glanceclient
- heatclient
- ironicclient
- magnumclient
- manilaclient
- mistralclient
- neutronclient
- openstackclient
- openstackclient-full
- prowler
- python313Packages.aodhclient
- python313Packages.keystoneauth1
- python313Packages.openstacksdk
- python313Packages.os-client-config
- python313Packages.osc-lib
- python313Packages.osc-placement
- python313Packages.python-barbicanclient
- python313Packages.python-cinderclient
- python313Packages.python-designateclient
- python313Packages.python-glanceclient
- python313Packages.python-heatclient
- python313Packages.python-ironicclient
- python313Packages.python-keystoneclient
- python313Packages.python-magnumclient
- python313Packages.python-manilaclient
- python313Packages.python-mistralclient
- python313Packages.python-neutronclient
- python313Packages.python-novaclient
- python313Packages.python-octaviaclient
- python313Packages.python-openstackclient
- python313Packages.python-swiftclient
- python313Packages.python-troveclient
- python313Packages.python-watcherclient
- python313Packages.python-zaqarclient
- python313Packages.python-zunclient
- python314Packages.aodhclient
- python314Packages.keystoneauth1
- python314Packages.openstacksdk
- python314Packages.os-client-config
- python314Packages.osc-lib
- python314Packages.osc-placement
- python314Packages.python-barbicanclient
- python314Packages.python-cinderclient
- python314Packages.python-designateclient
- python314Packages.python-glanceclient
- python314Packages.python-heatclient
- python314Packages.python-ironicclient
- python314Packages.python-keystoneclient
- python314Packages.python-magnumclient
- python314Packages.python-manilaclient
- python314Packages.python-mistralclient
- python314Packages.python-neutronclient
- python314Packages.python-novaclient
- python314Packages.python-octaviaclient
- python314Packages.python-openstackclient
- python314Packages.python-swiftclient
- python314Packages.python-troveclient
- python314Packages.python-watcherclient
- python314Packages.python-zaqarclient
- python314Packages.python-zunclient
- swiftclient
- troveclient
- watcherclient
- zunclient
