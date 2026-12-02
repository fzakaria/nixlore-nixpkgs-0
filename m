From: "brambuijs" <brambuijs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] proton-pass-cli: 2.7.1 -> 2.8.0
Date: Wed, 02 Dec 2026 16:10:17 +0000
Message-ID: <596691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596691
X-GitHub-Login: brambuijs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/protonpass/pass-cli/releases/tag/2.8.0

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- [x] Tested basic functionality of all binary files (`vault list` and `item list` with an existing login; versionCheckHook passes)
- [x] Fits CONTRIBUTING.md

---
GitHub: https://github.com/NixOS/nixpkgs/pull/596691
base-commit: 625d42746af86f7b6905998e09483d22adae7333
