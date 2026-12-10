From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 074/100] wasmtime: 51.0.0 -> 51.0.1
Date: Thu, 10 Dec 2026 17:37:12 +0000
Message-ID: <600436.patch.3806e21c0c92@nixpkgs.nixlore.dev>
In-Reply-To: <600436@nixpkgs.nixlore.dev>
References: <600436@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600436/commits/3806e21c0c92fe86da3b955c93aeeddb3e0618db
X-GitHub-Login: bfortz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wa/wasmtime/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/wa/wasmtime/package.nix b/pkgs/by-name/wa/wasmtime/package.nix
index 553532044c05..17110da25034 100644
--- a/pkgs/by-name/wa/wasmtime/package.nix
+++ b/pkgs/by-name/wa/wasmtime/package.nix
@@ -29,9 +29,9 @@ let
       cargoHash = "sha256-wLU/Y2rrOGW3pucBlhgShc1/pkN1Pm9L1u7x2alFUNE=";
     };
     main = {
-      version = "51.0.0";
-      hash = "sha256-hROwfTF1d8GqrTBiyzC6CZjGf4T2GlEAV8r7LJgXzlg=";
-      cargoHash = "sha256-58vWC7dGupYs+RUBD6dYxIIuki1CHkNm4t65lu2EC18=";
+      version = "51.0.1";
+      hash = "sha256-XpOG9EkLGQ/vwUV0E52gPxneAxvITQk1SZA1shLpm60=";
+      cargoHash = "sha256-fnC06JMO8kMBdUECAxQghMZoWt2wSquIK7/asxWYfYA=";
     };
   };
   source = sources.${variant};
