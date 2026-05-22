From: "tembleking" <tembleking@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] python3Packages.hypothesis-jsonschema: init at 0.23.1
Date: Fri, 22 May 2026 08:36:51 +0000
Message-ID: <522951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522951
X-GitHub-Login: tembleking
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adds the `hypothesis-jsonschema` Python library at 0.23.1. Hypothesis strategies for JSON-Schema-based property testing. Required as a transitive dependency for an upcoming `schemathesis` packaging effort.

<https://github.com/python-jsonschema/hypothesis-jsonschema>

###### Things done

- Built on platform(s)
  - [ ] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [x] aarch64-darwin
- [x] For new packages: Added a release notes entry if relevant
- [x] Tested, as applicable:
  - [x] `nix-build`
- [x] Tested basic functionality
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/522951
base-commit: 6bbbfbcd719ae41b27a088efb68e5345b575dca2
