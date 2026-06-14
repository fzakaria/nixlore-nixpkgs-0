From: "a-kenji" <a-kenji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/syncthing: fix folder device ID name resolution
Date: Sun, 14 Jun 2026 20:27:05 +0000
Message-ID: <531772.c4702955299@nixpkgs.nixlore.dev>
In-Reply-To: <531772@nixpkgs.nixlore.dev>
References: <531772@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531772#issuecomment-4702955299
X-GitHub-Login: a-kenji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 531772 --additional-package nixosTests.syncthing --additional-package nixosTests.syncthing-guiPassword --additional-package nixosTests.syncthing-many-devices --additional-package nixosTests.syncthing-no-settings --additional-package nixosTests.syncthing-folders --additional-package nixosTests.syncthing-init --additional-package nixosTests.syncthing-relay --additional-package nixosTests.syncthing-defaults --additional-package nixosTests.syncthing-guiPasswordFile`
Commit: `d97b4997f8b4c9a6e86c43cc9e364c8be5a8a656`

---
### `x86_64-linux`

  :fast_forward: 2 packages blacklisted:

- nixos-install-tools
- tests.nixos-functions.nixos-test

  :white_check_mark: 9 tests built:

- nixosTests.syncthing
- nixosTests.syncthing-defaults
- nixosTests.syncthing-folders
- nixosTests.syncthing-guiPassword
- nixosTests.syncthing-guiPasswordFile
- nixosTests.syncthing-init
- nixosTests.syncthing-many-devices
- nixosTests.syncthing-no-settings
- nixosTests.syncthing-relay
