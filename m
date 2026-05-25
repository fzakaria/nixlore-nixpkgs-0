From: "Justin Bedo" <cu@cua0.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 21/28] rPackages.complexlm: fix hash
Date: Mon, 25 May 2026 00:23:12 +0000
Message-ID: <523821.patch.a8cb43260ba7@nixpkgs.nixlore.dev>
In-Reply-To: <523821@nixpkgs.nixlore.dev>
References: <523821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523821/commits/a8cb43260ba775ab96e9da30a65dca54d527aa3f
X-GitHub-Login: jbedo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/r-modules/cran-packages.json | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/r-modules/cran-packages.json b/pkgs/development/r-modules/cran-packages.json
index 8049d50c6d56..b32003739c53 100644
--- a/pkgs/development/r-modules/cran-packages.json
+++ b/pkgs/development/r-modules/cran-packages.json
@@ -55390,7 +55390,7 @@
     "complexlm": {
       "name": "complexlm",
       "version": "1.1.3",
-      "sha256": "1x6z8s8awh326i8i4ya9ngga1mb1ys9z4dn7262hbbicw0xi0ppb",
+      "sha256": "16sq2aar67291fnx9090cp53wm95ihfwc4qhgcjjv8dbm4yj4z94",
       "depends": ["MASS", "mathjaxr", "pracma"]
     },
     "complmrob": {
