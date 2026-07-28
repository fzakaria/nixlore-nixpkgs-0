From: "Austin Horstman" <khaneliman12@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/8] luaPackages.moonscript: dev-1-402be8a6df8ff57c4183db44e0c130d14d69bf87 -> dev-1-d2f397e9401f7d6939dc640c578d124db336e491
Date: Tue, 28 Jul 2026 03:12:36 +0000
Message-ID: <546534.patch.df73cbfbec6d@nixpkgs.nixlore.dev>
In-Reply-To: <546534@nixpkgs.nixlore.dev>
References: <546534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546534/commits/df73cbfbec6dbd98c8e314415833c55c624f51d0
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/lua-modules/generated-packages.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/lua-modules/generated-packages.nix b/pkgs/development/lua-modules/generated-packages.nix
index 8dd9b8223c70..65b809112046 100644
--- a/pkgs/development/lua-modules/generated-packages.nix
+++ b/pkgs/development/lua-modules/generated-packages.nix
@@ -4929,8 +4929,8 @@ final: prev: {
       src = fetchFromGitHub {
         owner = "leafo";
         repo = "moonscript";
-        rev = "402be8a6df8ff57c4183db44e0c130d14d69bf87";
-        hash = "sha256-rIkq6rk5A9yYbRcFLJ9wE+PQKGvpOB+7iTDbq9T/1OM=";
+        rev = "d2f397e9401f7d6939dc640c578d124db336e491";
+        hash = "sha256-ot2hqTbYDEU1Dz1str/JiiBcNBdDxl8kpbB+qn8rj+8=";
       };
 
       disabled = luaOlder "5.1";
