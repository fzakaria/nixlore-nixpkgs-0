From: "otavio" <otavio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] snagboot: 2.4 -> 2.6.1
Date: Sat, 16 May 2026 02:27:12 +0000
Message-ID: <520699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520699
X-GitHub-Login: otavio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Things done

- Built on platform(s)
  - [x] x86_64-linux
- [x] Tested basic functionality (\`snagrecover --version\` reports \`Snagboot v2.6.1\`)
- [x] 25.11 Release Notes are up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md)

## Summary

Adds \`pyfatfs\` to runtime dependencies (new requirement in upstream 2.6.x).

Changelog: https://github.com/bootlin/snagboot/blob/v2.6.1/CHANGELOG.md

## Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/520699
base-commit: 89bd4efcc1560dd8ee8e4562f3cf768b23be8513
