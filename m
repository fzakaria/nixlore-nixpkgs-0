From: "XYenon" <i@xyenon.bid>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_7/7]_yaziPlugins.yamb:_0-unstable-2026-08-11_=E2=86=92_0?= =?utf-8?q?-unstable-2026-08-08?=
Date: Mon, 17 Aug 2026 09:56:42 +0000
Message-ID: <553590.patch.9ee7a49fd373@nixpkgs.nixlore.dev>
In-Reply-To: <553590@nixpkgs.nixlore.dev>
References: <553590@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553590/commits/9ee7a49fd373134a9d75800ce752bc8cc57fdeae
X-GitHub-Login: XYenon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Compare: https://github.com/h-hg/yamb.yazi/compare/971b85862a1a2c5b8133da88b0dd4569adff296e...971b85862a1a2c5b8133da88b0dd4569adff296e
---
 pkgs/by-name/ya/yazi/plugins/yamb/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ya/yazi/plugins/yamb/default.nix b/pkgs/by-name/ya/yazi/plugins/yamb/default.nix
index 6ee855836286..afe60850f03d 100644
--- a/pkgs/by-name/ya/yazi/plugins/yamb/default.nix
+++ b/pkgs/by-name/ya/yazi/plugins/yamb/default.nix
@@ -5,7 +5,7 @@
 }:
 mkYaziPlugin {
   pname = "yamb.yazi";
-  version = "0-unstable-2026-08-11";
+  version = "0-unstable-2026-08-08";
 
   src = fetchFromGitHub {
     owner = "h-hg";
