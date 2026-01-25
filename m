From: "DerRockWolf" <DerRockWolf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/nm-file-secret-agent: add `trim` option
Date: Sun, 25 Jan 2026 16:08:54 +0000
Message-ID: <483675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483675
X-GitHub-Login: DerRockWolf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`nm-file-secret-agent` was updated to `v1.2.0` in https://github.com/NixOS/nixpkgs/pull/469889
This release added the `trim` option.

We could consider making the default `true`, but that could be a breaking change for some people.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/483675
base-commit: da1a98afa33751284b2ece09b1fd9f5f5e7372e9
