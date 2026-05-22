From: "tembleking" <tembleking@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] python3Packages.hypothesis-graphql: init at 0.12.0
Date: Fri, 22 May 2026 08:40:21 +0000
Message-ID: <522955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522955
X-GitHub-Login: tembleking
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adds the `hypothesis-graphql` Python library at 0.12.0. Property-based testing helpers for GraphQL, built on top of Hypothesis. Required as a transitive dependency for an upcoming `schemathesis` packaging effort.

<https://github.com/Stranger6667/hypothesis-graphql>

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
GitHub: https://github.com/NixOS/nixpkgs/pull/522955
base-commit: 1f5a62ea007185cc75f0596668d6824a052f06ed
