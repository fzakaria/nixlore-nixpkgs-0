From: "jfly" <jfly@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] [Backport release-26.05] nixos/fish: `programs.fish.generateCompletions` fix spaces in filenames
Date: Wed, 08 Jul 2026 02:57:18 +0000
Message-ID: <539445@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539445
X-GitHub-Login: jfly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Manual backport of https://github.com/NixOS/nixpkgs/pull/538723, resolving conflicts due to non-backported https://github.com/NixOS/nixpkgs/commit/1260b0727b5458aa7b69ee7cda483a2d5558316d

---
GitHub: https://github.com/NixOS/nixpkgs/pull/539445
base-commit: 559746b7f3182241a9e265e89864c59d5b28b16a
