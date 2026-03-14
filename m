From: "Trausith" <jonwhick449@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rPackages.msigdbr: 25.1.1 -> 26.1.0
Date: Sat, 14 Mar 2026 00:20:59 +0000
Message-ID: <499713.patch.0366f6bd9083@nixpkgs.nixlore.dev>
In-Reply-To: <499713@nixpkgs.nixlore.dev>
References: <499713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499713/commits/0366f6bd90838020a58f4f7bbd2503a0f5fc97da
X-GitHub-Login: Habuthol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/r-modules/cran-packages.json | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/r-modules/cran-packages.json b/pkgs/development/r-modules/cran-packages.json
index 335b57f7018d..f8bb87d745cb 100644
--- a/pkgs/development/r-modules/cran-packages.json
+++ b/pkgs/development/r-modules/cran-packages.json
@@ -94497,8 +94497,8 @@
     },
     "msigdbr": {
       "name": "msigdbr",
-      "version": "25.1.1",
-      "sha256": "19m3588nw8nl1d5v2394i79hfrghcaylblqvbrfg5w9dfiw5pxbz",
+      "version": "26.1.0",
+      "sha256": "0bz09bxgyvlhryyd25lrgfnzgp5rp9z1iil3l0zgy0kipswy8wn8",
       "depends": ["assertthat", "babelgene", "curl", "dplyr", "lifecycle", "rlang", "tibble", "tidyselect"]
     },
     "msir": {
