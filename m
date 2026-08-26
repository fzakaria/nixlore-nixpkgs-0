From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] graphite: 0-unstable-2026-08-16 -> 0-unstable-2026-08-25
Date: Wed, 26 Aug 2026 00:17:14 +0000
Message-ID: <556574.patch.d209f6210f50@nixpkgs.nixlore.dev>
In-Reply-To: <556574@nixpkgs.nixlore.dev>
References: <556574@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556574/commits/d209f6210f50e9b91ee7f5fd14dbd11eed9a7a4a
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gr/graphite/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/gr/graphite/package.nix b/pkgs/by-name/gr/graphite/package.nix
index 28ee7cdcd326..e875cb89eaa0 100644
--- a/pkgs/by-name/gr/graphite/package.nix
+++ b/pkgs/by-name/gr/graphite/package.nix
@@ -29,11 +29,11 @@
 }:
 
 let
-  version = "0-unstable-2026-08-16";
-  rev = "c507b356453361e31638b8bff8f6d46b6da2961e";
+  version = "0-unstable-2026-08-25";
+  rev = "404d9f3047711d900e04573548745b869946f240";
 
-  srcHash = "sha256-wMe80EjMhcRNGhHyeAox/H7BtzTu7sZhjB3FiDOY1Rk=";
-  shaderHash = "sha256-V34/qlVsRcDH8FLpTMlaNeNxQhJI415Fv+xnhhLsi1Q=";
+  srcHash = "sha256-FdLdro7T8hyoNUT8dCd/ilZEUARPnFxqztbtxaNk9ws=";
+  shaderHash = "sha256-9yr//4t8k8Ncdli9AyBnkB2Pz9GgNhoumpdOv2uqL3k=";
   cargoHash = "sha256-BHuYW90vTtDbfre6br7nTFa3VWgX01AlalXKwjiSSnA=";
   npmHash = "sha256-Rb0bLPk54QigNp7TkDkJJy/TEJXAhlXOCruckwvdXks=";
 
