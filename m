From: "pslind17" <peytonjslind@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] ugs-platfrom: format
Date: Tue, 06 Jan 2026 06:00:55 +0000
Message-ID: <477364.patch.a3cc6929ae76@nixpkgs.nixlore.dev>
In-Reply-To: <477364@nixpkgs.nixlore.dev>
References: <477364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477364/commits/a3cc6929ae76ee41519018e30445f6c40168afb8
X-GitHub-Login: pslind17
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ug/ugs-platform/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ug/ugs-platform/package.nix b/pkgs/by-name/ug/ugs-platform/package.nix
index 059ab6f64fd6..a3cd7f9a560b 100644
--- a/pkgs/by-name/ug/ugs-platform/package.nix
+++ b/pkgs/by-name/ug/ugs-platform/package.nix
@@ -72,4 +72,4 @@ stdenv.mkDerivation rec {
     platforms = lib.platforms.linux;
     mainProgram = "ugs-platform";
   };
-}
\ No newline at end of file
+}
