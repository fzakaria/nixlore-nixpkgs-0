From: "Bruno Rodrigues" <bruno@brodrigues.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 029/100] rPackages.TreeDist: 2.11.1 -> 2.12.0
Date: Thu, 19 Feb 2026 22:54:04 +0000
Message-ID: <492288.patch.36aeb2b385d9@nixpkgs.nixlore.dev>
In-Reply-To: <492288@nixpkgs.nixlore.dev>
References: <492288@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492288/commits/36aeb2b385d90a33c09dbd858837fb4c83fcfd9c
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/r-modules/cran-packages.json | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/r-modules/cran-packages.json b/pkgs/development/r-modules/cran-packages.json
index 8699d78a7f36..bc0122e6efe5 100644
--- a/pkgs/development/r-modules/cran-packages.json
+++ b/pkgs/development/r-modules/cran-packages.json
@@ -39159,8 +39159,8 @@
     },
     "TreeDist": {
       "name": "TreeDist",
-      "version": "2.11.1",
-      "sha256": "1scr3fddgpwkg8x3av3x504kgmr2xcpy31cwi76p99v8rp0a0ik4",
+      "version": "2.12.0",
+      "sha256": "sha256-0wsJFWMrl2fJPaq1zqo9Ot8zTuiP+I0fXOOge7vQLWQ=",
       "depends": ["Rcpp", "Rdpack", "TreeTools", "ape", "cli", "colorspace", "shiny", "shinyjs"]
     },
     "TreeMineR": {
