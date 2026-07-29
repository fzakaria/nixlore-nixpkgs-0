From: "Vinetos" <Vinetos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.aodhclient: 3.10.1 -> 3.11.0, rename from python3Packages.python-aodhclient to match python metadata
Date: Wed, 29 Jul 2026 19:37:45 +0000
Message-ID: <546717.c5122660282@nixpkgs.nixlore.dev>
In-Reply-To: <546717@nixpkgs.nixlore.dev>
References: <546717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546717#issuecomment-5122660282
X-GitHub-Login: Vinetos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 546717`
Commit: `5b54e4bc0e7196bc71f2248062dac62e82864cea`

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
