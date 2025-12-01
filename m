From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] clickhouse-lts: 25.8.11.66-lts -> 25.8.12.129-lts
Date: Mon, 01 Dec 2025 17:49:08 +0000
Message-ID: <466890.patch.a3c0216d5344@nixpkgs.nixlore.dev>
In-Reply-To: <466890@nixpkgs.nixlore.dev>
References: <466890@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466890/commits/a3c0216d53445e779cc8eb9d0b7c1529fb6ef55d
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit b092a5eecfdc09f2b5c37865319415a70317d64c)
---
 pkgs/by-name/cl/clickhouse/lts.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/cl/clickhouse/lts.nix b/pkgs/by-name/cl/clickhouse/lts.nix
index 10e9f2370019..d43c0e930ca5 100644
--- a/pkgs/by-name/cl/clickhouse/lts.nix
+++ b/pkgs/by-name/cl/clickhouse/lts.nix
@@ -1,6 +1,6 @@
 import ./generic.nix {
-  version = "25.8.11.66-lts";
-  rev = "fa393206741c830da77b8f1bcf18c753161932c8";
-  hash = "sha256-LBAGiYLyo535j2FYTVbcfq20d9VisGXZMPbTpONBpQU=";
+  version = "25.8.12.129-lts";
+  rev = "25db09bd0a09eb1576ae0ba56f6e52d9f2c4651e";
+  hash = "sha256-86wHAzrEoRKH0x4WPXBGnR6iY3rK+pa7Sbent/Xg7Ss=";
   lts = true;
 }
