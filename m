From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wasmtime: 50.0.1 -> 50.0.2
Date: Thu, 19 Nov 2026 07:34:36 +0000
Message-ID: <590264.patch.e81f2777f373@nixpkgs.nixlore.dev>
In-Reply-To: <590264@nixpkgs.nixlore.dev>
References: <590264@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590264/commits/e81f2777f37386f6aa4d7ab76609c251af5ce3c7
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wa/wasmtime/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/wa/wasmtime/package.nix b/pkgs/by-name/wa/wasmtime/package.nix
index dd962af06071..519bcba31ab1 100644
--- a/pkgs/by-name/wa/wasmtime/package.nix
+++ b/pkgs/by-name/wa/wasmtime/package.nix
@@ -29,9 +29,9 @@ let
       cargoHash = "sha256-W40zAZKKKEIOZaSDq8jgv2dz3LVHS0+2l2Hwt/zsMo0=";
     };
     main = {
-      version = "50.0.1";
-      hash = "sha256-M9WcDyxyBYxDyzDKe2KgdPraCIQHDp1DIPH1m5emRHE=";
-      cargoHash = "sha256-MIXFZtLQHDHX9e/mJMpSbzj8GlqLpTn4jYdNyw9B/uo=";
+      version = "50.0.2";
+      hash = "sha256-eEq7sFwidkBocLOvqTNJ7zHV9QBtXY8pIVsyqKZ2Unw=";
+      cargoHash = "sha256-dq5HUCiVRsEsYbY0wh3qh1P/CmVXPsN1Alaqt1AUcmo=";
     };
   };
   source = sources.${variant};
