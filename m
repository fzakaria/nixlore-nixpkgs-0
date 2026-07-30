From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] octodns: 1.15.0 -> 1.21.1
Date: Thu, 30 Jul 2026 21:26:59 +0000
Message-ID: <505165.c5136437276@nixpkgs.nixlore.dev>
In-Reply-To: <505165@nixpkgs.nixlore.dev>
References: <505165@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505165#issuecomment-5136437276
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`d38b08f`](https://github.com/Defelo/nixpkgs-review-gha/commit/d38b08f110875ab5d71a2c3f9f316e7c28d16c40))

Command: `nixpkgs-review pr 505165`
Commit: [`0f55b264ddf3dfd0af3cd290498b88759fcf93d6`](https://github.com/NixOS/nixpkgs/commit/0f55b264ddf3dfd0af3cd290498b88759fcf93d6) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/0f55b264ddf3dfd0af3cd290498b88759fcf93d6..pull/505165/head))
Merge: [`3d5d9783754e2b1abd16344d4748e073cec96c71`](https://github.com/NixOS/nixpkgs/commit/3d5d9783754e2b1abd16344d4748e073cec96c71)

Triggered by @anthonyroussel (220084)
Logs: https://github.com/anthonyroussel/nixpkgs-review-gha/actions/runs/30583027715/attempts/1

---
### `x86_64-linux`
:x: 6 packages failed to build:

- octodns-providers.bind
- octodns-providers.gandi
- octodns-providers.hetzner
- octodns-providers.ovh
- octodns-providers.powerdns
- octodns-providers.transip
:white_check_mark: 4 packages built:

- octodns
- octodns-providers.cloudflare
- octodns-providers.ddns
- octodns-providers.desec

---
### `aarch64-linux`
:x: 6 packages failed to build:

- octodns-providers.bind
- octodns-providers.gandi
- octodns-providers.hetzner
- octodns-providers.ovh
- octodns-providers.powerdns
- octodns-providers.transip
:white_check_mark: 4 packages built:

- octodns
- octodns-providers.cloudflare
- octodns-providers.ddns
- octodns-providers.desec

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin` (sandbox = relaxed)
:x: 6 packages failed to build:

- octodns-providers.bind
- octodns-providers.gandi
- octodns-providers.hetzner
- octodns-providers.ovh
- octodns-providers.powerdns
- octodns-providers.transip
:white_check_mark: 4 packages built:

- octodns
- octodns-providers.cloudflare
- octodns-providers.ddns
- octodns-providers.desec
