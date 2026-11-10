From: "erictapen" <erictapen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] canaille: 0.3.6 -> 0.4.3, fix build
Date: Tue, 10 Nov 2026 22:19:30 +0000
Message-ID: <581494.c6780826080@nixpkgs.nixlore.dev>
In-Reply-To: <581494@nixpkgs.nixlore.dev>
References: <581494@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581494#issuecomment-6780826080
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 581494 --tests`
Commit: `4a63e7d5bb833673ff3140a446ec27fd8493b46f`

---
### `aarch64-linux`

  ⏩ 1 package marked as broken and skipped:

- nixos-install-tools.tests.nixos-tests.stratisRoot

  ⏩ 8 packages blacklisted:

- tests.nixos-functions.nixos-test
- nixos-install-tools
- nixos-install-tools.tests.nixos-install-help
- nixos-install-tools.tests.nixos-tests.simpleUefiSystemdBoot
- nixos-install-tools.tests.nixos-tests.simpleUefiGrub
- nixos-install-tools.tests.nixos-tests.gptAutoRoot
- nixos-install-tools.tests.nixos-tests.simpleUefiGrubSpecialisation
- nixos-install-tools.tests.nixos-tests.fullDiskEncryption

  ✅ 1 test built:

- canaille.tests.canaille

  ✅ 21 packages built:

- canaille
- python314Packages.scim2-tester
- python314Packages.wtforms-htmx
- python314Packages.wtforms-htmx-components
- python314Packages.wtforms_3_3
- python314Packages.flask-wtforms-htmx
- python314Packages.scim2-models
- python314Packages.scim2-client
- python313Packages.pytest-scim2-server
- python313Packages.wtforms-htmx
- python313Packages.wtforms_3_3
- python314Packages.pytest-scim2-server
- python314Packages.pytest-mysql
- python313Packages.scim2-server
- python313Packages.wtforms-htmx-components
- python313Packages.scim2-client
- python313Packages.scim2-models
- python313Packages.pytest-mysql
- python314Packages.scim2-server
- python313Packages.flask-wtforms-htmx
- python313Packages.scim2-tester
