From: "Justin Bedo" <cu@cua0.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/12] rPackages.clugenr: fix hash
Date: Tue, 02 Jun 2026 14:28:22 +0000
Message-ID: <527156.patch.7494fc774438@nixpkgs.nixlore.dev>
In-Reply-To: <527156@nixpkgs.nixlore.dev>
References: <527156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527156/commits/7494fc77443854d908075c8329e083611d7bd3b5
X-GitHub-Login: b-rodrigues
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
