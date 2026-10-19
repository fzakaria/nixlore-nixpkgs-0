From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] spirv-llvm-translator: 18.1.15 -> 18.1.28
Date: Mon, 19 Oct 2026 12:33:05 +0000
Message-ID: <575982.patch.3637e4464c4b@nixpkgs.nixlore.dev>
In-Reply-To: <575982@nixpkgs.nixlore.dev>
References: <575982@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575982/commits/3637e4464c4bb40d2f0ca7fd9cc1100059ef612f
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sp/spirv-llvm-translator/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/sp/spirv-llvm-translator/package.nix b/pkgs/by-name/sp/spirv-llvm-translator/package.nix
index f48e24417572..109a0e35204a 100644
--- a/pkgs/by-name/sp/spirv-llvm-translator/package.nix
+++ b/pkgs/by-name/sp/spirv-llvm-translator/package.nix
@@ -37,9 +37,9 @@ let
       hash = "sha256-b1fbUuHYoeT14ixuSgLstGSBwb+cIm5O+a24/ydITF0=";
     };
     "18" = rec {
-      version = "18.1.15";
+      version = "18.1.28";
       rev = "v${version}";
-      hash = "sha256-rt3RTZut41uDEh0YmpOzH3sOezeEVWtAIGMKCHLSJBw=";
+      hash = "sha256-JQQzbfZ0fVvEbjcmyFYZnzeXUjktOjWFpW6EsQykqr0=";
     };
   };
 
