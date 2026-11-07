From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vinyl-cache_9: 9.0.2 -> 9.1.0
Date: Sat, 07 Nov 2026 13:04:13 +0000
Message-ID: <584472.patch.7881b1b46030@nixpkgs.nixlore.dev>
In-Reply-To: <584472@nixpkgs.nixlore.dev>
References: <584472@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584472/commits/7881b1b46030372333e29a924453b2a459fdc302
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/vinyl-cache/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/vinyl-cache/default.nix b/pkgs/servers/vinyl-cache/default.nix
index 18f277bfef0c..e61f26b724a5 100644
--- a/pkgs/servers/vinyl-cache/default.nix
+++ b/pkgs/servers/vinyl-cache/default.nix
@@ -147,7 +147,7 @@ in
 {
   # EOL 2027-03-16
   vinyl-cache_9 = generic {
-    version = "9.0.2";
-    hash = "sha256-fkgwYphcZ6nykB+iD3Ewl8cAHWl1SfRGfL+BI+tsacc=";
+    version = "9.1.0";
+    hash = "sha256-OECgbdDNIS/R477riwhtvXw1yjHP4ZYv4lhjY6Y0EKo=";
   };
 }
