From: "71rd" <71rd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nginx: add libxcrypt to fix hashed basic auth without perl
Date: Wed, 28 Oct 2026 17:00:58 +0000
Message-ID: <580128.c6475354472@nixpkgs.nixlore.dev>
In-Reply-To: <580128@nixpkgs.nixlore.dev>
References: <580128@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580128#issuecomment-6475354472
X-GitHub-Login: 71rd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review`
Commit: `85857cb187b504859dcea5bff800e579c23bc7a0`

---
### `x86_64-linux`

  ❌ 2 packages failed to build:

- python313Packages.devpi-web
- python314Packages.devpi-web

  ✅ 11 packages built:

- angie
- devpi-client
- devpi-server
- nginx (nginxStable)
- nginxMainline
- openresty
- python313Packages.devpi-ldap
- python313Packages.devpi-server
- python314Packages.devpi-ldap
- python314Packages.devpi-server
- tests.testers.lycheeLinkCheck.network
