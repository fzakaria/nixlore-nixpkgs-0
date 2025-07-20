From: "Alexis Destrez" <krostar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Add commitlint/prompt-cli to nodePackages
Date: Sun, 20 Jul 2025 21:03:45 +0000
Message-ID: <427014.patch.8d46f5d349de@nixpkgs.nixlore.dev>
In-Reply-To: <427014@nixpkgs.nixlore.dev>
References: <427014@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427014/commits/8d46f5d349ded347ae319f685eb211950776c968
X-GitHub-Login: krostar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/node-packages/composition.nix |    26 +-
 .../node-packages/main-programs.nix           |     1 +
 pkgs/development/node-packages/node-env.nix   |   536 +-
 .../node-packages/node-packages.json          |     1 +
 .../node-packages/node-packages.nix           | 22505 +++++++---------
 5 files changed, 10031 insertions(+), 13038 deletions(-)

[nixlore: this patch is 1207862 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/development/node-packages/composition.nix b/pkgs/development/node-packages/composition.nix
diff --git a/pkgs/development/node-packages/main-programs.nix b/pkgs/development/node-packages/main-programs.nix
diff --git a/pkgs/development/node-packages/node-env.nix b/pkgs/development/node-packages/node-env.nix
diff --git a/pkgs/development/node-packages/node-packages.json b/pkgs/development/node-packages/node-packages.json
diff --git a/pkgs/development/node-packages/node-packages.nix b/pkgs/development/node-packages/node-packages.nix

The whole patch: https://github.com/NixOS/nixpkgs/commit/8d46f5d349ded347ae319f685eb211950776c968.patch
