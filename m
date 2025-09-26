From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/12] ente-auth: add maintainer iedame
Date: Fri, 26 Sep 2025 00:11:00 +0000
Message-ID: <446194.patch.7cebd49462e2@nixpkgs.nixlore.dev>
In-Reply-To: <446194@nixpkgs.nixlore.dev>
References: <446194@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446194/commits/7cebd49462e2d28014f9ad053763498d01da8ee1
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 9a597c77e327c42200e23bb3f2fc1070cf8b0a38)
---
 pkgs/by-name/en/ente-auth/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/en/ente-auth/package.nix b/pkgs/by-name/en/ente-auth/package.nix
index d76b94b09ac6..58cd35d42140 100644
--- a/pkgs/by-name/en/ente-auth/package.nix
+++ b/pkgs/by-name/en/ente-auth/package.nix
@@ -111,6 +111,7 @@ flutter324.buildFlutterApplication rec {
       schnow265
       zi3m5f
       gepbird
+      iedame
     ];
     mainProgram = "enteauth";
     platforms = [
