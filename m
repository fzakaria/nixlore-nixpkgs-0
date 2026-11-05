From: "mBornand" <mBornand@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dbus-broker: use systemdLibs instead of systemd
Date: Thu, 05 Nov 2026 07:07:21 +0000
Message-ID: <583222.c6651991447@nixpkgs.nixlore.dev>
In-Reply-To: <583222@nixpkgs.nixlore.dev>
References: <583222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583222#issuecomment-6651991447
X-GitHub-Login: mBornand
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 583222`
Commit: `eabd36bdadcf2e25d9298b5d72953b568773be79`

---
### `x86_64-linux`

  ⏩ 1 package blacklisted:

- tests.nixos-functions.nixos-test

  ✅ 2 tests built:

- nixosTests.simple-container
- nixosTests.simple-vm

  ✅ 5 packages built:

- dbus-broker
- tests.testers.nixosTest-example
- tests.trivial-builders.references
- tests.testers.lycheeLinkCheck.network
- tests.testers.runNixOSTest-example (tests.testers.runNixOSTest-extendNixOS)
