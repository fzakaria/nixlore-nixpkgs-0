From: "Justin Bedo" <cu@cua0.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/12] rPackages.poolr: fix hash
Date: Tue, 02 Jun 2026 14:28:25 +0000
Message-ID: <527156.patch.4389f0263b16@nixpkgs.nixlore.dev>
In-Reply-To: <527156@nixpkgs.nixlore.dev>
References: <527156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527156/commits/4389f0263b1606fae3bc39ff7aea119129f422c4
X-GitHub-Login: b-rodrigues
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/r-modules/cran-packages.json | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/r-modules/cran-packages.json b/pkgs/development/r-modules/cran-packages.json
index a8c0a19c9b67..d74ff2efe18d 100644
--- a/pkgs/development/r-modules/cran-packages.json
+++ b/pkgs/development/r-modules/cran-packages.json
@@ -107530,7 +107530,7 @@
     "poolr": {
       "name": "poolr",
       "version": "1.2-0",
-      "sha256": "0a08vak598cq11a2zaazq7iyvk1k8vc45jxsl9cf6fq4k5d5w3la",
+      "sha256": "1i9il1vr8333yh8ip3ls3m4jywxgfkdbn6i2317503618m8vqjg3",
       "depends": ["mathjaxr"]
     },
     "poorman": {
