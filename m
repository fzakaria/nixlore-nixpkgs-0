From: =?utf-8?q?Thomas_M=C3=BCller?= <git@tom94.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tev: 1.29 -> 2.3.2
Date: Wed, 23 Jul 2025 17:21:40 +0000
Message-ID: <427809.patch.93533e378b39@nixpkgs.nixlore.dev>
In-Reply-To: <427809@nixpkgs.nixlore.dev>
References: <427809@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427809/commits/93533e378b39e698c4de04b226519cd6e1b9b8e1
X-GitHub-Login: Tom94
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/Tom94/tev/releases/tag/v2.0
https://github.com/Tom94/tev/releases/tag/v2.1
https://github.com/Tom94/tev/releases/tag/v2.2
https://github.com/Tom94/tev/releases/tag/v2.3
https://github.com/Tom94/tev/releases/tag/v2.3.2

Also unbreaks Darwin build and updates metadata to latest.

v2.3 -> v2.3.1 is a version specifically made to fix a build problem on
nixpkgs, Linux, aarch64. Therefore does not have upstream release notes.

Upstream will use 3 number semver going forward.
---
[nixlore: this commit changes 48848 files, too many to show as a patch.]

The whole patch: https://github.com/NixOS/nixpkgs/commit/93533e378b39e698c4de04b226519cd6e1b9b8e1.patch
