From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] spirv-llvm-translator: 21.1.0 -> 21.1.22
Date: Mon, 19 Oct 2026 12:33:02 +0000
Message-ID: <575982.patch.4faafb19dd6d@nixpkgs.nixlore.dev>
In-Reply-To: <575982@nixpkgs.nixlore.dev>
References: <575982@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575982/commits/4faafb19dd6de8cfaab8858dedb03dbe062fadac
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sp/spirv-llvm-translator/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/sp/spirv-llvm-translator/package.nix b/pkgs/by-name/sp/spirv-llvm-translator/package.nix
index 2237f4bc42e0..89d954f9cfe9 100644
--- a/pkgs/by-name/sp/spirv-llvm-translator/package.nix
+++ b/pkgs/by-name/sp/spirv-llvm-translator/package.nix
@@ -22,9 +22,9 @@ let
       hash = "sha256-3yOvvT7cJ4Smz3aOJH6kh7CmfMNWaBAz6qxPnRA7zlE=";
     };
     "21" = rec {
-      version = "21.1.0";
+      version = "21.1.12";
       rev = "v${version}";
-      hash = "sha256-kk8BbPl/UBW1gaO/cuOQ9OsiNTEk0TkvRDLKUAh6exk=";
+      hash = "sha256-f/91YTqK3yBr/0oxceVKhJsDHj78T+Zt6Vf6iuiUpg4=";
     };
     "20" = rec {
       version = "20.1.5";
