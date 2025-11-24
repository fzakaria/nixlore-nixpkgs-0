From: "pilif" <pilif@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] blackfire: 2.29.1 -> 2.29.7
Date: Mon, 24 Nov 2025 09:24:17 +0000
Message-ID: <464505@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464505
X-GitHub-Login: pilif
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

update backfire from 2.29.1 to 2.29.7 as provided by upstream. Reason for update is because this is the latest version that backfire ships together with their updated php probe with support for PHP 8.5

## Things done

- Built on platform:
  - [ ] x86_64-linux
  - [ ] aarch64-linux
  - [x] x86_64-darwin
  - [x] aarch64-darwin
- [x] Tested basic functionality of all binary files, usually in `./result/bin/`.
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/464505
base-commit: bb734a8cef1e6317c578c4f5b2c0f1d9b3385f94
