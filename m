From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pytmx: 3.32 -> 3.31
Date: Sun, 31 Aug 2025 02:05:50 +0000
Message-ID: <438779.patch.d94e0225e8e6@nixpkgs.nixlore.dev>
In-Reply-To: <438779@nixpkgs.nixlore.dev>
References: <438779@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438779/commits/d94e0225e8e6093e3fb54c8d226be6f59889714c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pytmx/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/pytmx/default.nix b/pkgs/development/python-modules/pytmx/default.nix
index 125ceabace4c..a6f6faf48ca1 100644
--- a/pkgs/development/python-modules/pytmx/default.nix
+++ b/pkgs/development/python-modules/pytmx/default.nix
@@ -12,7 +12,7 @@
 
 buildPythonPackage {
   pname = "pytmx";
-  version = "3.32";
+  version = "3.31";
 
   pyproject = true;
 
