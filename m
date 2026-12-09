From: "herbetom" <herbetom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] knot-dns: 3.6.2 -> 3.6.3
Date: Wed, 09 Dec 2026 13:54:34 +0000
Message-ID: <599809.c7553298943@nixpkgs.nixlore.dev>
In-Reply-To: <599809@nixpkgs.nixlore.dev>
References: <599809@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599809#issuecomment-7553298943
X-GitHub-Login: herbetom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 599809 --tests`
Commit: `89b3630e790831617ac09f50106b4d04c5f3e5d5`

---
### `x86_64-linux`

  ✅ 4 tests built:

- knot-dns.tests.deps
- knot-dns.tests.knot
- knot-dns.tests.kea
- knot-dns.tests.prometheus-exporter (prometheus-knot-exporter.tests.knot)

  ✅ 7 packages built:

- knot-dns
- knot-resolver_5 (knot-dns.tests.knot-resolver_5)
- knot-resolver-manager_6 (knot-dns.tests.knot-resolver-manager_6)
- knot-resolver_6
- prometheus-knot-exporter
- python314Packages.libknot
- python313Packages.libknot
