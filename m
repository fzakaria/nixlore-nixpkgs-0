From: =?utf-8?q?W=C3=B6lfchen?= <w-lfchen@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] obsidian: add prince213 as maintainer
Date: Tue, 14 Apr 2026 19:51:08 +0000
Message-ID: <510075.patch.9153c15dafd8@nixpkgs.nixlore.dev>
In-Reply-To: <510075@nixpkgs.nixlore.dev>
References: <510075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510075/commits/9153c15dafd8458f7142996fe5f75781f75a10fd
X-GitHub-Login: w-lfchen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ob/obsidian/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/ob/obsidian/package.nix b/pkgs/by-name/ob/obsidian/package.nix
index af226ca4eae1..5cc67d1997b6 100644
--- a/pkgs/by-name/ob/obsidian/package.nix
+++ b/pkgs/by-name/ob/obsidian/package.nix
@@ -26,6 +26,7 @@ let
       zaninime
       kashw2
       w-lfchen
+      prince213
     ];
 
     platforms = [
