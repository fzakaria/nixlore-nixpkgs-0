From: "Fabian Affolter" <fabian@affolter-engineering.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 20/44] python312Packages.mypy-boto3-synthetics: 1.39.0 -> 1.39.8
Date: Fri, 18 Jul 2025 18:56:38 +0000
Message-ID: <426460.patch.a69a3d6bc94c@nixpkgs.nixlore.dev>
In-Reply-To: <426460@nixpkgs.nixlore.dev>
References: <426460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426460/commits/a69a3d6bc94c0fdb1b673f86fed92ab085812c20
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mypy-boto3/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/mypy-boto3/default.nix b/pkgs/development/python-modules/mypy-boto3/default.nix
index a505368eb664..fce672251b44 100644
--- a/pkgs/development/python-modules/mypy-boto3/default.nix
+++ b/pkgs/development/python-modules/mypy-boto3/default.nix
@@ -1087,7 +1087,7 @@ in rec {
     "sha256-bX6nxgcmAQudjbMK53TAtaJUx/GM0F4t7CXIsWaE64E=";
 
   mypy-boto3-synthetics = buildMypyBoto3Package "synthetics" "1.39.0"
-    "sha256-nDL0trCi65U88Fs7hPm7i71aBxDR8hZ54Z1KwmAmvA8=";
+    "sha256-oEWsMardjPV3ZlyStCdvZxDaKxE4ewq4MYiO6xAxuN4=";
 
   mypy-boto3-textract = buildMypyBoto3Package "textract" "1.39.0"
     "sha256-lf9f2Ax02hCkjp/+iHnYbMoGyWnAL/zn/FfSo1nSITs=";
