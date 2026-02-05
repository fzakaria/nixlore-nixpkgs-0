From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] clickhouse: 25.12.4.35-stable -> 26.1.2.11-stable
Date: Thu, 05 Feb 2026 10:49:58 +0000
Message-ID: <487196.patch.1e1db1ca6223@nixpkgs.nixlore.dev>
In-Reply-To: <487196@nixpkgs.nixlore.dev>
References: <487196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487196/commits/1e1db1ca6223a2d577cfe3376df772724f5e439c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cl/clickhouse/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/cl/clickhouse/package.nix b/pkgs/by-name/cl/clickhouse/package.nix
index 3a52e1378bf7..bfa3c9f64f31 100644
--- a/pkgs/by-name/cl/clickhouse/package.nix
+++ b/pkgs/by-name/cl/clickhouse/package.nix
@@ -1,6 +1,6 @@
 import ./generic.nix {
-  version = "25.12.4.35-stable";
-  rev = "4b2fbdcba83cf43fcf641e8dc492dfe0eaddce1a";
-  hash = "sha256-XC6Mt+XmCcRp4V0U8RPBIqPNZdN3KdSz8IDh49ZcWBE=";
+  version = "26.1.2.11-stable";
+  rev = "53779390caa67a65a2368cdbb7533ed925608ba9";
+  hash = "sha256-azzrQ37AhC0KvA7ZMLlSSWxEdwzSfrbaBFSUerOqVCY=";
   lts = false;
 }
