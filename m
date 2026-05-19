From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vinyl-cache: 9.0.0 -> 9.0.1
Date: Tue, 19 May 2026 01:04:59 +0000
Message-ID: <521779.patch.2b7aa0b66a62@nixpkgs.nixlore.dev>
In-Reply-To: <521779@nixpkgs.nixlore.dev>
References: <521779@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521779/commits/2b7aa0b66a621751c693de37a083e5ca08016735
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/vinyl-cache/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/vinyl-cache/default.nix b/pkgs/servers/vinyl-cache/default.nix
index 11f4438ea787..529bba0d7e27 100644
--- a/pkgs/servers/vinyl-cache/default.nix
+++ b/pkgs/servers/vinyl-cache/default.nix
@@ -127,7 +127,7 @@ in
 {
   # EOL 2027-03-16
   vinyl-cache_9 = generic {
-    version = "9.0.0";
-    hash = "sha256-l0DCEMKndifVD9CtbHWdw8oJT8tOZVW6VfynHPSDvRc=";
+    version = "9.0.1";
+    hash = "sha256-Lo7GfNIT6mhkx2OTnWSRICVVc0L60qX/2mx8W1m96xc=";
   };
 }
