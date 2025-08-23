From: "colonelpanic8" <colonelpanic8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] mcp-language-server: use tag instead of rev
Date: Sat, 23 Aug 2025 03:06:24 +0000
Message-ID: <436061@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436061
X-GitHub-Login: colonelpanic8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description

Add mcp-language-server, a language server that runs and exposes a language server to LLMs.

## Things done

- Built on platform(s)
  - [x] x86_64-linux
- [ ] For non-Linux: Is sandboxing enabled in `nix.conf`?
- [ ] Tested, as applicable:
  - [ ] NixOS test(s)
  - [ ] nixpkgs-review
  - [ ] Tested compilation of all packages that depend on this change using `nix-build -A package-name`
  - [ ] Tested basic functionality of the binary
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/436061
base-commit: 818edbf5865fc34ace892ea72b2abeed4d2fc2fa
