From: "Bruno Rodrigues" <bruno@brodrigues.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rPackages.chronicler: 0.2.2 -> 0.3.0
Date: Mon, 18 Aug 2025 10:15:55 +0000
Message-ID: <434697.patch.2da794296c34@nixpkgs.nixlore.dev>
In-Reply-To: <434697@nixpkgs.nixlore.dev>
References: <434697@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434697/commits/2da794296c34f3da75366e470b1f54ba69fb34ed
X-GitHub-Login: b-rodrigues
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/r-modules/cran-packages.json | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/r-modules/cran-packages.json b/pkgs/development/r-modules/cran-packages.json
index 71363b3e8e27..5879cf4a04e9 100644
--- a/pkgs/development/r-modules/cran-packages.json
+++ b/pkgs/development/r-modules/cran-packages.json
@@ -50709,9 +50709,9 @@
     },
     "chronicler": {
       "name": "chronicler",
-      "version": "0.2.2",
-      "sha256": "024y9n21zr9pzblnr3ixhvd7hcar24xh0xwch7cp7kab1nw90p84",
-      "depends": ["clipr", "diffobj", "dplyr", "maybe", "rlang", "stringr", "tibble"]
+      "version": "0.3.0",
+      "sha256": "1gwb74grj2v6h9v0i2sqvvn90zsmyv6y8a3z4avzawv91q539nrc",
+      "depends": ["diffobj", "dplyr", "ggplot2", "maybe", "rlang", "tibble"]
     },
     "chronochrt": {
       "name": "chronochrt",
