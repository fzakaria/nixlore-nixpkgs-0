From: "Justin Bedo" <cu@cua0.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 19/28] rPackages.aglm: fix hash
Date: Mon, 25 May 2026 00:23:10 +0000
Message-ID: <523821.patch.4d6b55a1c904@nixpkgs.nixlore.dev>
In-Reply-To: <523821@nixpkgs.nixlore.dev>
References: <523821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523821/commits/4d6b55a1c904e623a4649d95cf161ca4ff661674
X-GitHub-Login: jbedo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/r-modules/cran-packages.json | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/r-modules/cran-packages.json b/pkgs/development/r-modules/cran-packages.json
index c418fb36e3ad..927f1f184d60 100644
--- a/pkgs/development/r-modules/cran-packages.json
+++ b/pkgs/development/r-modules/cran-packages.json
@@ -42802,7 +42802,7 @@
     "aglm": {
       "name": "aglm",
       "version": "0.4.1",
-      "sha256": "00arvqa7mgx13qk509amdqp9vlv37xlrr0jfz3pqqcsz13z6g4pc",
+      "sha256": "10q8j2hnzad10aay3wr3dkl3mjgvy1wypdf95f55ps7c3kar4sfc",
       "depends": ["assertthat", "glmnet", "mathjaxr"]
     },
     "agop": {
