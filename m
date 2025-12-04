From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Merge bot: allow package maintainers to merge valid reverts of commits in the master branch
Date: Thu, 04 Dec 2025 18:58:04 +0000
Message-ID: <467895@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/467895
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Motivation

If a commit touches a package and just that package, and the maintainer later discovers something wrong with the commit that's resolved by reverting the commit, it seems reasonable that this change shouldn't require a committer to merge it manually.

## Maintainer Ping

@NixOS/nixpkgs-ci 

---

:+1: to prioritize issue boilerplate here

---
GitHub: https://github.com/NixOS/nixpkgs/issues/467895
