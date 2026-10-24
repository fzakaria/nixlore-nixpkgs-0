From: "Aliaksandr" <grubian2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] nh: add qweered to maintainers
Date: Sat, 24 Oct 2026 18:06:28 +0000
Message-ID: <578415.patch.9ed42edbc921@nixpkgs.nixlore.dev>
In-Reply-To: <578415@nixpkgs.nixlore.dev>
References: <578415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578415/commits/9ed42edbc9210b213de4d4394c99eb76fac0e2c3
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/nh/nh/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/nh/nh/package.nix b/pkgs/by-name/nh/nh/package.nix
index 2bc2b46b8a68..96b2b53e7c71 100644
--- a/pkgs/by-name/nh/nh/package.nix
+++ b/pkgs/by-name/nh/nh/package.nix
@@ -133,6 +133,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
       viperML
       midischwarz12
       faukah
+      qweered
     ];
   };
 })
