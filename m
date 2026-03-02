From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.sphinx-tabs: 3.4.7-unstable-2026-01-24 -> 3.5.0
Date: Mon, 02 Mar 2026 17:02:51 +0000
Message-ID: <495891.patch.7a238fbd819f@nixpkgs.nixlore.dev>
In-Reply-To: <495891@nixpkgs.nixlore.dev>
References: <495891@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495891/commits/7a238fbd819fcbfb08dc84b85b9d065569b6e969
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/sphinx-tabs/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/sphinx-tabs/default.nix b/pkgs/development/python-modules/sphinx-tabs/default.nix
index dc2677f13bf1..12c10953ea30 100644
--- a/pkgs/development/python-modules/sphinx-tabs/default.nix
+++ b/pkgs/development/python-modules/sphinx-tabs/default.nix
@@ -19,7 +19,7 @@
 
 buildPythonPackage {
   pname = "sphinx-tabs";
-  version = "3.4.7-unstable-2026-01-24";
+  version = "3.5.0";
   pyproject = true;
 
   outputs = [
