From: "dish" <pyrox@pyrox.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/14] elmPackages.create-elm-app: drop
Date: Fri, 14 Nov 2025 23:10:05 +0000
Message-ID: <461751.patch.9357c567f3cd@nixpkgs.nixlore.dev>
In-Reply-To: <461751@nixpkgs.nixlore.dev>
References: <461751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461751/commits/9357c567f3cdc65ee9e64b319520a4ba33e523dd
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/elm/default.nix    |     4 +
 .../compilers/elm/packages/node/default.nix   |    14 -
 .../elm/packages/node/node-packages.json      |     4 +-
 .../elm/packages/node/node-packages.nix       | 15908 +++-------------
 4 files changed, 2168 insertions(+), 13762 deletions(-)

[nixlore: this patch is 689391 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/development/compilers/elm/default.nix b/pkgs/development/compilers/elm/default.nix
diff --git a/pkgs/development/compilers/elm/packages/node/default.nix b/pkgs/development/compilers/elm/packages/node/default.nix
diff --git a/pkgs/development/compilers/elm/packages/node/node-packages.json b/pkgs/development/compilers/elm/packages/node/node-packages.json
diff --git a/pkgs/development/compilers/elm/packages/node/node-packages.nix b/pkgs/development/compilers/elm/packages/node/node-packages.nix

The whole patch: https://github.com/NixOS/nixpkgs/commit/9357c567f3cdc65ee9e64b319520a4ba33e523dd.patch
