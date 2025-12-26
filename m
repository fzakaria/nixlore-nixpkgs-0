From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] clickhouse-lts: 25.8.12.129-lts -> 25.8.13.73-lts
Date: Fri, 26 Dec 2025 20:37:40 +0000
Message-ID: <474428.patch.c793352f3c21@nixpkgs.nixlore.dev>
In-Reply-To: <474428@nixpkgs.nixlore.dev>
References: <474428@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474428/commits/c793352f3c2138043b943850e0f3604a1d6d3dd6
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cl/clickhouse/lts.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/cl/clickhouse/lts.nix b/pkgs/by-name/cl/clickhouse/lts.nix
index d43c0e930ca5..60b25307d341 100644
--- a/pkgs/by-name/cl/clickhouse/lts.nix
+++ b/pkgs/by-name/cl/clickhouse/lts.nix
@@ -1,6 +1,6 @@
 import ./generic.nix {
-  version = "25.8.12.129-lts";
-  rev = "25db09bd0a09eb1576ae0ba56f6e52d9f2c4651e";
-  hash = "sha256-86wHAzrEoRKH0x4WPXBGnR6iY3rK+pa7Sbent/Xg7Ss=";
+  version = "25.8.13.73-lts";
+  rev = "2dbc61a9bb88108b1e83b11113f24e68f7c211f7";
+  hash = "sha256-rWAX3dBo4/Uq9o6oKbTQQZu3R6iod7AHQnzJuKnGFOk=";
   lts = true;
 }
