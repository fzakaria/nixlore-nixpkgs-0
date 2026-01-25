From: "far-cake7739" <257163206+far-cake7739@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] stash: add far-cake7739 as contributor
Date: Sun, 25 Jan 2026 19:32:14 +0000
Message-ID: <483734.patch.71fb5658a2ab@nixpkgs.nixlore.dev>
In-Reply-To: <483734@nixpkgs.nixlore.dev>
References: <483734@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483734/commits/71fb5658a2ab89079e03f786b67aa3bbcc90dc82
X-GitHub-Login: far-cake7739
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/st/stash/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/st/stash/package.nix b/pkgs/by-name/st/stash/package.nix
index e9dcfcf0168a..4ff0fa526f0e 100644
--- a/pkgs/by-name/st/stash/package.nix
+++ b/pkgs/by-name/st/stash/package.nix
@@ -133,6 +133,7 @@ buildGoModule (
       maintainers = with lib.maintainers; [
         Golo300
         DrakeTDL
+        far-cake7739
       ];
       platforms = [
         "x86_64-linux"
