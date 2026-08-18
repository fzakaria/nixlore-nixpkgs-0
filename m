From: "benthecarman" <benthecarman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] lightning-pool: 0.6.4-beta -> 0.7.0-beta
Date: Tue, 18 Aug 2026 20:26:36 +0000
Message-ID: <554050@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554050
X-GitHub-Login: benthecarman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Updates Lightning Pool to the latest stable release.

Release notes: https://github.com/lightninglabs/pool/releases/tag/v0.7.0-beta

## Things done

- Built on platform(s)
  - [x] x86_64-linux
  - [ ] aarch64-linux
- [x] Built `pool` and `poold`
- [x] Ran the package check phase
- [x] Verified both binaries report `0.7.0-beta`

---
GitHub: https://github.com/NixOS/nixpkgs/pull/554050
base-commit: e2696ae5f1fa317765a1836eef8d73da0acbdd26
