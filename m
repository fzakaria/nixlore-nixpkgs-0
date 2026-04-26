From: "Karl Beecken" <karl@beecken.berlin>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] esphome: maintainers: add karlbeecken
Date: Sun, 26 Apr 2026 13:32:35 +0000
Message-ID: <513695.patch.5ba0c7ac65f8@nixpkgs.nixlore.dev>
In-Reply-To: <513695@nixpkgs.nixlore.dev>
References: <513695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513695/commits/5ba0c7ac65f884e14a49c22f0fb8a21e7ed7b795
X-GitHub-Login: karlbeecken
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/es/esphome/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/es/esphome/package.nix b/pkgs/by-name/es/esphome/package.nix
index 237d891906ad..7dd6ee371525 100644
--- a/pkgs/by-name/es/esphome/package.nix
+++ b/pkgs/by-name/es/esphome/package.nix
@@ -206,6 +206,7 @@ python.pkgs.buildPythonApplication (finalAttrs: {
       hexa
       picnoir
       thanegill
+      karlbeecken
     ];
     mainProgram = "esphome";
   };
