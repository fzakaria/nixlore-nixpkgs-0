From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sublime-merge-dev: 2126 -> 2135
Date: Sat, 19 Sep 2026 21:38:07 +0000
Message-ID: <565056.patch.3f8db29589d2@nixpkgs.nixlore.dev>
In-Reply-To: <565056@nixpkgs.nixlore.dev>
References: <565056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565056/commits/3f8db29589d216dfd152ad1ef18e9e584d1a2c85
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../version-management/sublime-merge/default.nix            | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/version-management/sublime-merge/default.nix b/pkgs/applications/version-management/sublime-merge/default.nix
index 19f5c279748b..0ce6f028dc0c 100644
--- a/pkgs/applications/version-management/sublime-merge/default.nix
+++ b/pkgs/applications/version-management/sublime-merge/default.nix
@@ -11,9 +11,9 @@ in
   } { };
 
   sublime-merge-dev = common {
-    buildVersion = "2126";
+    buildVersion = "2135";
     dev = true;
-    aarch64sha256 = "sqrcGszq1Vi0DDbPds7ABsM7i1/6EEErTAC/Og3wwhc=";
-    x64sha256 = "2Jia6Ep6iVz8PI6G2L52CEMnYpOK+MPZiwC/YVn3O9I=";
+    aarch64sha256 = "azlCrhj36vVd+qWbkSCL5IR06SXf+UMjRzPA8bXCqrs=";
+    x64sha256 = "bNcmN/DEO6m4Asxd5eFEXSc5VvRyajwgF38BUXy2hLY=";
   } { };
 }
