From: "kira" <67888720+koffydrop@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/8] nushell: add maintainer koffydrop
Date: Thu, 08 Oct 2026 21:13:26 +0000
Message-ID: <571876.patch.88d6d8a5bc15@nixpkgs.nixlore.dev>
In-Reply-To: <571876@nixpkgs.nixlore.dev>
References: <571876@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571876/commits/88d6d8a5bc151736605efff150d7bcd26595cd06
X-GitHub-Login: koffydrop
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/nu/nushell/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/nu/nushell/package.nix b/pkgs/by-name/nu/nushell/package.nix
index 5c957f316778..368da80ad890 100644
--- a/pkgs/by-name/nu/nushell/package.nix
+++ b/pkgs/by-name/nu/nushell/package.nix
@@ -128,6 +128,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
       johntitor
       joaquintrinanes
       ryan4yin
+      koffydrop
     ];
     mainProgram = "nu";
   };
