From: "guitargeek" <guitargeek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] root: 6.38.02 -> 6.40.00
Date: Thu, 23 Apr 2026 19:37:46 +0000
Message-ID: <512884@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512884
X-GitHub-Login: guitargeek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also, don't set the `PYTHONPATH` for some command line utilities, because they have been rewritten in C++.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/512884
base-commit: e1dbbfb25a77250412a6443bafec67871ad024c9
