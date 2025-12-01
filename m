From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/6] Minor `check-meta.nix` optimisations and cleanups
Date: Mon, 01 Dec 2025 21:07:20 +0000
Message-ID: <466947@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466947
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Various minor performance optimisations and some refactorings. Motivated as preparation for https://github.com/NixOS/nixpkgs/pull/338267

## Things done

- [x] Checked performance (about 1% faster all around): https://github.com/NixOS/nixpkgs/actions/runs/19837639476?pr=466947#summary-56839009923

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/466947
base-commit: be7d4ff529f278c968e316b250305db53226746f
