From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nginx: 1.30.2 -> 1.30.3; nginxMainline: 1.31.1 -> 1.31.2
Date: Thu, 18 Jun 2026 21:22:18 +0000
Message-ID: <533009.c4746237818@nixpkgs.nixlore.dev>
In-Reply-To: <533009@nixpkgs.nixlore.dev>
References: <533009@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533009#issuecomment-4746237818
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 533009`
Commit: `ff3edfc4dbafa1a1d92d8be2292c7f3b2dfa6451`

---
### `x86_64-linux`

  :x: 10 packages failed to build:

- devpi-client
- devpi-server
- nginxShibboleth
- python313Packages.devpi-ldap
- python313Packages.devpi-server
- python313Packages.devpi-web
- python314Packages.devpi-ldap
- python314Packages.devpi-server
- python314Packages.devpi-web
- tests.testers.lycheeLinkCheck.network

  :white_check_mark: 2 packages built:

- nginx
- nginxMainline
