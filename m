From: "Weijia Wang" <9713184+wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] ocamlPackages.lun: update homepage
Date: Wed, 19 Nov 2025 20:20:39 +0000
Message-ID: <463278.patch.f53b4bd9ff1a@nixpkgs.nixlore.dev>
In-Reply-To: <463278@nixpkgs.nixlore.dev>
References: <463278@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463278/commits/f53b4bd9ff1a4057675533eca35c29c4bdde18e8
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ocaml-modules/lun/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/ocaml-modules/lun/default.nix b/pkgs/development/ocaml-modules/lun/default.nix
index 22c8fc3d864c..4bf1820920b4 100644
--- a/pkgs/development/ocaml-modules/lun/default.nix
+++ b/pkgs/development/ocaml-modules/lun/default.nix
@@ -17,7 +17,7 @@ buildDunePackage rec {
 
   meta = {
     description = "Optics in OCaml";
-    homepage = "https://git.robur.coop/robur/lun";
+    homepage = "https://github.com/robur-coop/lun";
     license = lib.licenses.isc;
     maintainers = [ ];
   };
