From: "dehylton" <dehylton@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] doc/nixos: fix postgres version in manual text
Date: Fri, 04 Dec 2026 20:51:41 +0000
Message-ID: <597648@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597648
X-GitHub-Login: dehylton
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261204205141.gU7rlUyMPTQlTL1RSOqRimEjHH0Fpkbvd-rplaWT7aw@z>

Amend description to match PostgreSQL version in the configuration example. The configuration code example showed v18, but the description of the example showed v14. This change merely makes the two version references match.

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[automation/AI policy]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy

---
GitHub: https://github.com/NixOS/nixpkgs/pull/597648
base-commit: 4246885e2ead69bb4dcad400fe27efc3ea3b2b4d
