From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pysyncthru: 0.10.1 -> release-0.10.1
Date: Sat, 30 May 2026 10:52:41 +0000
Message-ID: <525911.patch.a30aaba8f43d@nixpkgs.nixlore.dev>
In-Reply-To: <525911@nixpkgs.nixlore.dev>
References: <525911@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525911/commits/a30aaba8f43dcee8a40cea846dc2b847facbdf1f
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pysyncthru/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/pysyncthru/default.nix b/pkgs/development/python-modules/pysyncthru/default.nix
index 7acb95428ba0..cfab3fd2eeec 100644
--- a/pkgs/development/python-modules/pysyncthru/default.nix
+++ b/pkgs/development/python-modules/pysyncthru/default.nix
@@ -10,7 +10,7 @@
 
 buildPythonPackage rec {
   pname = "pysyncthru";
-  version = "0.10.1";
+  version = "release-0.10.1";
 
   pyproject = true;
 
