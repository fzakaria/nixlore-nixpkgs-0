From: "Mohammed" <88824957+m7medVision@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] fix: correct grammer and spelling errors
Date: Fri, 30 Jan 2026 15:32:25 +0000
Message-ID: <485372.patch.a53dac458e02@nixpkgs.nixlore.dev>
In-Reply-To: <485372@nixpkgs.nixlore.dev>
References: <485372@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485372/commits/a53dac458e0278449cd956daf6ad5b6321a69f28
X-GitHub-Login: m7medVision
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/la/lazycommit/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/la/lazycommit/package.nix b/pkgs/by-name/la/lazycommit/package.nix
index b590d705fdd0..0b2527e7f3c8 100644
--- a/pkgs/by-name/la/lazycommit/package.nix
+++ b/pkgs/by-name/la/lazycommit/package.nix
@@ -33,7 +33,7 @@ buildGoModule rec {
   };
 
   meta = {
-    description = "Simple cli for genrate git commits";
+    description = "Simple cli for generating git commits";
     homepage = "https://github.com/m7medvision/lazycommit";
     changelog = "https://github.com/m7medvision/lazycommit/releases/tag/v${version}";
     license = lib.licenses.mit;
