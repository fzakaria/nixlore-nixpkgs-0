From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.chevron: 0.14.0-unstable-2021-03-21 -> 0.13.1
Date: Mon, 25 Aug 2025 08:57:14 +0000
Message-ID: <436725.patch.ea5d3b077c42@nixpkgs.nixlore.dev>
In-Reply-To: <436725@nixpkgs.nixlore.dev>
References: <436725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436725/commits/ea5d3b077c42954d355674fe233715f1ec72974a
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/chevron/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/chevron/default.nix b/pkgs/development/python-modules/chevron/default.nix
index 312c3ca27052..778767e03012 100644
--- a/pkgs/development/python-modules/chevron/default.nix
+++ b/pkgs/development/python-modules/chevron/default.nix
@@ -8,7 +8,7 @@
 
 buildPythonPackage {
   pname = "chevron";
-  version = "0.14.0-unstable-2021-03-21";
+  version = "0.13.1";
   pyproject = true;
 
   # No tests available in the PyPI tarball
