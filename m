From: "Justin Bedo" <cu@cua0.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 18/28] rPackages.Path_Analysis: fix hash
Date: Mon, 25 May 2026 00:23:09 +0000
Message-ID: <523821.patch.6513602344d7@nixpkgs.nixlore.dev>
In-Reply-To: <523821@nixpkgs.nixlore.dev>
References: <523821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523821/commits/6513602344d72cc59fb982beddf09f496ff6ea1e
X-GitHub-Login: jbedo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/r-modules/cran-packages.json | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/r-modules/cran-packages.json b/pkgs/development/r-modules/cran-packages.json
index 2b5d21707e66..c418fb36e3ad 100644
--- a/pkgs/development/r-modules/cran-packages.json
+++ b/pkgs/development/r-modules/cran-packages.json
@@ -26590,7 +26590,7 @@
     "Path_Analysis": {
       "name": "Path.Analysis",
       "version": "0.1",
-      "sha256": "0xpr05qhlc20i2k8g61jq7grvdvlvai3fx827l77x6z1kcxcbzwa",
+      "sha256": "0dx1asn4rcfcybkpy2vlhwfnrjqpyj95vh93fp74fdim9mfrjj9l",
       "depends": ["ComplexHeatmap", "DiagrammeR", "Hmisc", "corrplot", "corrr", "gplots", "mathjaxr", "metan", "pastecs"]
     },
     "PathwaySpace": {
