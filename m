From: "daroche" <him@daroche.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] karp: fix license
Date: Mon, 03 Aug 2026 16:58:51 +0000
Message-ID: <548876.patch.993de5d254be@nixpkgs.nixlore.dev>
In-Reply-To: <548876@nixpkgs.nixlore.dev>
References: <548876@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548876/commits/993de5d254be92e75eff2e904877c149e5402713
X-GitHub-Login: RealDaroche
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ka/karp/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ka/karp/package.nix b/pkgs/by-name/ka/karp/package.nix
index 1a3af7a0087f..aa14648060a0 100644
--- a/pkgs/by-name/ka/karp/package.nix
+++ b/pkgs/by-name/ka/karp/package.nix
@@ -65,7 +65,7 @@ stdenv.mkDerivation {
       bsd3
       cc-by-sa-40
       cc0
-      # FSFAP
+      fsfap
       gpl2Only
       gpl3Only
       lgpl2Plus
