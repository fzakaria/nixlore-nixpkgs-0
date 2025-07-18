From: "Fabian Affolter" <fabian@affolter-engineering.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/44] python312Packages.mypy-boto3-iotwireless: 1.39.0 -> 1.39.7
Date: Fri, 18 Jul 2025 18:56:27 +0000
Message-ID: <426460.patch.e31c4a0e2c52@nixpkgs.nixlore.dev>
In-Reply-To: <426460@nixpkgs.nixlore.dev>
References: <426460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426460/commits/e31c4a0e2c521d79afc9b137da26b2b32c03c1d8
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mypy-boto3/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/mypy-boto3/default.nix b/pkgs/development/python-modules/mypy-boto3/default.nix
index d29c307b695e..0a670e192bc3 100644
--- a/pkgs/development/python-modules/mypy-boto3/default.nix
+++ b/pkgs/development/python-modules/mypy-boto3/default.nix
@@ -555,7 +555,7 @@ in rec {
     "sha256-uuYtLyzgiNttKZ8tpH8gRidBqRSvOJmIv/PgbaDGjCQ=";
 
   mypy-boto3-iotwireless = buildMypyBoto3Package "iotwireless" "1.39.0"
-    "sha256-fX78sDx2GEHi10cPzOsJLxTwKpnRPNoYaU8r5XRFd+I=";
+    "sha256-r5Ht/a2gnZ/t83dH4dKjj0dcr3zifHY2tQMQXVgl6+Y=";
 
   mypy-boto3-ivs = buildMypyBoto3Package "ivs" "1.39.0"
     "sha256-oydIwNjQkQOGYBhPWO9Of2esL7UYQaZ+p+dp6DkZkIk=";
