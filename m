From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.mcstatus: 12.2.1 -> 13.0.1
Date: Mon, 30 Mar 2026 21:27:39 +0000
Message-ID: <505064.r4033397889@nixpkgs.nixlore.dev>
In-Reply-To: <505064@nixpkgs.nixlore.dev>
References: <505064@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505064#pullrequestreview-4033397889
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't get why [`test_java_server_with_query_port_async`](https://github.com/py-mine/mcstatus/blob/92acd1973c83d1d6faf4420824e95a662c538042/tests/test_server.py#L150) didn't fail, but whatever, I guess. LGTM

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 505064`
Commit: `d73d2bd74e9becc162007be90be5ecbadb5b8621`

---
### `x86_64-linux`

  :white_check_mark: 5 packages built:

- mcstatus (python313Packages.mcstatus)
- mcstatus.dist (python313Packages.mcstatus.dist)
- python314Packages.mcstatus
- python314Packages.mcstatus.dist
- tests.home-assistant-component-tests.minecraft_server

---
### `aarch64-linux`

  :white_check_mark: 5 packages built:

- mcstatus (python313Packages.mcstatus)
- mcstatus.dist (python313Packages.mcstatus.dist)
- python314Packages.mcstatus
- python314Packages.mcstatus.dist
- tests.home-assistant-component-tests.minecraft_server

---
### `x86_64-darwin`

  :white_check_mark: 4 packages built:

- mcstatus (python313Packages.mcstatus)
- mcstatus.dist (python313Packages.mcstatus.dist)
- python314Packages.mcstatus
- python314Packages.mcstatus.dist

---
### `aarch64-darwin`

  :white_check_mark: 4 packages built:

- mcstatus (python313Packages.mcstatus)
- mcstatus.dist (python313Packages.mcstatus.dist)
- python314Packages.mcstatus
- python314Packages.mcstatus.dist
