From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 40/42] vcmi: update changelog
Date: Tue, 28 Apr 2026 22:01:28 +0000
Message-ID: <514568.patch.13b3361c6fa4@nixpkgs.nixlore.dev>
In-Reply-To: <514568@nixpkgs.nixlore.dev>
References: <514568@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514568/commits/13b3361c6fa49ae0553e9df39ba38e0f85da2fbb
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/vc/vcmi/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/vc/vcmi/package.nix b/pkgs/by-name/vc/vcmi/package.nix
index a805655ac767..87c9c56ecdba 100644
--- a/pkgs/by-name/vc/vcmi/package.nix
+++ b/pkgs/by-name/vc/vcmi/package.nix
@@ -116,7 +116,7 @@ stdenv.mkDerivation (finalAttrs: {
       data files.
     '';
     homepage = "https://vcmi.eu";
-    changelog = "https://vcmi.eu/ChangeLog";
+    changelog = "https://vcmi.eu/ChangeLog/";
     license = with lib.licenses; [
       gpl2Plus
       cc-by-sa-40
