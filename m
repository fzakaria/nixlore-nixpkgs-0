From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openapi-generator-cli: 7.22.0 -> 7.23.0
Date: Mon, 22 Jun 2026 10:19:31 +0000
Message-ID: <532169.c4767256790@nixpkgs.nixlore.dev>
In-Reply-To: <532169@nixpkgs.nixlore.dev>
References: <532169@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532169#issuecomment-4767256790
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 532169 --additional-package openapi-generator-cli.passthru.tests`
Commit: `0edba6153bfc7d5471a57b12223d9c68616b54ce`

---
### `x86_64-linux`

  :x: 2 packages failed to build:

- authentik
- warpgate

  :white_check_mark: 5 packages built:

- authentik-outposts.ldap
- authentik-outposts.proxy
- authentik-outposts.radius
- openapi-generator-cli
- openapi-generator-cli.passthru.tests.example

---
### `aarch64-linux`

  :x: 2 packages failed to build:

- authentik
- warpgate

  :white_check_mark: 5 packages built:

- authentik-outposts.ldap
- authentik-outposts.proxy
- authentik-outposts.radius
- openapi-generator-cli
- openapi-generator-cli.passthru.tests.example

---
### `aarch64-darwin`

  :x: 1 package failed to build:

- warpgate

  :white_check_mark: 2 packages built:

- openapi-generator-cli
- openapi-generator-cli.passthru.tests.example
