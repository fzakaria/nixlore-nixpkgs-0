From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libsodium: enable strictDeps, __structuredAttrs
Date: Mon, 19 Oct 2026 06:36:49 +0000
Message-ID: <575697.c6261256979@nixpkgs.nixlore.dev>
In-Reply-To: <575697@nixpkgs.nixlore.dev>
References: <575697@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575697#issuecomment-6261256979
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 575697 --checkout commit --package libsodium.passthru.tests --package libsodium --package python3Packages.pynacl`
Commit: `9aced67273bbf9797a6bd90561f794dceac13a09`

---
### `x86_64-linux`

  ✅ 1 test built:

- libsodium.passthru.tests.pkg-config

  ✅ 2 packages built:

- libsodium
- python3Packages.pynacl

---
### `aarch64-linux`

  ✅ 1 test built:

- libsodium.passthru.tests.pkg-config

  ✅ 2 packages built:

- libsodium
- python3Packages.pynacl

---
### `aarch64-darwin`

  ❌ 1 package failed to build:

- python3Packages.pynacl

  ✅ 1 test built:

- libsodium.passthru.tests.pkg-config

  ✅ 1 package built:

- libsodium
