From: "Justin Bedo" <cu@cua0.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 25/28] rPackages.rYWAASB: fix hash
Date: Mon, 25 May 2026 00:23:16 +0000
Message-ID: <523821.patch.5a36e09add41@nixpkgs.nixlore.dev>
In-Reply-To: <523821@nixpkgs.nixlore.dev>
References: <523821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523821/commits/5a36e09add41d7bbfaaccf10c12055f380ca480c
X-GitHub-Login: jbedo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/r-modules/cran-packages.json | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/r-modules/cran-packages.json b/pkgs/development/r-modules/cran-packages.json
index e28d98b91649..3dee87b29460 100644
--- a/pkgs/development/r-modules/cran-packages.json
+++ b/pkgs/development/r-modules/cran-packages.json
@@ -112264,7 +112264,7 @@
     "rYWAASB": {
       "name": "rYWAASB",
       "version": "0.3",
-      "sha256": "1xnx4c79bfnya07sk70s2qwvss49j450pdjxqc88b0bwvxm727jm",
+      "sha256": "1375915i3phm5r6nqksa66sfh43gyy8h9vsmyif4yc4spsds2v07",
       "depends": ["FactoMineR", "factoextra", "ggplot2", "lifecycle", "mathjaxr"]
     },
     "rYoutheria": {
