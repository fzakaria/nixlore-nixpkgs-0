From: "SuperSandroBot" <SuperSandroBot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.async-upnp-client: 0.46.2 -> 0.48.0
Date: Mon, 03 Aug 2026 10:34:28 +0000
Message-ID: <546227.c5165253819@nixpkgs.nixlore.dev>
In-Reply-To: <546227@nixpkgs.nixlore.dev>
References: <546227@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546227#issuecomment-5165253819
X-GitHub-Login: SuperSandroBot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`d38b08f`](https://github.com/Defelo/nixpkgs-review-gha/commit/d38b08f110875ab5d71a2c3f9f316e7c28d16c40))

Command: `nixpkgs-review pr 546227`
Commit: [`c7957c0d080717b3c11409ec631b00573fc78568`](https://github.com/NixOS/nixpkgs/commit/c7957c0d080717b3c11409ec631b00573fc78568) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/c7957c0d080717b3c11409ec631b00573fc78568..pull/546227/head))
Merge: [`9d588e742a7189404ec14ad558bc159345345a7f`](https://github.com/NixOS/nixpkgs/commit/9d588e742a7189404ec14ad558bc159345345a7f)

Logs: https://github.com/SuperSandro2000/nixpkgs-review-gha/actions/runs/30805514660/attempts/1

---
### `x86_64-linux`

  :x: 4 packages failed to build:

- home-assistant-custom-components.homematicip_local
- python313Packages.openhomedevice
- python314Packages.openhomedevice
- tests.home-assistant-components.upnp

  :white_check_mark: 25 packages built:

- music-assistant
- python313Packages.async-upnp-client
- python313Packages.devialet
- python313Packages.python-linkplay
- python313Packages.python-songpal
- python313Packages.wiim
- python314Packages.async-upnp-client
- python314Packages.devialet
- python314Packages.python-linkplay
- python314Packages.python-songpal
- python314Packages.wiim
- tests.home-assistant-components.braviatv
- tests.home-assistant-components.default_config
- tests.home-assistant-components.devialet
- tests.home-assistant-components.dlna_dmr
- tests.home-assistant-components.dlna_dms
- tests.home-assistant-components.linkplay
- tests.home-assistant-components.openhome
- tests.home-assistant-components.samsungtv
- tests.home-assistant-components.songpal
- tests.home-assistant-components.sonos
- tests.home-assistant-components.ssdp
- tests.home-assistant-components.wiim
- tests.home-assistant-components.yamaha_musiccast
- tests.home-assistant-components.yeelight

---
### `aarch64-linux`

  :x: 5 packages failed to build:

- music-assistant
- python313Packages.openhomedevice
- python314Packages.openhomedevice
- tests.home-assistant-components.sonos
- tests.home-assistant-components.upnp

  :white_check_mark: 24 packages built:

- home-assistant-custom-components.homematicip_local
- python313Packages.async-upnp-client
- python313Packages.devialet
- python313Packages.python-linkplay
- python313Packages.python-songpal
- python313Packages.wiim
- python314Packages.async-upnp-client
- python314Packages.devialet
- python314Packages.python-linkplay
- python314Packages.python-songpal
- python314Packages.wiim
- tests.home-assistant-components.braviatv
- tests.home-assistant-components.default_config
- tests.home-assistant-components.devialet
- tests.home-assistant-components.dlna_dmr
- tests.home-assistant-components.dlna_dms
- tests.home-assistant-components.linkplay
- tests.home-assistant-components.openhome
- tests.home-assistant-components.samsungtv
- tests.home-assistant-components.songpal
- tests.home-assistant-components.ssdp
- tests.home-assistant-components.wiim
- tests.home-assistant-components.yamaha_musiccast
- tests.home-assistant-components.yeelight

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 12 packages failed to build:

- python313Packages.async-upnp-client
- python313Packages.devialet
- python313Packages.openhomedevice
- python313Packages.python-linkplay
- python313Packages.python-songpal
- python313Packages.wiim
- python314Packages.async-upnp-client
- python314Packages.devialet
- python314Packages.openhomedevice
- python314Packages.python-linkplay
- python314Packages.python-songpal
- python314Packages.wiim
