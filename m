From: "Vinetos" <Vinetos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.aodhclient: 3.10.1 -> 3.11.0, rename from python3Packages.python-aodhclient to match python metadata
Date: Tue, 28 Jul 2026 15:07:34 +0000
Message-ID: <546717.c5105917415@nixpkgs.nixlore.dev>
In-Reply-To: <546717@nixpkgs.nixlore.dev>
References: <546717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546717#issuecomment-5105917415
X-GitHub-Login: Vinetos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 546717`
Commit: `41bf54189f87824acfb8c5ce7479ea3511154c2d`

---
### `x86_64-linux`

  :white_check_mark: 3 packages built:

- openstackclient-full
- python313Packages.aodhclient
- python314Packages.aodhclient
```
> openstack alarming capabilities list

+---------------+----------------------------------------------------------------------------------------------------------------------------------------+
| Field         | Value                                                                                                                                  |
+---------------+----------------------------------------------------------------------------------------------------------------------------------------+
| api           | {'alarms:history:query:complex': True, 'alarms:history:query:simple': True, 'alarms:query:complex': True, 'alarms:query:simple': True} |
| alarm_storage | {'storage:production_ready': True}                                                                                                     |
+---------------+----------------------------------------------------------------------------------------------------------------------------------------+
```
