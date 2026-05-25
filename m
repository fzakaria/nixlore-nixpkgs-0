From: "Justin Bedo" <cu@cua0.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 20/28] rPackages.clugenr: fix hash
Date: Mon, 25 May 2026 00:23:11 +0000
Message-ID: <523821.patch.7494fc774438@nixpkgs.nixlore.dev>
In-Reply-To: <523821@nixpkgs.nixlore.dev>
References: <523821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523821/commits/7494fc77443854d908075c8329e083611d7bd3b5
X-GitHub-Login: jbedo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/r-modules/cran-packages.json | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/r-modules/cran-packages.json b/pkgs/development/r-modules/cran-packages.json
index 927f1f184d60..8049d50c6d56 100644
--- a/pkgs/development/r-modules/cran-packages.json
+++ b/pkgs/development/r-modules/cran-packages.json
@@ -53896,7 +53896,7 @@
     "clugenr": {
       "name": "clugenr",
       "version": "1.0.4",
-      "sha256": "1p85cbls4syrdc5inbc9rwwd4wz6yj6jdz1vk43h44yvyk4p21c8",
+      "sha256": "11pg8a4d04090lb50f3psmxbgxx541lm8bbrcgp4l83047f5c0dz",
       "depends": ["mathjaxr"]
     },
     "clusEvol": {
