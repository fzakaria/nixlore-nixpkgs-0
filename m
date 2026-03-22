From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] clickhouse-lts: 25.8.18.1-lts -> 25.8.20.4-lts
Date: Sun, 22 Mar 2026 08:51:06 +0000
Message-ID: <502144.patch.977f17a7e798@nixpkgs.nixlore.dev>
In-Reply-To: <502144@nixpkgs.nixlore.dev>
References: <502144@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502144/commits/977f17a7e7982c89b188035b573de0952e37aba5
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cl/clickhouse/lts.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/cl/clickhouse/lts.nix b/pkgs/by-name/cl/clickhouse/lts.nix
index 1cbd1eca961f..100c72de62fb 100644
--- a/pkgs/by-name/cl/clickhouse/lts.nix
+++ b/pkgs/by-name/cl/clickhouse/lts.nix
@@ -1,6 +1,6 @@
 import ./generic.nix {
-  version = "25.8.18.1-lts";
-  rev = "557fdf60f81c4370867dff464de7f4b1064d39a7";
-  hash = "sha256-6QBejA0GdhjHVcqHVqjZkiJ1tmPglvIaFffBWyseYX8=";
+  version = "25.8.20.4-lts";
+  rev = "2e1cd6354ae8898072e5dbf97aa6e5945761e3d7";
+  hash = "sha256-Xd9hLb4sXnSQby8NuKnD0b8R6iGb+M4u0L0yYASNvzw=";
   lts = true;
 }
