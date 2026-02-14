From: "Mio" <mio@mio19.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] bilibili: add mio as maintainer
Date: Sat, 14 Feb 2026 13:07:10 +0000
Message-ID: <490383.patch.9579bf739971@nixpkgs.nixlore.dev>
In-Reply-To: <490383@nixpkgs.nixlore.dev>
References: <490383@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490383/commits/9579bf73997115491188f7e5f2920c1ca34723a0
X-GitHub-Login: mio-aotearoa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bi/bilibili/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/bi/bilibili/package.nix b/pkgs/by-name/bi/bilibili/package.nix
index eb2d7468758c..82fb1ab6a955 100644
--- a/pkgs/by-name/bi/bilibili/package.nix
+++ b/pkgs/by-name/bi/bilibili/package.nix
@@ -178,6 +178,7 @@ stdenv.mkDerivation (finalAttrs: {
       jedsek
       kashw2
       bot-wxt1221
+      mio
     ];
     platforms = [
       "x86_64-linux"
