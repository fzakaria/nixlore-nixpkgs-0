From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openapi-generator-cli: 7.25.0 -> 7.26.0
Date: Thu, 08 Oct 2026 01:29:57 +0000
Message-ID: <571281.c6050304411@nixpkgs.nixlore.dev>
In-Reply-To: <571281@nixpkgs.nixlore.dev>
References: <571281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571281#issuecomment-6050304411
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 571281 --additional-package openapi-generator-cli.tests`
Commit: `bc8f25e2e10c1b0d2c5d70038f608359dca05e4d`

---
### `x86_64-linux`

  :x: 7 packages failed to build:

- authentik
- authentik-outposts.ldap
- authentik-outposts.proxy
- authentik-outposts.radius
- openapi-generator-cli
- openapi-generator-cli.tests.example
- warpgate

---
### `aarch64-linux`

  :x: 7 packages failed to build:

- authentik
- authentik-outposts.ldap
- authentik-outposts.proxy
- authentik-outposts.radius
- openapi-generator-cli
- openapi-generator-cli.tests.example
- warpgate

---
### `aarch64-darwin`

  :white_check_mark: 1 test built:

- openapi-generator-cli.tests.example

  :white_check_mark: 2 packages built:

- openapi-generator-cli
- warpgate
